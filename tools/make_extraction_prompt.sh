#!/bin/bash
# Builds the extraction prompt for one paper from extractions/prompt.md, extractions/schema.md and papers/corpus.csv.
# Usage: ./tools/make_extraction_prompt.sh P02   -> writes extractions/prompts/P02_prompt.md
cd "$(dirname "$0")/.." || exit 1
id="$1"
case "$id" in P0[1-8]) ;; *) echo "Usage: $0 P01..P08 (holdout papers are not extracted)"; exit 1;; esac
python3 - "$id" <<'PY'
import csv, sys, re
pid = sys.argv[1]
row = next(r for r in csv.DictReader(open("papers/corpus.csv", encoding="utf-8")) if r["ID"] == pid)
citation = f'{row["Authors"]} ({row["Year"]}). {row["Title"]}. {row["Venue"]}.'
version = [v for k, v in row.items() if k.startswith("Version")][0]
note = row[[k for k in row if k.startswith("Note from supervisors")][0]]
schema = open("extractions/schema.md", encoding="utf-8").read()
out = open("extractions/prompt.md", encoding="utf-8").read()
for k, v in {"{{ID}}": pid, "{{CITATION}}": citation, "{{VERSION}}": version, "{{NOTE}}": note, "{{SCHEMA}}": schema}.items():
    out = out.replace(k, v)
path = f"extractions/prompts/{pid}_prompt.md"
open(path, "w", encoding="utf-8").write(out)
print(f"wrote {path}  (attach {row['File']})")
PY
