"""Run the ten fixture suites and compare CLI output."""
import json
from pathlib import Path
import subprocess,sys

root=Path(__file__).resolve().parents[1]
count=0
for lab in sorted((root/"labs").iterdir()):
    if not lab.is_dir():continue
    test=subprocess.run([sys.executable,"-m","unittest","-v","test_lab.py"],cwd=lab,capture_output=True,text=True)
    if test.returncode:
        print(test.stdout+test.stderr,file=sys.stderr)
        raise SystemExit(test.returncode)
    actual=json.loads(subprocess.check_output([sys.executable,"lab.py"],cwd=lab,text=True))
    if actual!=json.loads((lab/"expected.json").read_text()):raise RuntimeError(f"CLI mismatch: {lab.name}")
    print(f"PASS {lab.name}: 5 tests + CLI")
    count+=1
print(f"{count} labs passed")
