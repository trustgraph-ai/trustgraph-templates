"""Contract for the generated TrustGraph 3.1 agent extraction flow."""

import json

from helpers import extract_launches, find_processor, minimal_config, run_packager


def test_agent_extraction_blueprint_wires_the_launched_processor():
    _, files = run_packager(minimal_config([]), template="3.1", version="3.1.0-rc9")
    launches = extract_launches(files)
    processor = find_processor(launches["ingest"], "kg-extract-agent")
    assert processor["class"] == "trustgraph.extract.kg.agent.Processor"
    assert processor["params"]["concurrency"] == 1

    config = next(
        json.loads(item["content"])
        for item in files
        if item["path"] == "trustgraph/config.json"
    )
    blueprints = config["flow-blueprint"]
    flow = blueprints["agent-extraction"]["flow"]
    extractor = flow["kg-extract-agent:{id}"]["topics"]
    agent = flow["agent-manager:{id}"]["topics"]
    assert extractor["input"] == flow["chunker:{id}"]["topics"]["output"]
    assert extractor["agent-request"] == agent["request"]
    assert extractor["agent-response"] == agent["response"]
    assert extractor["triples"] == flow["triples-write:{id}"]["topics"]["input"]
    assert extractor["entity-contexts"] == flow["graph-embeddings:{id}"]["topics"]["input"]
    assert "kg-extract-agent:{id}" not in blueprints["everything"]["flow"]
    assert "kg-extract-agent:{id}" not in blueprints["ontology"]["flow"]
    assert "template.agent-kg-extract" in config["prompt"]
