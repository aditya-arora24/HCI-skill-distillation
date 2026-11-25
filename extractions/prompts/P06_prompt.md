You are extracting the methodology of one empirical research paper on AI-assisted decision making. The attached PDF is the paper. Your output will be checked line by line against the PDF, so accuracy matters more than completeness of wording.

Paper: P06, Zhang, Buchner, Liu, Butz (2024). You Can Only Verify When You Know the Answer: Feature-Based Explanations Reduce Overreliance on AI for Easy Decisions, but Not for Hard Ones. Mensch und Computer 2024.
Copy attached: Authors' copy (LMU), 15 pages
Note from the project supervisors for this paper: Selecting task instances; difficulty as a boundary condition

Task

Fill in the extraction schema below for this paper. Return one Markdown document that follows the file layout exactly, with every section present, in the same order.

Rules

1. Use only this paper. Do not use your own knowledge of the paper, other papers, or later versions. If something is not in the attached PDF, it is not in the paper.
2. Every row needs a page number. Use the page numbers printed on the pages. If the pages are not numbered, use PDF page numbers and say so at the top.
3. Record what the paper did and said. Do not judge whether it was a good choice, and do not say when the method would apply in other studies.
4. In "Reason given by the authors", write a reason only if the paper gives one. Otherwise write "None given".
5. Status is Reported, Inferred or Reported (inconsistent). Use Inferred only when the item follows from what the paper states but is not said directly, and explain the inference in the row. If the paper contradicts itself, give both versions with their pages and use Reported (inconsistent).
6. Copy formulas exactly as written in the paper.
7. If the paper reports more than one study, give each study its own context block in section 0 and tag every row with its study ID.
8. In section 9, go through every item of the fixed checklist. Mark each Reported (with page) or Not reported. Do not skip any.
9. Do not summarise the paper's contribution or add a conclusion. Return only the filled-in document.
10. If you are unsure about a row, keep it and add "(unsure)" to the Status cell rather than leaving it out.

Extraction schema

# Extraction schema (check-in 2)

Every extraction paper (P01–P08) is extracted into one file, `extractions/PXX.md`, using this schema. The same schema and the same prompt (`extractions/prompt.md`) are used for all eight papers so the files can be compared.

Based on the check-in 1 evidence record (`2-evidence/evidence-record.md`): same status labels, same rule that every item has a page number.

## Principle

Extraction records **what the paper did and said**, with page numbers. It does not decide when a method applies in general. That happens later, when the taxonomy is built and papers are compared. Keeping the two apart stops one paper's choices from turning into general rules too early, which the supervisors warn against in `instruction_Nov2.md` section 8.

## File layout

```
# PXX: <short citation>

Paper file: papers/extraction/<file>.pdf
Version: <as in papers/corpus.csv>
Page numbers: <printed page numbers of this copy, or PDF page numbers if pages are not numbered; say which>
Extracted by: <model and interface, or person>   Date: <date>
Verified by: <person>   Date: <date>
Supervisors' note for this paper: <copied from corpus.csv>

## 0. Study context
(one block per study if the paper reports more than one)

## 1. Research question and hypotheses
## 2. Task scenario and materials
## 3. Conditions
## 4. Participants
## 5. Measurement and data collection
## 6. Analysis
## 7. Findings that matter for design
## 8. Limitations and boundaries stated by the authors
## 9. Reporting gaps
```

## Section 0: Study context

One block per study, in this form:

| Field | Value | Page |
| --- | --- | --- |
| Study ID | S1, S2, ... (S1 if only one study) | |
| Task | What participants decided, and on what data | |
| Participants | Platform or population, final N | |
| AI behaviour | Model, accuracy shown to or experienced by participants, how advice was presented | |
| Design | Between-, within- or mixed; number of conditions | |
| Main measures | Names only (details go in section 5) | |

These four context fields (task, participants, AI behaviour, measures) are the ones the supervisors say must be preserved when combining papers.

## Sections 1–8: Item tables

Each section is a table with these columns:

| ID | Study | Item | What the paper did or says | Reason given by the authors | Page | Status |
| --- | --- | --- | --- | --- | --- | --- |

- **ID**: `PXX-<section>-<number>`, e.g. `P02-3-01`. IDs never change once assigned, so the taxonomy can cite them.
- **Study**: S1, S2, ... or "all".
- **Item**: a short name (e.g. "Condition assignment", "RAIR formula").
- **What the paper did or says**: factual, in our own words; formulas copied exactly.
- **Reason given by the authors**: why they made this choice, only if the paper says so. Otherwise write "None given". Do not supply a reason ourselves.
- **Page**: page number(s) in the copy named at the top of the file.
- **Status**: one of
  - `Reported`: stated in the paper
  - `Inferred`: follows from what the paper states but is not said directly; explain the inference in the row
  - `Reported (inconsistent)`: the paper states it in conflicting ways; give both versions and pages

What goes in each section:

| Section | Covers | Source of category |
| --- | --- | --- |
| 1. Research question and hypotheses | RQs, constructs, hypotheses, predicted direction | Supervisors (refining an RQ or hypothesis) |
| 2. Task scenario and materials | Task, dataset, instance selection, AI model and its accuracy, interface | Supervisors (designing task scenarios) |
| 3. Conditions | Manipulations, baselines, controlled factors, covariates, between/within, assignment | Supervisors (specifying experimental conditions) |
| 4. Participants | Platform, eligibility, sample size and its justification, exclusions, attention checks, payment and bonus | Added (not one of the supervisors' five) |
| 5. Measurement and data collection | Trial procedure and order, training, feedback, each measure's definition, formula or instrument, when it is collected | Supervisors (planning measurement and collection) |
| 6. Analysis | Comparisons, unit of analysis, handling of repeated trials, tests, models, assumption checks, significance thresholds, corrections | Supervisors (planning analysis) |
| 7. Findings that matter for design | Only results a future designer would act on: failed manipulations, null effects, ceiling or floor effects, effect sizes, unexpected behaviour | Added |
| 8. Limitations and boundaries | What the authors say limits the method or its reuse | Added (as in check-in 1) |

## Section 9: Reporting gaps

Check every item in this fixed list for every paper, so gaps can be compared across papers. Mark each `Reported` (with page), or `Not reported`.

| ID | Item checked | Finding | Page(s) checked | Status |
| --- | --- | --- | --- | --- |

Fixed checklist:

1. Sample size justification (power analysis or other reason)
2. Eligibility criteria (country, language, approval rate, expertise)
3. Exclusion criteria and number excluded
4. Attention or manipulation checks
5. Payment and the basis of any bonus
6. How condition assignment was done
7. Order of trials within a participant (randomised, fixed, counterbalanced)
8. How task instances were selected
9. AI accuracy: what was reported, and on which data
10. Whether participants were told the AI's accuracy
11. Training and practice trials; feedback during the task
12. Unit of analysis (trial, participant)
13. Handling of repeated measures within participants
14. Correction for multiple comparisons
15. Pre-registration
16. Availability of data, materials or code
17. Ethics approval

## Rules

- Only the paper. No outside knowledge, other papers, or later author clarifications (for P07 the supervisors ask for these to be kept separate; if used, put them in a separate section at the end, marked "Not from the paper").
- Multi-study papers: give each study its own context block and tag every row with its study. Follow the supervisors' note for the paper (P02: keep the two experiments separate; P05: start with one study).
- Raw AI output is saved unedited as `extractions/raw/PXX_raw.md`. Corrections are made in `extractions/PXX.md` and listed in a "Verification log" at the end of that file: row ID, what changed, why.

