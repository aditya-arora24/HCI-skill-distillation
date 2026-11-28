#!/bin/bash
# Runs one extraction with Claude Code in a clean, empty folder (only the PDF and the prompt),
# so the agent cannot see the rest of the repository (earlier evidence records, holdout papers).
# Not used in the end: the Claude Code login available was not one to bill this project to, so the
# extractions were run by Claude helpers in claude.ai instead (see cost/summary.md). Kept as a working
# script for running the same step with Claude Code or the API later.
# Usage: ./tools/run_extraction.sh P01 [model]     e.g. ./tools/run_extraction.sh P01 opus
# Output: extractions/raw/P01_raw.md (unedited), cost/runs/P01_usage.json (tokens, cost, model, time)
cd "$(dirname "$0")/.." || exit 1
REPO="$(pwd)"
id="$1"; model="${2:-}"
case "$id" in P0[1-8]) ;; *) echo "Usage: $0 P01..P08 [model]"; exit 1;; esac
command -v claude >/dev/null || { echo "Claude Code (claude) not found in this Terminal"; exit 1; }

./tools/make_extraction_prompt.sh "$id" >/dev/null || exit 1
pdf=$(python3 -c "import csv,sys;print(next(r['File'] for r in csv.DictReader(open('papers/corpus.csv',encoding='utf-8')) if r['ID']==sys.argv[1]))" "$id")
[ -f "$pdf" ] || { echo "Missing $pdf"; exit 1; }

work=$(mktemp -d "${TMPDIR:-/tmp}/extract_${id}_XXXX")
cp "$pdf" "$work/paper.pdf"
{ cat "extractions/prompts/${id}_prompt.md"; echo; echo "The paper is the file paper.pdf in the current folder. Read all of it before writing."; } > "$work/prompt.md"

mkdir -p extractions/raw cost/runs
echo "Running $id in $work (this can take several minutes)..."
start=$(date -u +%Y-%m-%dT%H:%M:%SZ)
cd "$work" || exit 1
args=(-p "$(cat prompt.md)" --output-format json --allowedTools "Read")
[ -n "$model" ] && args+=(--model "$model")
claude "${args[@]}" > result.json 2> stderr.txt
status=$?
cd "$REPO" || exit 1

python3 - "$work/result.json" "$id" "$start" "$model" <<'PY'
import json, sys
path, pid, start, model = sys.argv[1:5]
try:
    r = json.load(open(path, encoding="utf-8"))
except Exception as e:
    print("Could not read Claude Code output:", e); sys.exit(1)
open(f"extractions/raw/{pid}_raw.md", "w", encoding="utf-8").write(r.get("result", ""))
summary = {
    "paper": pid, "started_utc": start, "model_requested": model or "default",
    "is_error": r.get("is_error"), "num_turns": r.get("num_turns"),
    "duration_ms": r.get("duration_ms"), "total_cost_usd": r.get("total_cost_usd"),
    "usage": r.get("usage"), "modelUsage": r.get("modelUsage"), "session_id": r.get("session_id"),
}
json.dump(summary, open(f"cost/runs/{pid}_usage.json", "w", encoding="utf-8"), indent=2)
u = r.get("usage") or {}
print(f"Saved extractions/raw/{pid}_raw.md and cost/runs/{pid}_usage.json")
print(f"Tokens: input {u.get('input_tokens')}, cache write {u.get('cache_creation_input_tokens')}, "
      f"cache read {u.get('cache_read_input_tokens')}, output {u.get('output_tokens')}")
print(f"Cost (API-equivalent USD): {r.get('total_cost_usd')}   Turns: {r.get('num_turns')}   "
      f"Time: {round((r.get('duration_ms') or 0)/1000)} s   Error: {r.get('is_error')}")
PY
[ $status -ne 0 ] && { echo "Claude Code exited with status $status:"; cat "$work/stderr.txt"; }
cp "$work/prompt.md" "extractions/raw/${id}_prompt_sent.md"
echo "Working folder kept at $work"
