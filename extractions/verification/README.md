# Independent verification of the eight extractions

24 November 2026. Each extraction was checked row by row by a fresh Claude helper that saw only the paper's PDF and the extraction, with instructions to find every error (`instructions.md`). Reports: `PXX_verification.md`.

| Paper | Rows | Correct | Minor | Wrong | Unverifiable |
| --- | --- | --- | --- | --- | --- |
| P01 | 118 | 113 | 5 | 0 | 0 |
| P02 | 122 | 122 | 0 | 0 | 0 |
| P03 | 130 | 127 | 2 | 1 | 0 |
| P04 | 151 | 148 | 3 | 0 | 0 |
| P05 | 109 | 102 | 7 | 0 | 0 |
| P06 | 120 | 117 | 3 | 0 | 0 |
| P07 | 114 | 109 | 4 | 1 | 0 |
| P08 | 121 | 115 | 4 | 2 | 0 |
| **Total** | **985** | **953 (96.8%)** | **28 (2.8%)** | **4 (0.4%)** | **0** |

The four wrong rows:

- P03-7-08: a correlation given as r = −.18; the figure shows r = −.16.
- P07-7-11: two counts swapped (6 underestimating and 11 accurate, not the reverse).
- P08-7-05 and P08-7-07: "None given" for the authors' reason, although the paper gives one.

Minor issues were mostly status labels (for example "Reported" where the paper does not report the item), quotes that are not verbatim, and "None given" where a reason exists.

## Effect on the taxonomy

None of the four wrong facts appears in a taxonomy entry: the swapped counts and the wrong correlation were never copied into an entry, and the reason missing from P08-7-07 is already in the taxonomy from another P08 row. The frozen taxonomy and the validation results therefore stand. 31 rows with Minor or Wrong verdicts are cited somewhere in the taxonomy; none changes what an entry says.

## Corrected files

`extractions/PXX.md` = the raw extraction with the four wrong rows corrected and the full verification log appended. The raw files in `extractions/raw/` are unchanged.

## Caveat

This is AI checking AI, with a different helper and an instruction to look for errors. It is not a substitute for a person checking a sample. The P01 extraction was also compared with Aditya's own check-in 1 evidence record (`extractions/P01_prompt-test.md`).
