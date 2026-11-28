# Check-in 2 corpus

Ten papers: eight for extraction, two held out for validation. Full list with links in `corpus.csv` (opens in Excel or Numbers).

## How the papers were chosen

**Extraction (P01–P08).** Schemmer et al. (2023) from check-in 1, plus the seven papers Gaole and Nilay list under "Next empirical papers" in `materials/instruction_Nov2.md`, section 8. All are in `materials/dissertation.bib`. Their notes on each paper are copied into `corpus.csv` and should be followed during extraction (for example, keep the two experiments in P02 separate; start with one study in P05).

**Holdout (V01–V02).** Drawn at random from papers in the bibliography that are not in section 8.

- Pool: bibliography papers on AI-assisted decision making with an empirical user study, published 2023 or later (recent papers are less likely to be memorised by the model). Wang & Yin (2021) was considered and left out because it is older.
- Pool, sorted by BibTeX key: `chen2023understanding`, `he2023stated`, `salimzadeh2023missing`, `salimzadeh2024dealing`
- Draw: Python 3.13, `random.Random(20261123).sample(pool, 2)`
- Result: the draw returns `salimzadeh2024dealing` and `chen2023understanding` (in that order). They were labelled in alphabetical order of BibTeX key: `chen2023understanding` (V01), `salimzadeh2024dealing` (V02). (Corrected 28 November 2026: an earlier version of this line did not say how the labels were assigned. The two papers selected are unchanged.)
- Drawn on 23 November 2026, before any extraction. Only titles and venues were looked at when building the pool.

Anyone can rerun the draw with `python3 tools/draw_holdout.py` and get the same two papers.

## Holdout rules

Until the taxonomy is frozen (recorded with file hashes in `taxonomy/FROZEN.md`):

- Do not open `papers/holdout/` or read the holdout papers.
- Do not include them in any prompt, note or extraction.
- Do not let the extraction agent access the folder.

After the freeze, the brief for each holdout is written from its abstract and introduction only.

## Known issues

- V02 is co-authored by Gaole He, as is P07. He can judge whether a generated design is sensible, but cannot score blind.
- V01 cites several extraction papers (it builds on the same literature). This is expected within one research area, but it means V01 is closer to the extraction set than a random paper from outside the area would be.
- Most PDFs are arXiv or authors' copies, not the publisher's version. Page numbers in extractions refer to the copy in this folder.

## Downloading

PDFs are kept on this computer only (see `.gitignore`). To download them, run from the repository folder:

```bash
./tools/download_papers.sh
```
