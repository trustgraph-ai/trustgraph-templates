local images = import "values/images.jsonnet";
local url = import "values/url.jsonnet";

{

    parameters +:: {
        "iceberg-query-cpu-limit": "0.5",
        "iceberg-query-cpu-reservation": "0.1",
        "iceberg-query-memory-limit": "256M",
        "iceberg-query-memory-reservation": "256M",
    },

    local logLevel = $.parameters["log-level"],

    "iceberg-query" +: {

        local pars = $.parameters,

        local cpuLimit = pars["iceberg-query-cpu-limit"],
        local cpuReservation = pars["iceberg-query-cpu-reservation"],
        local memoryLimit = pars["iceberg-query-memory-limit"],
        local memoryReservation = pars["iceberg-query-memory-reservation"],

        create:: function(engine)

            local accessKey = $.garage["access-key"];
            local secretKey = $.garage["secret-key"];
            local region = $.garage.region;
            local bearerToken = $["ice-rest-catalog"]["bearer-token"];
            local warehouseBucket = $["ice-rest-catalog"]["warehouse-bucket"];

            local container =
                engine.container("iceberg-query")
                    .with_image(images.iceberg_action_service)
                    .with_command([
                        "python",
                        "service.py",
            ] + $["pub-sub-args"] + [
                        "--log-level",
                        logLevel,
                        "--topic",
                        "iceberg-query",
                    ])
                    .with_environment({
                        ICEBERG_CATALOG_URI: "http://ice-rest-catalog:5000",
                        ICEBERG_CATALOG_WAREHOUSE: "s3://" + warehouseBucket,
                        ICEBERG_CATALOG_PROP_S3__ENDPOINT: "http://" + url.object_store,
                        ICEBERG_CATALOG_PROP_S3__ACCESS__KEY__ID: accessKey,
                        ICEBERG_CATALOG_PROP_S3__SECRET__ACCESS__KEY: secretKey,
                        ICEBERG_CATALOG_PROP_S3__REGION: region,
                        ICEBERG_CATALOG_PROP_TOKEN: bearerToken,
                    })
                    .with_limits(cpuLimit, memoryLimit)
                    .with_reservations(cpuReservation, memoryReservation);

            local containerSet = engine.containers(
                "iceberg-query", [ container ]
            );

            local service =
                engine.internalService("iceberg-query", containerSet)
                .with_port(8000, 8000, "metrics");

            engine.resources([
                containerSet,
                service,
            ])

    },

}
