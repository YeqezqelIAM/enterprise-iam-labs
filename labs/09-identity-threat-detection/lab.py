"""Offline IAM control model; no network access or directory changes."""
import argparse
import json
from pathlib import Path

def evaluate(r, records):
    if r["risk"] not in {"low","medium","high"} or r["failures"]<0 or type(r["new_device"]) is not bool: s="review"
    elif r["risk"]=="high" or (r["failures"]>=5 and r["new_device"]): s="high"
    elif r["failures"]>=5 or r["risk"]=="medium" or r["new_device"]: s="medium"
    else: s="low"
    return dict(id=r["id"],severity=s)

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
