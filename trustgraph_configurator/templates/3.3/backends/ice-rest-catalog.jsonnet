local images = import "values/images.jsonnet";
local url = import "values/url.jsonnet";

{

    "ice-rest-catalog" +: {

        "bearer-token":: "trustgraph-iceberg-token",
        "warehouse-bucket":: "iceberg-warehouse",

        create:: function(engine)

            local bearerToken = self["bearer-token"];
            local warehouseBucket = self["warehouse-bucket"];
            local accessKey = $.garage["access-key"];
            local secretKey = $.garage["secret-key"];
            local region = $.garage.region;

            local catalogConfig = |||
                uri: jdbc:sqlite:file:/data/catalog.db
                warehouse: s3://%s
                s3:
                    endpoint: http://%s
                    pathStyleAccess: true
                    accessKeyID: %s
                    secretAccessKey: %s
                    region: %s
                bearerTokens:
                    - value: %s
            ||| % [
                warehouseBucket,
                url.object_store,
                accessKey,
                secretKey,
                region,
                bearerToken,
            ];

            local cfgVol = engine.configVolume(
                "ice-rest-catalog-cfg", "ice-rest-catalog",
                {
                    "ice-rest-catalog.yaml": catalogConfig,
                }
            );

            local adminToken = $.garage["admin-token"];

            local vol = engine.volume("ice-rest-catalog-data").with_size("1G");

            local container =
                engine.container("ice-rest-catalog")
                    .with_image(images.ice_rest_catalog)
                    .with_environment({
                        AWS_REQUEST_CHECKSUM_CALCULATION: "WHEN_REQUIRED",
                        AWS_RESPONSE_CHECKSUM_VALIDATION: "WHEN_REQUIRED",
                    })
                    .with_limits("0.5", "256M")
                    .with_reservations("0.25", "128M")
                    .with_port(5000, 5000, "api")
                    .with_volume_mount(cfgVol, "/etc/ice/")
                    .with_volume_mount(vol, "/data");

            local init_container =
                engine.container("ice-rest-catalog-init")
                    .with_image("docker.io/alpine:3.23.2")
                    .with_environment({
                        GARAGE_ADMIN_TOKEN: adminToken,
                        GARAGE_ACCESS_KEY: accessKey,
                        WAREHOUSE_BUCKET: warehouseBucket,
                        BEARER_TOKEN: bearerToken,
                    })
                    .with_limits("0.5", "256M")
                    .with_reservations("0.25", "128M")
                    .with_command([
                        "sh", "-c", |||
                            set -e
                            apk add --no-cache curl jq

                            # --- Wait for Garage ---
                            echo "Waiting for Garage..."
                            until curl -s http://garage:3903/health >/dev/null 2>&1; do
                                sleep 2
                            done
                            echo "Garage is ready."

                            # --- Create bucket (idempotent) ---
                            echo "Creating bucket ${WAREHOUSE_BUCKET}..."
                            curl -s -X POST \
                                -H "Authorization: Bearer ${GARAGE_ADMIN_TOKEN}" \
                                http://garage:3903/v2/CreateBucket \
                                -d "{\"globalAlias\": \"${WAREHOUSE_BUCKET}\"}" \
                                -o /tmp/bucket.json

                            # --- Look up bucket ID (works whether just created or already existed) ---
                            BUCKET_ID=$(curl -s \
                                -H "Authorization: Bearer ${GARAGE_ADMIN_TOKEN}" \
                                "http://garage:3903/v2/GetBucketInfo?globalAlias=${WAREHOUSE_BUCKET}" \
                                | jq -r '.id')
                            echo "Bucket ID: ${BUCKET_ID}"

                            if [ -z "$BUCKET_ID" ] || [ "$BUCKET_ID" = "null" ]; then
                                echo "ERROR: Failed to get bucket ID"
                                exit 1
                            fi

                            # --- Wait for access key to be imported by garage-init ---
                            echo "Waiting for access key ${GARAGE_ACCESS_KEY}..."
                            until curl -s \
                                -H "Authorization: Bearer ${GARAGE_ADMIN_TOKEN}" \
                                "http://garage:3903/v2/GetKeyInfo?id=${GARAGE_ACCESS_KEY}" \
                                | jq -e '.accessKeyId' >/dev/null 2>&1; do
                                sleep 2
                            done
                            echo "Access key is ready."

                            # --- Grant key permissions on bucket ---
                            echo "Granting permissions to ${GARAGE_ACCESS_KEY}..."
                            curl -s -X POST \
                                -H "Authorization: Bearer ${GARAGE_ADMIN_TOKEN}" \
                                http://garage:3903/v2/AllowBucketKey \
                                -d "{\"bucketId\": \"${BUCKET_ID}\", \"accessKeyId\": \"${GARAGE_ACCESS_KEY}\", \"permissions\": {\"read\": true, \"write\": true, \"owner\": true}}" \
                                -o /tmp/allow.json
                            echo "Permissions response:"
                            cat /tmp/allow.json
                            echo ""

                            # --- Wait for ice-rest-catalog ---
                            echo "Waiting for ice-rest-catalog..."
                            until curl -s http://ice-rest-catalog:5000/v1/config >/dev/null 2>&1; do
                                sleep 2
                            done
                            echo "Catalog is ready."

                            # --- Create default namespace (idempotent) ---
                            echo "Creating default namespace..."
                            HTTP_CODE=$(curl -s -o /tmp/ns.json -w '%{http_code}' -X POST \
                                -H "Authorization: Bearer ${BEARER_TOKEN}" \
                                -H "Content-Type: application/json" \
                                http://ice-rest-catalog:5000/v1/namespaces \
                                -d '{"namespace": ["default"]}')

                            if [ "$HTTP_CODE" = "200" ]; then
                                echo "Default namespace created."
                            elif [ "$HTTP_CODE" = "409" ]; then
                                echo "Default namespace already exists."
                            else
                                echo "ERROR: Failed to create namespace (HTTP ${HTTP_CODE}):"
                                cat /tmp/ns.json
                                exit 1
                            fi

                            echo "Iceberg catalog initialization complete."
                            exit 0
                        |||,
                    ]);

            local containerSet = engine.containers(
                "ice-rest-catalog", [ container ]
            );

            local initContainerSet = engine.containers(
                "ice-rest-catalog-init", [ init_container ]
            );

            local service =
                engine.internalService("ice-rest-catalog", containerSet)
                .with_port(5000, 5000, "api");

            engine.resources([
                cfgVol,
                vol,
                containerSet,
                initContainerSet,
                service,
            ])

    },

}
