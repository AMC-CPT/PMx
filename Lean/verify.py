"""Run 'lake env python verify.py' after 'lake build' in this directory."""
from hashlib import sha256
from pathlib import Path
import json
import re
import subprocess

root = Path(__file__).resolve().parent
book = (root / 'PMx.lean').stem
chapters = sorted((root / book).glob("Chapter*.lean"))
allowed = {"propext", "Classical.choice", "Quot.sound"}
names = []
hashes = {}
for path in [root / (book + ".lean"), *chapters]:
    text = path.read_text(encoding="utf-8")
    hashes[path.relative_to(root).as_posix()] = sha256(text.encode()).hexdigest()
    if re.search(r"\b(sorry|admit|axiom|unsafe|native_decide|implemented_by)\b", text):
        raise SystemExit(f"Unexpected proof term in {path.name}")
    for name in re.findall(r"^(?:alias|theorem)\s+(\w+)", text, re.M):
        names.append(f"{book}.{path.stem}.{name}")

if not chapters or not names or len(set(names)) != len(names):
    raise SystemExit("No chapters, missing names or duplicate declarations")
query = f"module\nimport {book}\n" + "".join(f"#print axioms {n}\n" for n in names)
p = subprocess.run(["lean", "-DwarningAsError=true", "--stdin"], cwd=root,
                   input=query, capture_output=True, encoding="utf-8")
if p.returncode or p.stderr.strip():
    raise SystemExit(p.stdout + p.stderr)
checked = set()
for line in p.stdout.splitlines():
    m = re.fullmatch(r"'([^']+)' depends on axioms: \[(.*)\]", line)
    if m and set(m[2].split(", ")) <= allowed:
        checked.add(m[1])
    elif m := re.fullmatch(r"'([^']+)' does not depend on any axioms", line):
        checked.add(m[1])
    else:
        raise SystemExit(f"Review this dependency: {line}")
if set(names) != checked:
    raise SystemExit(f"Check declarations: {set(names) ^ checked}")
(root / ".lake" / "checked.json").write_text(json.dumps(hashes, indent=2) + "\n", encoding="utf-8")
print(f"{book}: {len(chapters)} chapters, {len(checked)} declarations checked.")
