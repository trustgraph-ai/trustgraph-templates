local images = import "values/images.jsonnet";
local url = import "values/url.jsonnet";
local prompts = import "prompts/default-prompts.jsonnet";
local models = import "parameters/bedrock.jsonnet";

{

    with:: function(key, value)
        self + {
            ["bedrock-" + key]:: value,
        },

    "bedrock-max-output-tokens":: 4096,
    "bedrock-temperature":: 0.0,
    "bedrock-models":: models,

    "llm-models" +:: $["bedrock-models"],

    parameters +:: {
        "text-completion-cpu-limit": "0.5",
        "text-completion-cpu-reservation": "0.1",
        "text-completion-memory-limit": "128M",
        "text-completion-memory-reservation": "128M",
        "text-completion-replicas": 1,
        "text-completion-concurrency": 1,
        "text-completion-rag-concurrency": 1,
    },

    local logLevel = $.parameters["log-level"],

    "text-completion" +: {

        local pars = $.parameters,
        local cpuLimit = pars["text-completion-cpu-limit"],
        local cpuReservation = pars["text-completion-cpu-reservation"],
        local memoryLimit = pars["text-completion-memory-limit"],
        local memoryReservation = pars["text-completion-memory-reservation"],
        local replicas = pars["text-completion-replicas"],
        local textCompletionConc = pars["text-completion-concurrency"],
        local textCompletionRagConc = pars["text-completion-rag-concurrency"],


        create:: function(engine)

            local cfgVol = engine.configVolume(
                "text-completion-launch-cfg", "launch/text-completion",
		{
		    "launch.yaml": std.manifestYamlDoc({
                        processors: [
                            {
                                class: "trustgraph.model.text_completion.bedrock.Processor",
                                params: {
                                    id: "text-completion",
                                    concurrency: textCompletionConc,
                                    max_output_tokens: $["bedrock-max-output-tokens"],
                                    temperature: $["bedrock-temperature"],
                                } + $["pub-sub-params"],
                            },
                            {
                                class: "trustgraph.model.text_completion.bedrock.Processor",
                                params: {
                                    id: "text-completion-rag",
                                    concurrency: textCompletionRagConc,
                                    max_output_tokens: $["bedrock-max-output-tokens"],
                                    temperature: $["bedrock-temperature"],
                                } + $["pub-sub-params"],
                            },
                        ]
                    })
		}
            );

            local envSecrets = engine.envSecrets("bedrock-credentials")
                .with_env_var("AWS_ACCESS_KEY_ID", "aws-id-key")
                .with_env_var("AWS_SECRET_ACCESS_KEY", "aws-secret")
                .with_env_var("AWS_DEFAULT_REGION", "aws-region");

            local container =
                engine.container("text-completion")
                    .with_image(images.trustgraph_bedrock)
                    .with_command([
                        "processor-group",
                        "--log-level",
                        logLevel,
                        "-c",
                        "/etc/trustgraph/launch.yaml"
                    ])
                    .with_volume_mount(cfgVol, "/etc/trustgraph/")
                    .with_env_var_secrets(envSecrets)
                    .with_limits(cpuLimit, memoryLimit)
                    .with_reservations(
                        cpuReservation,
                        memoryReservation
                    );

            local containerSet = engine.containers(
                "text-completion", [ container ]
            ).with_replicas(replicas);

            local service =
                engine.internalService("text-completion", containerSet)
                .with_port(8000, 8000, "metrics");

            engine.resources([
                envSecrets,
                cfgVol,
                containerSet,
                service,
            ])

    },

} + prompts
