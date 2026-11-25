# Check-in 2: what was done and what we found

Written 24 November 2026, for the check-in on Thursday 26 November 2026 (3:30pm IST) with Gaole He and Nilay Aishwarya. This file explains, in plain words, everything done for check-in 2 and the results. The formal write-up is the check-in 2 report (Claude Docs) and `check-in-2/slides.html`.

---

## 1. The starting point

In check-in 1, one paper (Schemmer et al. 2023, on appropriate reliance on AI advice) was turned into one AI skill and tested. The skill captured that paper well, but a skill built from one paper cannot show whether the knowledge carries over to new research questions.

At the check-in 1 meeting, the supervisors asked for the next step to be:

- about 10 papers from one research area, 8 to learn from and 2 kept completely unseen for testing;
- the knowledge organised into a taxonomy (a structured map of design decisions), not one big skill or prompt;
- a narrow focus (experimental study design), not the whole research process;
- a test of whether an AI agent designs better studies with the taxonomy than without it, judged on quality rather than on copying the original paper;
- an estimate of the API cost per paper and how it scales;
- the limitations stated clearly.

## 2. Planning decisions

- **Domain and focus.** Human-AI decision making (reliance, trust, explanations); only the design of experimental user studies.
- **Papers.** An AI-suggested list of 10 papers was reviewed critically and rejected: most of its papers were not in Gaole's bibliography, it ignored the supervisors' own list, and several papers came from the same two research groups. Instead, the 8 extraction papers are Schemmer (from check-in 1) plus the 7 papers the supervisors listed in section 8 of their instructions (`materials/instruction_Nov2.md`).
- **Holdout papers.** Chosen at random so nobody could pick papers that suit the taxonomy. The pool was the four papers in Gaole's bibliography that are outside section 8, report an empirical study of AI-assisted decision making, and were published in 2023 or later (recent papers are less likely to be known to the AI). Two were drawn with a fixed, recorded random seed (`random.Random(20261123)`), before any extraction:
  - V01: Chen et al. 2023, human intuition and reliance (CSCW)
  - V02: Salimzadeh, He and Gadiraju 2024, prognostic vs diagnostic tasks (CHI)
- **Starting categories.** The taxonomy started from the five design decisions in the supervisors' instructions (refining the research question, designing the task, specifying conditions, planning measurement, planning analysis).

| ID | Extraction paper |
| --- | --- |
| P01 | Schemmer et al. 2023 (IUI) |
| P02 | Zhang, Liao and Bellamy 2020 (FAT*), two experiments kept separate |
| P03 | Buçinca, Malaya and Gajos 2021 (CSCW) |
| P04 | Bansal et al. 2021 (CHI) |
| P05 | Vasconcelos et al. 2023 (CSCW), Study 1 only, as the supervisors asked |
| P06 | Zhang, Buchner, Liu and Butz 2024 (Mensch und Computer) |
| P07 | He, Kuiper and Gadiraju 2023 (CHI) |
| P08 | Ma et al. 2025 (CHI) |

## 3. Setup

