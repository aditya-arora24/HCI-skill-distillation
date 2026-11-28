#!/usr/bin/env python3
"""Recomputes the validation scores from the blinded score sheets.

Reads the scorers' tables (validation/blind/V0X_SY_scores.md, validation/gpt-scoring/V0X_gpt_scores.md),
unblinds them with key.json and gpt_key.json, checks every row adds up, and prints the tables
reported in validation/results.md. Run labels: A = baseline, B = with the taxonomy skill.
Usage: python3 tools/score_summary.py
"""
import json, re, sys
from pathlib import Path
from statistics import mean

root = Path(__file__).resolve().parent.parent
V = root / "validation"
problems = []

def read_table(path):
    """Returns {design: [c1..c10]} from the first score table in a scorer's file, checking totals."""
    rows = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        cells = [c.strip().strip("*") for c in line.strip().strip("|").split("|")]
        if len(cells) == 12 and re.fullmatch(r"D\d", cells[0]):
            scores, total = [int(c) for c in cells[1:11]], int(cells[11])
            if sum(scores) != total:
                problems.append(f"{path.name} {cells[0]}: criteria add to {sum(scores)}, total says {total}")
            rows.setdefault(cells[0], scores)
    return rows

key = json.loads((V / "blind/key.json").read_text())
gkey = json.loads((V / "gpt-scoring/gpt_key.json").read_text())
claude = {}                      # run -> {"S1": total, "S2": total}
criteria = {"A": [], "B": []}    # per-criterion scores, Claude scorers
for paper in ["V01", "V02"]:
    for s in ["S1", "S2"]:
        for d, sc in read_table(V / f"blind/{paper}_{s}_scores.md").items():
            run = key[f"{paper}-{s}-{d}"]
            claude.setdefault(run, {})[s] = sum(sc)
            criteria[run[4]].append(sc)
gpt = {}
for paper in ["V01", "V02"]:
    for d, sc in read_table(V / f"gpt-scoring/{paper}_gpt_scores.md").items():
        gpt[gkey[f"{paper}-GPT-{d}"]] = sum(sc)

# Check against the saved JSON files
saved = json.loads((V / "scores.json").read_text())
for run, v in claude.items():
    for s, t in v.items():
        if saved[run][s][-1] != t:
            problems.append(f"scores.json {run} {s}: {saved[run][s][-1]} vs sheet {t}")
gsaved = json.loads((V / "gpt-scoring/gpt_scores.json").read_text())
for run, t in gpt.items():
    if gsaved[run][-1] != t:
        problems.append(f"gpt_scores.json {run}: {gsaved[run][-1]} vs sheet {t}")

print("Claude scorers, mean of S1 and S2 (out of 20)")
print(f"{'Paper':6} {'Run':4} {'Baseline A':>11} {'With taxonomy B':>16}")
for paper in ["V01", "V02"]:
    m = {c: [] for c in "AB"}
    for i in "123":
        a, b = (mean(claude[f"{paper}_{c}{i}"].values()) for c in "AB")
        m["A"].append(a); m["B"].append(b)
        print(f"{paper:6} {i:4} {a:11.1f} {b:16.1f}")
    print(f"{paper:6} {'Mean':4} {mean(m['A']):11.1f} {mean(m['B']):16.1f}")

print("\nGPT scorer (out of 20)")
print(f"{'Paper':6} {'A mean':>7} {'B mean':>7} {'Gap':>6}")
both = {c: [] for c in "AB"}
for paper in ["V01", "V02"]:
    a = [gpt[f"{paper}_A{i}"] for i in "123"]; b = [gpt[f"{paper}_B{i}"] for i in "123"]
    both["A"] += a; both["B"] += b
    print(f"{paper:6} {mean(a):7.1f} {mean(b):7.1f} {mean(b) - mean(a):+6.1f}")
print(f"{'Both':6} {mean(both['A']):7.1f} {mean(both['B']):7.1f} {mean(both['B']) - mean(both['A']):+6.1f}")

print("\nClaude scorers, mean per criterion (0-2), both papers")
for i in range(10):
    print(f"C{i+1:<3} A {mean(r[i] for r in criteria['A']):.2f}   B {mean(r[i] for r in criteria['B']):.2f}")

pairs = [(saved[r]["S1"][:10], saved[r]["S2"][:10]) for r in saved]
same = sum(x == y for s1, s2 in pairs for x, y in zip(s1, s2))
print(f"\nScorer agreement: {same}/{10*len(pairs)} criterion ratings identical")

if problems:
    print("\nPROBLEMS:"); [print(" -", p) for p in problems]; sys.exit(1)
print("\nOK: score sheets, keys and saved JSON agree.")
