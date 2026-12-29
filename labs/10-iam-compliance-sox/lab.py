"""Offline IAM control model; no network access or directory changes."""
import argparse
import json
from pathlib import Path

def evaluate(r, records):
    roles=set(r["roles"]);f=[]
    if any(c<=roles for c in [{"invoice-create","invoice-approve"},{"vendor-maintain","payment-release"}]): f.append("sod-conflict")
    if not r["approval"]: f.append("missing-approval")
    if not r["reviewed"]: f.append("missing-review")
    return dict(id=r["id"],flags=sorted(f))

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
