// Agent-based extraction module
// Uses AI agents for more sophisticated knowledge extraction from text
// Leverages agent tools and reasoning for complex extraction tasks

local helpers = import "helpers.jsonnet";
local flow = helpers.flow;
local request = helpers.request;
local response = helpers.response;

{
    // No external interfaces - internal agent extraction service
    "interfaces" +: {
    },

    // No configurable parameters for agent extraction
    "parameters" +: {
    },

    // Flow-level processors for agent-based extraction
    "flow" +: {
        // Agent-based knowledge extraction processor
        // Uses AI agents with tools to extract structured knowledge
        "kg-extract-agent:{id}": {
            topics: {
                input: flow("chunk-load:{workspace}:{id}"),
                triples: flow("triples-store:{workspace}:{id}"),
                "entity-contexts": flow("entity-contexts-load:{workspace}:{id}"),
                "agent-request": request("agent:{workspace}:{id}"),
                "agent-response": response("agent:{workspace}:{id}"),
            },
        },
    },

    // No blueprint-level processors needed
    "blueprint" +: {
    }
}
