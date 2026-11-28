#!/usr/bin/env python3
"""Estimate API token usage and cost for one extraction run done in the ChatGPT interface.

Not used in the end: the extractions were run by Claude helpers instead (see cost/summary.md).

ChatGPT does not show token counts, so this counts the tokens of what was sent (prompt + paper text)
and what came back (raw output), and prices them at the API rate for the same model.

Usage:
  python3 tools/estimate_tokens.py P01 --continues 1 --in-price 1.25 --out-price 10
  python3 tools/estimate_tokens.py P01 --paper-text html.txt ...   (count an HTML version instead of the PDF)

Prices are USD per 1M tokens for the model shown in ChatGPT; take them from https://openai.com/api/pricing
Needs: pip3 install tiktoken pypdf
"""
import argparse, csv, json, datetime, sys
from pathlib import Path

ap = argparse.ArgumentParser()
ap.add_argument("paper")
ap.add_argument("--continues", type=int, default=0, help='number of "continue" messages sent')
ap.add_argument("--in-price", type=float, required=True, help="USD per 1M input tokens")
ap.add_argument("--out-price", type=float, required=True, help="USD per 1M output tokens")
ap.add_argument("--model", default="", help="model name as shown in ChatGPT")
ap.add_argument("--paper-text", default="", help="text file to count instead of the PDF (e.g. HTML version)")
a = ap.parse_args()

root = Path(__file__).resolve().parent.parent
row = next(r for r in csv.DictReader(open(root / "papers/corpus.csv", encoding="utf-8")) if r["ID"] == a.paper)
prompt = (root / f"extractions/prompts/{a.paper}_prompt.md").read_text(encoding="utf-8")
output = (root / f"extractions/raw/{a.paper}_raw.md").read_text(encoding="utf-8")

if a.paper_text:
    paper = Path(a.paper_text).read_text(encoding="utf-8"); source = a.paper_text
else:
    from pypdf import PdfReader
    paper = "\n".join(p.extract_text() or "" for p in PdfReader(root / row["File"]).pages); source = row["File"]

try:
    import tiktoken
    enc = tiktoken.get_encoding("o200k_base")
    count = lambda s: len(enc.encode(s)); method = "tiktoken o200k_base"
except Exception as e:
    count = lambda s: round(len(s) / 4); method = f"approximation, 4 characters per token (tiktoken unavailable: {e})"

t_prompt, t_paper, t_out = count(prompt), count(paper), count(output)
turns = a.continues + 1
# Each turn resends the whole conversation so far. Output is assumed split evenly across turns.
first_input = t_prompt + t_paper
total_input = sum(first_input + i * (t_out / turns + 5) for i in range(turns))
cost = total_input / 1e6 * a.in_price + t_out / 1e6 * a.out_price

result = {
    "paper": a.paper, "date": datetime.date.today().isoformat(), "model": a.model,
    "counting_method": method, "paper_text_source": source,
    "tokens": {"prompt": t_prompt, "paper_text": t_paper, "output_visible": t_out,
               "turns": turns, "input_total_all_turns": round(total_input)},
    "prices_usd_per_1M": {"input": a.in_price, "output": a.out_price},
    "estimated_cost_usd": round(cost, 4),
    "not_counted": ["hidden reasoning tokens (billed as output by the API)",
                    "ChatGPT system prompt and how ChatGPT itself processes the PDF",
                    "any caching discount"],
}
out = root / f"cost/estimates/{a.paper}{'_alt' if a.paper_text else ''}.json"
out.parent.mkdir(parents=True, exist_ok=True)
json.dump(result, open(out, "w", encoding="utf-8"), indent=2)
print(f"{a.paper}: prompt {t_prompt}, paper {t_paper}, output {t_out} tokens; "
      f"input over {turns} turn(s) {round(total_input)}; estimated cost ${cost:.4f}  ({method})")
print("Saved", out.relative_to(root))
