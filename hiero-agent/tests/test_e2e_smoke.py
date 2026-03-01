from pathlib import Path
import yaml
import json

def test_sources_yaml_loads():
    p = Path("sources.yaml")
    assert p.exists()
    doc = yaml.safe_load(p.read_text(encoding="utf-8"))
    assert "sources" in doc
    assert isinstance(doc["sources"], list)
    assert len(doc["sources"]) >= 1

def test_converted_outputs_exist_if_run():
    out = Path("converted")
    if not out.exists():
        return
    idx = out / "index.jsonl"
    if not idx.exists():
        return
    lines = idx.read_text(encoding="utf-8").strip().splitlines()
    assert len(lines) >= 1
    rec = json.loads(lines[-1])
    assert Path(rec["md_path"]).exists()
    assert Path(rec["json_path"]).exists()
