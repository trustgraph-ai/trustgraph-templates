// Execution framework processor group: agent orchestration, planning,
// verification, policy, actions, and MCP tool service.

local images = import "values/images.jsonnet";
local url = import "values/url.jsonnet";

{

    parameters +:: {
        "agent-manager-concurrency": 1,
        "orchestrator-concurrency": 1,
        "query-formulation-concurrency": 1,
        "planner-concurrency": 1,
        "verification-concurrency": 1,
        "policy-concurrency": 1,
        "action-concurrency": 1,
        "mcp-tool-concurrency": 1,
        "execution-cpu-limit": "0.5",
        "execution-cpu-reservation": "0.1",
        "execution-memory-limit": "640M",
        "execution-memory-reservation": "640M",
        "execution-replicas": 1,
    },

    local logLevel = $.parameters["log-level"],

    "execution" +: {

        "execution-image":: images.trustgraph_flow,
        "execution-extra-processors":: [],

        local imagePullSecret =
            if std.objectHasAll(self, "image-pull-secret")
            then self["image-pull-secret"]
            else null,

        local pars = $.parameters,

        local agentManagerConc = pars["agent-manager-concurrency"],
        local orchestratorConc = pars["orchestrator-concurrency"],
        local queryFormulationConc = pars["query-formulation-concurrency"],
        local plannerConc = pars["planner-concurrency"],
        local verificationConc = pars["verification-concurrency"],
        local policyConc = pars["policy-concurrency"],
        local actionConc = pars["action-concurrency"],
        local mcpToolConc = pars["mcp-tool-concurrency"],

        local cpuLimit = pars["execution-cpu-limit"],
        local cpuReservation = pars["execution-cpu-reservation"],
        local memoryLimit = pars["execution-memory-limit"],
        local memoryReservation = pars["execution-memory-reservation"],
        local replicas = pars["execution-replicas"],

        local agentOrchestrator = "trustgraph.agent.orchestrator.Processor",
        local orchestrator = "trustgraph.execution.orchestrator.Processor",
        local queryFormulation = "trustgraph.execution.query_formulation.service.Processor",
        local planner = "trustgraph.execution.planner.service.Processor",
        local verification = "trustgraph.execution.verification.service.Processor",
        local policy = "trustgraph.execution.policy.service.Processor",
        local actionWorker = "trustgraph.execution.action_worker.service.Processor",
        local mcpTool = "trustgraph.agent.mcp_tool.Service",

        create:: function(engine)

            local cfgVol = engine.configVolume(
                "execution-launch-cfg", "launch/execution",
		{
		    "launch.yaml": std.manifestYamlDoc({
                        processors: [
                            {
                                class: agentOrchestrator,
                                params: {
                                    id: "agent-manager",
                                    concurrency: agentManagerConc,
                                } + $["pub-sub-params"],
                            },
                            {
                                class: orchestrator,
                                params: {
                                    id: "orchestrator",
                                    concurrency: orchestratorConc,
                                } + $["pub-sub-params"],
                            },
                            {
                                class: queryFormulation,
                                params: {
                                    id: "query-formulation",
                                    concurrency: queryFormulationConc,
                                } + $["pub-sub-params"],
                            },
                            {
                                class: planner,
                                params: {
                                    id: "planner",
                                    concurrency: plannerConc,
                                } + $["pub-sub-params"],
                            },
                            {
                                class: verification,
                                params: {
                                    id: "verification",
                                    concurrency: verificationConc,
                                } + $["pub-sub-params"],
                            },
                            {
                                class: policy,
                                params: {
                                    id: "policy",
                                    concurrency: policyConc,
                                } + $["pub-sub-params"],
                            },
                            {
                                class: actionWorker,
                                params: {
                                    id: "action",
                                    concurrency: actionConc,
                                } + $["pub-sub-params"],
                            },
                            {
                                class: mcpTool,
                                params: {
                                    id: "mcp-tool",
                                    concurrency: mcpToolConc,
                                } + $["pub-sub-params"],
                            },
                        ] + $["execution"]["execution-extra-processors"]
                    })
		}
            );

            local containerNoSecret =
                engine.container("execution")
                    .with_image($["execution"]["execution-image"])
                    .with_command([
                        "processor-group",
                        "--log-level",
                        logLevel,
                        "-c",
                        "/etc/trustgraph/launch.yaml"
                    ])
                    .with_volume_mount(cfgVol, "/etc/trustgraph/")
                    .with_limits(cpuLimit, memoryLimit)
                    .with_reservations(cpuReservation, memoryReservation);

            local container =
                if imagePullSecret != null then
                    containerNoSecret
                        .with_image_pull_secret(imagePullSecret)
                else containerNoSecret;

            local containerSet = engine.containers(
                "execution", [ container ]
            ).with_replicas(replicas);

            local service =
                engine.internalService("execution", containerSet)
                .with_port(8000, 8000, "metrics");

            engine.resources([
                cfgVol,
                containerSet,
                service,
            ])

    }

}
