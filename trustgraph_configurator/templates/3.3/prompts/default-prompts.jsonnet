
// Prompt templates.  For tidy JSONNET use, don't change these templates
// here, but use over-rides in the prompt directory

{

    "system-template":: "You are a helpful assistant.",

    "templates":: {

        "question":: {
            "prompt": "{{question}}",
        },

        "extract-concepts":: {
            "prompt": importstr "extract-concepts.txt",
            "response-type": "text",
        },

        "extract-definitions":: {
            "prompt": importstr "extract-definitions.txt",
            "response-type": "jsonl",
            "object-schema": import "extract-definitions-schema.json",
        },

        "extract-relationships":: {
            "prompt": importstr "extract-relationships.txt",
            "response-type": "jsonl",
            "object-schema": import "extract-relationships-schema.json",
        },

        "extract-topics":: {
            "prompt": importstr "extract-topics.txt",
            "response-type": "jsonl",
            "object-schema": import "extract-topics-schema.json",
        },

        "extract-rows":: {
            "prompt": importstr "extract-rows.txt",
            "response-type": "jsonl",
        },

        "kg-synthesis":: {
            "prompt": importstr "kg-synthesis.txt",
            "response-type": "text",
        },

        "document-prompt":: {
            "prompt": importstr "document-prompt.txt",
            "response-type": "text",
        },

        "graph-diff-rag":: {
            "prompt": importstr "graph-diff-rag.txt",
            "response-type": "text",
        },

        "agent-react":: {
            "prompt": importstr "agent-prompt.txt",
            "response-type": "text"
        },

        "agent-kg-extract":: {
            "prompt": importstr "agent-kg-extract.txt",
            "response-type": "jsonl",
            "object-schema": import "agent-kg-extract-schema.json",
        },

        "schema-selection":: {
            "prompt": importstr "schema-selection.txt",
            "response-type": "json",
            "schema": import "schema-selection-schema.json",
        },

        "graphql-generation":: {
            "prompt": importstr "graphql-generation.txt",
            "response-type": "json",
            "schema": import "graphql-generation-schema.json",
        },

        "diagnose-structured-data":: {
            "prompt": importstr "diagnose-structured-data.txt",
            "response-type": "json",
        },

        "diagnose-xml":: {
            "prompt": importstr "diagnose-xml.txt",
            "response-type": "json",
        },
        "diagnose-json":: {
            "prompt": importstr "diagnose-json.txt",
            "response-type": "json",
        },
        "diagnose-csv":: {
            "prompt": importstr "diagnose-csv.txt",
            "response-type": "json",
        },

        "extract-with-ontologies":: {
            "prompt": importstr "ontology-prompt.txt",
            "response-type": "jsonl",
            "object-schema": import "extract-with-ontologies-schema.json",
        },

        "task-type-classify":: {
            "prompt": importstr "task-type-classify.txt",
            "response-type": "text",
        },

        "pattern-select":: {
            "prompt": importstr "pattern-select.txt",
            "response-type": "text",
        },

        "planner":: {
            "prompt": importstr "planner.txt",
            "response-type": "json",
            "schema": import "planner-schema.json",
        },

        "planner-steps":: {
            "prompt": importstr "planner-steps.txt",
            "response-type": "json",
            "schema": import "planner-steps-schema.json",
        },

        "planner-wire":: {
            "prompt": importstr "planner-wire.txt",
            "response-type": "json",
            "schema": import "planner-wire-schema.json",
        },

        "planner-bind":: {
            "prompt": importstr "planner-bind.txt",
            "response-type": "json",
            "schema": import "planner-bind-schema.json",
        },

        "plan-create":: {
            "prompt": importstr "plan-create.txt",
            "response-type": "json",
            "schema": import "plan-create-schema.json",
        },


        "plan-step-execute": {
            "prompt": importstr "plan-step-execute.txt",
            "response-type": "json",
            "schema": import "plan-step-execute-schema.json",
        },

        "plan-synthesise":: {
            "prompt": importstr "plan-synthesise.txt",
            "response-type": "text",
        },

        "supervisor-decompose":: {
            "prompt": importstr "supervisor-decompose.txt",
            "response-type": "json",
            "schema": import "supervisor-decompose-schema.json",
        },

        "supervisor-synthesise":: {
            "prompt": importstr "supervisor-synthesise.txt",
            "response-type": "text",
        },

        "sparql-extract-entities":: {
            "prompt": importstr "sparql-extract-entities.txt",
            "response-type": "json",
            "schema": import "sparql-extract-entities-schema.json",
        },

        "sparql-generate":: {
            "prompt": importstr "sparql-generate.txt",
            "response-type": "text",
        },

        "query-formulation":: {
            "prompt": importstr "query-formulation.txt",
            "response-type": "json",
            "schema": import "query-formulation-schema.json",
        },

        "query-summarisation":: {
            "prompt": importstr "query-summarisation.txt",
            "response-type": "json",
            "schema": import "query-summarisation-schema.json",
        },

        "multihop-reflect":: {
            "prompt": importstr "multihop-reflect.txt",
            "response-type": "json",
            "schema": import "multihop-reflect-schema.json",
        },

    }

}

