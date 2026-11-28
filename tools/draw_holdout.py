#!/usr/bin/env python3
"""Reruns the holdout draw from papers/README.md.

The pool and seed are the ones recorded before any extraction (23 November 2026).
The draw returns salimzadeh2024dealing, chen2023understanding (in that order, on Python 3.11-3.13).
The labels V01 and V02 were then given in alphabetical order of BibTeX key:
V01 = chen2023understanding, V02 = salimzadeh2024dealing.
Usage: python3 tools/draw_holdout.py
"""
import random

pool = sorted(["chen2023understanding", "he2023stated",
               "salimzadeh2023missing", "salimzadeh2024dealing"])
drawn = random.Random(20261123).sample(pool, 2)
print("Pool:", ", ".join(pool))
print("Drawn (in draw order):", ", ".join(drawn))
for label, key in zip(["V01", "V02"], sorted(drawn)):
    print(f"{label}: {key}")
