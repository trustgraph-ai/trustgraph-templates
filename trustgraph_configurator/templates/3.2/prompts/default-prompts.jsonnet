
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
            "object-schema": {
                "type": "object",
                "properties": {
                    "entity": {
                        "type": "string"
                    },
                    "definition": {
                        "type": "string"
                    }
                },
                "required": [
                    "entity",
                    "definition"
                ]
            }
        },

        "extract-relationships":: {
            "prompt": importstr "extract-relationships.txt",
            "response-type": "jsonl",
            "object-schema": {
                "type": "object",
                "properties": {
                    "subject": {
                        "type": "string"
                    },
                    "predicate": {
                        "type": "string"
                    },
                    "object": {
                        "type": "string"
                    },
                    "object-entity": {
                        "type": "boolean"
                    }
                },
                "required": [
                    "subject",
                    "predicate",
                    "object",
                    "object-entity"
                ]
            }
        },

        "extract-topics":: {
            "prompt": importstr "extract-topics.txt",
            "response-type": "jsonl",
            "object-schema": {
                "type": "object",
                "properties": {
                    "topic": {
                        "type": "string"
                    },
                    "definition": {
                        "type": "string"
                    }
                },
                "required": [
                    "topic",
                    "definition"
                ]
            }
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
            "object-schema": {
                "oneOf": [
                    {
                        "type": "object",
                        "properties": {
                            "type": { "const": "definition" },
                            "entity": { "type": "string" },
                            "definition": { "type": "string" }
                        },
                        "required": ["type", "entity", "definition"]
                    },
                    {
                        "type": "object",
                        "properties": {
                            "type": { "const": "relationship" },
                            "subject": { "type": "string" },
                            "predicate": { "type": "string" },
                            "object": { "type": "string" },
                            "object-entity": { "type": "boolean" }
                        },
                        "required": ["type", "subject", "predicate", "object"]
                    }
                ]
            }
        },

        "schema-selection":: {
            "prompt": importstr "schema-selection.txt",
            "response-type": "json",
            "schema": {
                "type": "array",
                "items": {
                    "type": "string"
                },
                "description": "An array of schema names that are relevant to answering the given question"
            }
        },

        "graphql-generation":: {
            "prompt": importstr "graphql-generation.txt",
            "response-type": "json",
            "schema": {
                "type": "object",
                "properties": {
                    "query": {
                        "type": "string",
                        "description": "The GraphQL query string generated to answer the question"
                    },
                    "variables": {
                        "type": "object",
                        "description": "Object containing any GraphQL variables needed for the query",
                        "additionalProperties": true
                    },
                    "confidence": {
                        "type": "number",
                        "minimum": 0.0,
                        "maximum": 1.0,
                        "description": "Float between 0.0-1.0 indicating confidence in the generated query"
                    }
                },
                "required": ["query", "variables", "confidence"],
                "additionalProperties": false
            }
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
            "object-schema": {
                "oneOf": [
                    {
                        "type": "object",
                        "properties": {
                            "type": { "const": "entity" },
                            "entity": { "type": "string" },
                            "entity_type": { "type": "string" }
                        },
                        "required": ["type", "entity", "entity_type"]
                    },
                    {
                        "type": "object",
                        "properties": {
                            "type": { "const": "relationship" },
                            "subject": { "type": "string" },
                            "subject_type": { "type": "string" },
                            "relation": { "type": "string" },
                            "object": { "type": "string" },
                            "object_type": { "type": "string" }
                        },
                        "required": ["type", "subject", "subject_type", "relation", "object", "object_type"]
                    },
                    {
                        "type": "object",
                        "properties": {
                            "type": { "const": "attribute" },
                            "entity": { "type": "string" },
                            "entity_type": { "type": "string" },
                            "attribute": { "type": "string" },
                            "value": { "type": "string" }
                        },
                        "required": ["type", "entity", "entity_type", "attribute", "value"]
                    }
                ]
            }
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
            "schema": {
                "type": "object",
                "properties": {
                    "reasoning": {"type": "string"},
                    "inputs": {"type": "object"},
                    "outputs": {"type": "object"},
                    "steps": {
                        "type": "array",
                        "items": {
                            "type": "object",
                            "properties": {
                                "step-id": {"type": "string"},
                                "capability": {"type": "string"},
                                "depends-on": {
                                    "type": "array",
                                    "items": {"type": "string"},
                                },
                                "inputs": {
                                    "type": "object",
                                },
                                "outputs": {
                                    "type": "object",
                                    "additionalProperties": {"type": "string"},
                                },
                            },
                            "required": [
                                "step-id",
                                "capability",
                                "depends-on",
                                "inputs",
                            ],
                        },
                    },
                },
                "required": ["inputs", "outputs", "steps"],
            }
        },

        "plan-create":: {
            "prompt": importstr "plan-create.txt",
            "response-type": "json",
            "schema": {
                "type": "array",
                "items": {
                    "type": "object",
                    "properties": {
                        "goal": {"type": "string"},
                        "tool_hint": {"type": "string"},
                        "depends_on": {
                            "type": "array",
                            "items": {"type": "integer"},
                        },
                    },
                    "required": ["goal"],
                },
            }
        },


        "plan-step-execute": {
            "prompt": importstr "plan-step-execute.txt",
            "response-type": "json",
            "schema": {
                "type": "object",
                "properties": {
                    "tool": {"type": "string"},
                    "arguments": {"type": "object"}
                },
                "required": ["tool", "arguments"]
              }
        },

        "plan-synthesise":: {
            "prompt": importstr "plan-synthesise.txt",
            "response-type": "text",
        },

        "supervisor-decompose":: {
            "prompt": importstr "supervisor-decompose.txt",
            "response-type": "json",
            "schema": {
                "type": "array",
                "items": {"type": "string"},
            }
        },

        "supervisor-synthesise":: {
            "prompt": importstr "supervisor-synthesise.txt",
            "response-type": "text",
        },

        "sparql-extract-entities":: {
            "prompt": importstr "sparql-extract-entities.txt",
            "response-type": "json",
            "schema": {
              "type": "object",
              "properties": {
                "entities": {
                  "type": "array",
                  "items": {
                    "type": "object",
                    "properties": {
                      "mention": {
                        "type": "string",
                        "description": "Entity name as it appears in the question"
                      },
                      "type": {
                        "type": "string",
                        "description": "Ontology class id the entity belongs to"
                      }
                    },
                    "required": ["mention", "type"]
                  }
                }
              },
              "required": ["entities"]
            }
        },

        "sparql-generate":: {
            "prompt": importstr "sparql-generate.txt",
            "response-type": "text",
        },

        "query-formulation":: {
            "prompt": importstr "query-formulation.txt",
            "response-type": "json",
            "schema": {
                "type": "object",
                "required": ["version", "type", "table", "columns"],
                "additionalProperties": false,
                "properties": {
                    "version": { "const": "1" },
                    "type": { "const": "select" },
                    "table": { "type": "string" },
                    "columns": {
                        "type": "array",
                        "items": { "type": "string" },
                    },
                    "filters": {
                        "type": "array",
                        "items": {
                            "type": "object",
                            "required": ["column", "op"],
                            "additionalProperties": false,
                            "properties": {
                                "column": { "type": "string" },
                                "op": {
                                    "type": "string",
                                    "enum": ["eq", "ne", "lt", "lte", "gt", "gte", "in", "like", "is_null", "is_not_null"],
                                },
                                "value": {
                                    "oneOf": [
                                        { "type": "string" },
                                        { "type": "number" },
                                        { "type": "boolean" },
                                        { "type": "array", "items": { "type": "string" } },
                                        { "type": "null" },
                                    ],
                                },
                            },
                        },
                    },
                    "order_by": {
                        "type": "array",
                        "items": {
                            "type": "object",
                            "required": ["column", "direction"],
                            "additionalProperties": false,
                            "properties": {
                                "column": { "type": "string" },
                                "direction": { "enum": ["asc", "desc"] },
                            },
                        },
                    },
                    "limit": { "type": "integer" },
                },
            },
        },

        "query-summarisation":: {
            "prompt": importstr "query-summarisation.txt",
            "response-type": "json",
            "schema": {
                "type": "object",
                "required": ["group_by", "aggregations"],
                "additionalProperties": false,
                "properties": {
                    "group_by": {
                        "type": "array",
                        "items": { "type": "string" },
                    },
                    "aggregations": {
                        "type": "array",
                        "items": {
                            "type": "object",
                            "required": ["function", "column", "alias"],
                            "additionalProperties": false,
                            "properties": {
                                "function": {
                                    "type": "string",
                                    "enum": ["sum", "count", "avg", "min", "max"],
                                },
                                "column": { "type": "string" },
                                "alias": { "type": "string" },
                            },
                        },
                    },
                },
            },
        },

        "multihop-reflect":: {
            "prompt": importstr "multihop-reflect.txt",
            "response-type": "json",
            "schema": import "multihop-reflect-schema.json",
        },

    }

}

