"""Offline IAM control model; no network access or directory changes."""
import argparse
import json
from pathlib import Path

def evaluate(r, records):
    f=[]
    if not r["safe"]: f.append("missing-safe")
    if not r["owner"]: f.append("missing-owner")
    if not r["managed"]: f.append("unmanaged")
    elif r["days"] is None or r["days"]<0: f.append("rotation-unknown")
    elif r["days"]>30: f.append("rotation-overdue")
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
