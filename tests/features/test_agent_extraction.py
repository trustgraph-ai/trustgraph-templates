"""Contract for the generated TrustGraph agent extraction flows."""

import json

import pytest

from helpers import extract_launches, find_processor, minimal_config, run_packager


@pytest.mark.parametrize("template,version", [("3.1", "3.1.2"), ("3.2", "3.2.0-alpha1")])
def test_agent_extraction_blueprint_wires_the_launched_processor(template, version):
    _, files = run_packager(minimal_config([]), template=template, version=version)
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
