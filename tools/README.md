# Tools

| Script | What it does | Used |
| --- | --- | --- |
| `draw_holdout.py` | Reruns the holdout draw (seed 20261123) and prints the two papers | Check-in 2 (draw first run inline on 23 Nov; script added 28 Nov) |
| `check_frozen.sh` | Checks taxonomy and skill files against the hashes in `taxonomy/FROZEN.md` | Check-in 2 (added 28 Nov) |
| `score_summary.py` | Unblinds the score sheets with the keys, checks each row adds up, recomputes the tables in `validation/results.md` | Check-in 2 (added 28 Nov; the original tables were computed inline and match) |
| `download_papers.sh` | Downloads the 10 papers into `papers/` | Check-in 2 |
| `make_extraction_prompt.sh` | Fills `extractions/prompt.md` with one paper's details and the schema | Check-in 2 |
| `check_versions.sh` | Checks the check-in 1 files all use arXiv v3 page numbers | Check-in 1 |
| `make_with_skill_prompt.sh` | Builds the check-in 1 with-skill prompt from the current skill files | Check-in 1 |
| `run_extraction.sh` | Runs one extraction with Claude Code in an empty folder and saves token usage | Not used (see the note in the script); kept for running extraction through Claude Code or the API later |
| `estimate_tokens.py` | Estimates tokens and cost for an extraction done in the ChatGPT interface | Not used; needs `pip install tiktoken pypdf` |
