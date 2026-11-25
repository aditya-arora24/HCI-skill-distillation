# How existing tools extract knowledge from papers, and how this project differs

Short note for check-in 2 (Zeta Alpha was mentioned at the last meeting). Based on the tools' own pages and recent evaluations, checked 24 November 2026. Not a systematic survey.

## Zeta Alpha

A search and discovery platform for research and R&D teams. It combines neural search with large language models so that users can search, organise and ask questions over external literature and their own documents, and it offers multi-step "deep research" reports. It stresses answers that are traceable to verified sources, with citation trails, and can bring literature, experimental data and internal files into one knowledge base that AI agents work over. It also offers API access for building retrieval and agent integrations.

What it does: finds and answers from papers on demand (retrieval at question time).

## Elicit

An AI research assistant with a systematic-review workflow: gather papers, screen them, then extract data into columns. The extraction columns are suggested from the research question and can be edited; Elicit pilots them on a random set of 10 papers so the instructions can be refined before running them on everything. Independent evaluations find it useful as a second extractor, but recommend human checking and say prompts must be tuned and validated.

What it does: fills a table of facts per paper for one review question.

## Research prototypes

- LLM systems that extract research questions, methods and findings from papers and feed them into knowledge graphs (for example Ateia et al., TPDL 2025, which also notes that new domains can be set up with few or no examples).
- Large-scale scientific knowledge graphs built from full text (entities, claims, evidence, relations), aimed at helping research agents reason over many papers.
- Anything2Skill (cited in the supervisors' instructions): compiles documents into reusable procedural skills in a persistent "SkillBank", with taxonomy-aware merging, versioned updates, and evidence attached to each skill.

## How this project differs

| | Search and review tools (Zeta Alpha, Elicit) | This project |
| --- | --- | --- |
| Output | Answers or a fact table about papers | Design decisions: options, when each applies, cautions, links between decisions |
| When knowledge is organised | At question time | Once, in advance, into a taxonomy that grows paper by paper |
| Across papers | Papers kept side by side | Papers merged into shared entries, with agreements and conflicts recorded |
| Use | A person reads the answer | An agent uses it to design a new study |
| Evaluation | Accuracy of what was extracted | Quality of the study designs the agent produces on unseen research questions |

Closest to this project: Anything2Skill (knowledge turned into procedures, merged across sources, with evidence).

## Ideas to borrow

1. **Retrieval instead of reading everything** (Zeta Alpha, knowledge graphs). Our merges read the whole taxonomy, which will not scale past a few dozen papers (`cost/summary.md`). Storing entries separately and retrieving only those a new paper touches is the obvious next step.
2. **Pilot the extraction schema on a few papers first** (Elicit). We did this once with P01; with more papers, a small pilot set per new research area would catch schema gaps early.
3. **Human checking stays necessary.** Evaluations of Elicit reach the same conclusion as our first-pass check: AI extraction is useful, but quotes and details need verifying.

## Sources

- Zeta Alpha: https://www.zeta-alpha.com/ai-for-research-development ; https://www.zeta-alpha.com/trial-request ; https://www.g2.com/products/zeta-alpha/discuss
- Elicit: https://support.elicit.com/en/articles/4267649 ; https://support.elicit.com/en/articles/14759154 ; evaluation in Research Synthesis Methods (2026), doi:10.1017/rsm.2026.10080
- Ateia et al. (2025), LLM-Based Information Extraction to Support Scientific Literature Research and Publication Workflows: https://arxiv.org/abs/2510.04749
- Agents-K1 / scientific knowledge graphs: https://arxiv.org/pdf/2606.13669
- Anything2Skill: https://arxiv.org/abs/2606.09316
