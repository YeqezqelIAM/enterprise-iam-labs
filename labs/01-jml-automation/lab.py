"""Offline IAM control model; no network access or directory changes."""
import argparse
import json
from pathlib import Path

def evaluate(r, records):
    mapping={"HR":{"HR"},"IT":{"IT"},"Sales":{"Sales"}}
    if r["state"] not in {"joiner","mover","leaver"} or (r["state"]!="leaver" and r["dept"] not in mapping):
        return dict(id=r["id"],decision="review",add=[],remove=[],disable=False)
    current=set(r["groups"])
    target=set() if r["state"]=="leaver" else mapping[r["dept"]]
    return dict(id=r["id"],decision="plan",add=sorted(target-current),remove=sorted(current-target),disable=r["state"]=="leaver")

def run(records):
    if not isinstance(records,list) or any(not isinstance(r,dict) or not isinstance(r.get("id"),str) or not r["id"].strip() for r in records):
        raise ValueError("Expected records with non-empty string id")
    ids=[r["id"] for r in records]
    if len(ids)!=len(set(ids)): raise ValueError("Duplicate record id")
    return [evaluate(r,records) for r in records]

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input",type=Path,default=Path(__file__).with_name("sample.json"))
    args=parser.parse_args()
    print(json.dumps(run(json.loads(args.input.read_text(encoding="utf-8"))),indent=2))
