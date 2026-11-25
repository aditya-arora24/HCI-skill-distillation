# Cost estimate

All stages were run by Claude helpers (Claude Opus 5.5) on the claude.ai plan, so nothing was billed per token. Token totals are the counts reported for each helper run. Costs below are what the same runs would cost through the API at Claude Opus 5.5 list prices: $4 per million input tokens and $20 per million output tokens (checked 24 November 2026; batch processing halves both).

The reported totals do not split input from output, so cost is estimated by assuming output equals the length of the text written (extraction) or 10–25% of tokens (merges). Treat all figures as estimates.

## Per stage

| Stage | Tokens per run | Estimated API cost per run |
| --- | --- | --- |
| Extraction of one paper (PDF read as pages) | 94,000–156,000 (mean 116,000) | $0.51–0.79 (mean $0.60) |
| Merging one paper into the taxonomy | 95,000 (1st paper) rising to 248,000 (8th) | $0.47–1.99 |
| One study design without the taxonomy | mean 73,000 | about $0.35 |
| One study design with the taxonomy | mean 151,000 | about $0.72 |

Totals for this experiment: about 4.3 million tokens across all helpers (extraction, merges, briefs, 12 design runs, 4 scoring runs), roughly $22–26 at list prices (extraction about $5, merges $8–12, design runs about $6, briefs and scoring about $2–3).

Token use per merge is in `taxonomy/merge_usage.csv`; per extraction in `cost/extraction_usage.json`; per design run in `validation/run_tokens.json`.

## How cost grows

- **Extraction is a fixed cost per paper**, set by paper length.
- **Merging grows with the taxonomy.** Each merge reads the whole taxonomy. Merge tokens rose roughly linearly: about 95,000 + 20,000 per paper already merged. The taxonomy grew by about 4,600 words per paper (6,100 words after 1 paper, 40,100 after 8), even though new entries almost stopped after paper 4 (32, 36, 38, 40, 41, 42, 42, 43). Later papers mostly add options, contexts and evidence to existing entries.
- **Extrapolation to 100 papers**, if nothing changes: extraction about $60; merges $630–900; but the taxonomy would reach about 465,000 words (about 620,000 tokens) and the last merge about 2 million tokens, more than a model can read at once. **Whole-taxonomy merging does not scale.** This supports the supervisors' idea of an external knowledge base: store entries separately, retrieve only the entries a new paper touches, and merge those.
- **Using the taxonomy** roughly doubles the cost of each design run, because the agent reads entries. With retrieval, this would grow with the entries relevant to the study, not with the size of the whole taxonomy.

## PDF vs text, and agent overhead

Tested on P01 and P02 (`cost/format-experiment.md`). Converting the PDF to Markdown with page markers halves the input tokens (P01: about 54,500 to 22,600) and cuts the cost of one direct API call by 27–39%, to about $0.22–0.24 per paper, with no loss of accuracy. Arxiv HTML is no cheaper than Markdown made from the PDF and loses page numbers.

The larger saving is elsewhere: each extraction here ran as a separate agent, which adds about 55,000 tokens of fixed overhead before the paper is read. That overhead, not the PDF, explains most of the gap between the paper's size (16,000–33,000 tokens) and the 94,000–156,000 tokens each extraction used. The extraction costs above (about $0.60 per paper) therefore include that overhead; a direct API call from Markdown would cost about $0.22–0.24, or about half that with the batch API.