- All 10 PDFs were downloaded with `tools/download_papers.sh` (run by Aditya, because the AI's sandbox cannot reach arXiv or ACM). V02 came from TU Delft's open repository after ACM blocked the script.
- The holdout PDFs were stored in `papers/holdout/` and not opened until the taxonomy was frozen.
- The version of every paper (arXiv version, authors' copy, page count) is recorded in `papers/corpus.csv`, because all page numbers refer to those copies.

**Which tool ran the extractions.** Claude Code was tried first, but the only login available was a paid API account not meant for this project, so it was not used. ChatGPT was considered next. In the end, the extraction, taxonomy and testing were run by separate Claude helpers inside the claude.ai chat, so nothing was billed per token.

## 4. Extraction

**What it is.** Each paper was turned into a structured form describing exactly how its study was designed.

**The form** (`extractions/schema.md`):

- a study-context block for each study: task, participants, AI behaviour, design, measures;
- eight sections of item tables: research question and hypotheses, task and materials, conditions, participants, measurement and data collection, analysis, findings that matter for design, limitations;
- a fixed checklist of 17 details that papers often leave out (sample size justification, trial order, unit of analysis, pre-registration and so on).

Every row has a page number, the authors' stated reason ("None given" if there is none), and a status: Reported, Inferred, or Reported (inconsistent).

One design choice matters here. The form records only what each paper did. It does not say when a method applies in general; that is decided later, in the taxonomy, where papers can be compared. This follows the supervisors' warning against turning one paper's choices into general rules.

**How it was run.** The prompt (`extractions/prompt.md`) is the same for all eight papers, with only the paper's name and the supervisors' note changed. Each paper went to a fresh Claude helper that could see only that paper's PDF and the prompt, not the rest of the project.

**Testing the prompt first.** Schemmer was extracted first and compared with Aditya's check-in 1 evidence record. It found the same items, including the paper's own inconsistencies (exclusion described as a "manipulation check" and as an "attention check"; the confidence result in the text contradicting Table 3). So the prompt was kept unchanged for the other seven (`extractions/P01_prompt-test.md`).

**Result.** 8 extraction files, 104 to 133 rows each, saved unedited in `extractions/raw/`.

**What the papers leave out** (from the 17-item checklist): only 1 of 8 papers states its unit of analysis, 1 is pre-registered, 2 mention ethics approval and 3 justify their sample size. All 8 report payment, how task instances were chosen, the AI's accuracy and training. An agent built from these papers can therefore learn little about the details they do not report.

## 5. Checking the extractions

Two rounds of checks.

**Automatic check.** Every file has all sections and all 17 checklist items. All 294 quoted phrases were searched for in the PDFs; two looked like real problems, and the rest were formulas, text inside figures, or broken characters from PDF text extraction (`extractions/first-pass-check.md`).

**Independent review.** For each paper, a new helper, given only the PDF and the extraction and told to find every error, checked every row.

| Result | Rows |
| --- | --- |
| Correct | 953 of 985 (96.8%) |
| Minor issue | 28 (mostly status labels, quotes not word for word, "None given" where a reason exists) |
| Wrong | 4 |
| Could not be found in the paper | 0 |

The four wrong rows:

- P03: a correlation given as −.18; the figure shows −.16.
- P07: two counts swapped (6 underestimating and 11 accurate, not the reverse).
- P08: two rows with "None given" although the paper gives the authors' reason.

These were corrected in `extractions/P01.md` … `P08.md`, each with a full verification log at the end. The raw files are unchanged. None of the four wrong facts appears in the taxonomy, so the frozen taxonomy and the test results are unaffected. Reports are in `extractions/verification/`.

## 6. The taxonomy

**What it is.** A structured map of the design decisions a researcher faces, built from the eight extractions. It has 43 entries in 7 categories. Each entry gives:

- the decision (for example "how to record whether people relied on the AI");
- the options the papers chose, and in what context (task, participants, AI behaviour);
- when each option applies;
- cautions and known problems;
- links to other decisions that depend on it;
- how far the papers agree, differ or conflict;
- the extraction rows that support it.

The format borrows from Anything2Skill, the paper the supervisors pointed to, which stores skills with conditions for use, contraindications and evidence.

| Category | Entries |
| --- | --- |
| C1 Research question and hypotheses | 5 |
| C2 Task scenario and materials | 8 |
| C3 Experimental conditions | 5 |
| C4 Participants (added) | 4 |
| C5 Measurement and data collection | 12 |
| C6 Analysis | 6 |
| C7 Validity threats and limitations (added) | 3 |

**How it was built.** One paper at a time, in eight merges. Each merge was done by a fresh helper that read the specification (`taxonomy/spec.md`), the current taxonomy and one new extraction, then extended existing entries or added new ones and logged every change (`taxonomy/changelog.md`). A copy after each merge is in `taxonomy/snapshots/`. New entries almost stopped after the fourth paper (32, 36, 38, 40, 41, 42, 42, 43); later papers mostly added options, contexts and evidence to existing entries.

**Checks.** All 866 extraction rows cited in the taxonomy were checked to exist, and 95% of all extraction rows are used somewhere. 30 entries draw on three or more papers; 3 rest on one paper and say so.

**It keeps disagreements.** For example:

- Explanations increased reliance on correct AI advice in P01, but not in P07, even though P07 used the same setup and the same measures.
- No human-AI team beat both the human and the AI alone in P01, P02 or P03, but every team condition did in P04.
- P05 makes tasks harder by adding effort; P06 measures how ambiguous each task item is, and says these are different kinds of difficulty.

**The skill.** A short file (`skill/study-design-knowledge/SKILL.md`) tells an AI agent how to use the taxonomy: list the design decisions, look up the matching entries, compare contexts before choosing an option, treat one-paper entries as examples rather than rules, flag conflicts, and mark anything not from the taxonomy as general practice.

**Freeze.** The taxonomy and skill were frozen at 09:13 UTC on 24 November, with a SHA-256 hash of every file (`taxonomy/FROZEN.md`), before anyone opened the holdout papers. The hashes still match.

## 7. The test on the two unseen papers

**Briefs.** Only after the freeze, a fresh helper read the abstract and introduction of each holdout paper and wrote a short research brief: background, research questions, focus and setting. It was told to leave out anything about how the paper's study was designed or what it found. Both briefs were checked and contain no design details.

**Designs.** The same AI model and the same instructions produced:

- 3 designs per paper **without** the taxonomy (brief only, plus the model's own knowledge);
- 3 designs per paper **with** the taxonomy (brief plus the skill).

That is 12 designs, each by a fresh helper, each with the same eight headings and at most 2,000 words.

**Scoring.** Scoring means marking each design like an exam: 10 questions (research alignment, design, conditions, participants, variables, procedure, measurement, analysis, completeness, justification), each scored 0 (missing or wrong), 1 (partly right) or 2 (good and justified), for a maximum of 20. The scoring was **blind**: source notes were removed and the designs were relabelled D1 to D6 in a random order, so the scorers could not tell which used the taxonomy. Scorers saw the published paper only to understand the area and were told not to reward designs for resembling it.

Two independent Claude scorers marked every design. Then, to check that Claude was not favouring its own work, Aditya ran the same blinded designs through GPT in ChatGPT.

**Results** (mean score out of 20):

| Paper | Scorer | Without taxonomy | With taxonomy | Gain |
| --- | --- | --- | --- | --- |
| V01 | Claude scorers | 16.5 | 19.3 | +2.8 |
| V01 | GPT | 17.7 | 18.3 | +0.7 |
| V02 | Claude scorers | 16.7 | 19.5 | +2.8 |
| V02 | GPT | 16.7 | 19.7 | +3.0 |

- With the taxonomy, designs scored higher in all four comparisons.
- The gain is clear on V02 with every scorer. On V01, GPT saw only a small gain and tied one baseline design with the best taxonomy design.
- The two Claude scorers gave the same mark on 88% of criteria; GPT's totals correlated with theirs at r = 0.84.
- The gains were in conditions, analysis, variables and measurement. Participants scored slightly lower with the taxonomy.

**What the taxonomy fixed**, according to the scorers' comments:

- V01: two baseline designs recorded people's reasoning after they saw the AI's advice, which makes the main tests nearly circular. Designs with the taxonomy recorded a first decision and reasoning before the advice.
- V02: two baseline designs changed the number of answer options along with task complexity, which mixes up the two. Designs with the taxonomy held the options and the AI's accuracy constant and analysed each trial properly.

Full details: `validation/results.md`; GPT scoring in `validation/gpt-scoring/`.

## 8. Cost

All runs used Claude on the claude.ai plan, so nothing was charged per token. The costs below are what the same work would cost through the API at Claude Opus 5.5 list prices ($4 per million input tokens, $20 per million output tokens). They are estimates.

| Stage | Tokens | Estimated cost |
| --- | --- | --- |
| Extracting one paper | 94,000–156,000 | about $0.60 |
| Merging one paper into the taxonomy | 95,000 (1st) to 248,000 (8th) | $0.47–1.99 |
| One design without the taxonomy | about 73,000 | about $0.35 |
| One design with the taxonomy | about 151,000 | about $0.72 |
| Whole experiment | about 4.3 million | about $22–26 |

**The main finding on scaling.** Extraction costs a fixed amount per paper, but each merge reads the whole taxonomy, so merging gets more expensive with every paper. At 100 papers the taxonomy would be about 620,000 tokens and the last merge about 2 million tokens, more than a model can read at once. So the current approach will not scale. Storing entries separately and retrieving only the ones a new paper touches (the external knowledge base the supervisors mentioned) is the way past this.

**PDF versus text (tested).** On P01 and P02, the same extraction was run from the PDF, plain text, Markdown converted from the PDF, and the arXiv HTML version, and each result was independently checked. Markdown with page markers halved the input tokens and cut the cost of one direct API call by 27–39%, to about $0.22–0.24 per paper, with the same accuracy. HTML was no cheaper than Markdown and lost page numbers. The bigger finding: running each extraction as a separate agent added about 55,000 tokens of overhead before the paper was even read, so most of the $0.60 per paper above is overhead. Direct API calls on Markdown, ideally batched, are the cheapest route. Details: `cost/format-experiment.md`.

Details: `cost/summary.md`.

## 9. Limitations

1. **Only two test papers, three designs each.** The result is exploratory; no statistical test is meaningful.
2. **The AI already knows this literature.** The designs made without the taxonomy cited several extraction papers from memory, and two even cited the V02 paper itself. So the test compares a well-read model with and without organised knowledge, not knowledge against none, and the test papers were probably not unseen by the model. Using GPT would not have avoided this: what matters is whether a paper was published before the model's training cutoff.
3. **AI scored AI.** Claude wrote the designs; Claude and GPT scored them. No person has scored them yet.
4. **Ceiling effect.** Designs with the taxonomy scored 19–20, so the rubric cannot tell them apart.
5. **More reading, not only better knowledge.** Designs with the taxonomy used about twice the tokens; some of the gain could come from the extra thinking rather than the content.
6. **Extraction checked by AI, not yet by a person.**
7. **Narrow set of papers.** All eight are online experiments, mostly crowdsourced, on classification-style decisions.
8. **Gaole co-authored two of the papers** (P07 and V02).

## 10. Suggested next steps

1. Test papers published after the model's training cutoff, or first check that the model cannot already describe a paper's method from its title.
2. Ask Gaole and Nilay to score a sample of designs blind.
3. Add a third test condition with a generic checklist of similar length, to separate the taxonomy's content from the extra deliberation.
4. Use a finer rubric so strong designs can be told apart.
5. Store taxonomy entries separately and merge each new paper only into the entries it touches; measure whether merge cost then stays flat.
6. Run extraction as direct API calls on Markdown made from the PDF (already tested on two papers).
7. Scale to 20–30 papers, including some outside crowdsourced classification tasks.

## 11. Existing tools

A short comparison is in `check-in-2/related-tools.md`. Zeta Alpha and Elicit find and extract information from papers when a question is asked; this project instead organises design decisions once, in advance, with when each applies, and tests them by the quality of new study designs. The closest work is Anything2Skill. Ideas worth borrowing: retrieval instead of reading everything, piloting the extraction form on a few papers first, and keeping a person in the checking loop.

## 12. Who did what

- **Aditya:** set the direction with the supervisors, agreed each decision, did the admin (sharing the check-in 1 report and repository, WhatsApp group, shared notes, messaging the supervisors), downloaded the papers, ran the GPT scoring, and will check a sample and present.
- **Claude (this chat):** planning advice, the paper selection review, the holdout draw, the extraction form and prompt, scripts, running the extraction, checks, taxonomy, test and scoring through separate helpers, the cost estimate, the report and the slides.

Every prompt and raw AI output is saved unedited, and AI contributions are logged in `history.md`.

## 13. What is left before Thursday

- Check a few extraction rows by hand (for example the four that were corrected), so a person has checked a sample.
- Read the report and slides once; skim `taxonomy/index.md` and a few entries.
- Commit and push: `git add -A && git commit -m "Check-in 2" && git push`
- Send the report and slides to Gaole and Nilay about an hour before the meeting, and update the shared notes document.
- In the meeting, ask whether they would score some designs blind.

## 14. Where everything is

| What | Where |
| --- | --- |
| Plan and scope | `check-in-2/plan.md`, `check-in-2/scope.md` |
| Papers and holdout draw | `papers/README.md`, `papers/corpus.csv` |
| Extraction form and prompt | `extractions/schema.md`, `extractions/prompt.md`, `extractions/prompts/` |
| Raw extractions | `extractions/raw/` |
| Corrected extractions | `extractions/P01.md` … `P08.md` |
| Checks | `extractions/first-pass-check.md`, `extractions/verification/` |
| Taxonomy | `taxonomy/index.md`, `taxonomy/taxonomy.md`, `taxonomy/entries/` |
| How the taxonomy was built | `taxonomy/spec.md`, `taxonomy/changelog.md`, `taxonomy/snapshots/`, `taxonomy/merge_usage.csv` |
| Freeze record | `taxonomy/FROZEN.md` |
| Skill | `skill/study-design-knowledge/SKILL.md` |
| Test materials and results | `validation/` (briefs, prompts, rubric, 12 designs, blinded packets, scores, `results.md`) |
| GPT scoring | `validation/gpt-scoring/` |
| Cost | `cost/summary.md`, `cost/extraction_usage.json` |
| Existing tools | `check-in-2/related-tools.md` |
| Slides | `check-in-2/slides.html` |
| Who did what | `history.md` |
