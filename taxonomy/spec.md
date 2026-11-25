# Taxonomy specification

The taxonomy organises methodological knowledge for designing **experimental user studies in AI-assisted decision making**, built only from the paper extractions in /home/claude/tax/ext/ (PXX_raw.md). It will later be given to an AI agent that designs new studies, so entries must say when an option fits, not only what papers did.

## Rule from the project supervisors (follow it strictly)

"When combining evidence across papers, preserve differences in task, participants, AI behavior, and measures rather than turning context-dependent findings into universal rules."

So: never state a recommendation more broadly than the evidence supports. If only one paper did something, say so. If papers differ, show the options and the context each was used in. If they conflict, record the conflict.

## Categories

Start from these. Add, split or merge categories only when the papers require it, and record every such change in the change log with the reason.

- C1 Research question and hypotheses
- C2 Task scenario and materials (task, data, instance selection, AI model and its accuracy, interface)
- C3 Experimental conditions (manipulations, baselines, controlled factors, assignment, between/within)
- C4 Participants (recruitment, eligibility, sample size, exclusions, attention checks, incentives)
- C5 Measurement and data collection (procedure, trial sequence, training, feedback, each measure and its definition)
- C6 Analysis (comparisons, unit of analysis, repeated measures, tests and models, thresholds, corrections)
- C7 Validity threats and limitations

C1–C3, C5 and C6 follow the supervisors' five design decisions (refining an RQ, designing task scenarios, specifying conditions, planning measurement and collection, planning analysis). C4 and C7 are additions.

## Entry format

Each entry is one design decision or one reusable method element (for example "Recording an initial decision before AI advice", "Choosing a reliance measure", "Setting the AI's accuracy in the study"). Prefer fewer, richer entries over many thin ones; merge entries that describe the same decision.

```
### T-C5-03: <short name>

- **Decision it addresses:** <the design question a researcher faces>
- **Options seen in the papers:**
  - <option>: <how it was done>, in <paper IDs> (<context: task, participants, AI behaviour>)
  - <option>: ...
- **Applies when:** <conditions under which the papers used it, drawn from their contexts; say "seen only in ..." when based on one paper>
- **Cautions:** <limitations, side effects or known problems the papers report; when not to use it>
- **Depends on / affects:** <links to other entries by ID, e.g. "requires T-C5-01">
- **Agreement across papers:** <agree / differ / conflict, with a one-line explanation>
- **Evidence:** <extraction row IDs, e.g. P01-5-08, P07-5-12>
- **Support:** <number of papers; whether Reported or Inferred>
```

Wording rules: plain English, short sentences. Content only from the extractions; no outside knowledge, no other papers. Cite extraction row IDs for every claim. Formulas copied exactly from the extraction.

## Reporting gaps

Do not create entries for the section 9 checklists; a separate table covers them. But if a gap matters for a design decision (for example nobody reports how trials were ordered), mention it under Cautions of the relevant entry.

## Files

- /home/claude/tax/work/taxonomy.md : the taxonomy (header, category list with one-line definitions, then entries grouped by category in ID order)
- /home/claude/tax/work/changelog.md : append a section per merge: paper added, entries added, entries changed (and how), category changes and why, conflicts found

Entry IDs never change once assigned. If entries are merged, keep the lower ID and note the merged ID in the change log.
