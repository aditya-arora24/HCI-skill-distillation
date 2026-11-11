# Project and first task (planning document, 9 November 2026)

Historical planning document written at the start of the pilot. Its starter evidence record uses ACM page numbers and is superseded by `evidence/schemmer2023_checked.docx`. Where this file conflicts with the current repository, the repository wins.

---


Remote research internship with Gaole He (NUS) and Nilay Aishwarya (Deeploy)
Prepared 9 November 2026, based on the 2 November slides, `instruction_Nov2.md` and `dissertation.bib`

---

# Part A: The Project

## 1. Setup

| Item | Detail |
| --- | --- |
| Project title | Skill Distillation for Setting up Empirical User Studies (Agentic Research Assistant) |
| Supervisors | Gaole He (main contact, Research Fellow at NUS), Nilay Aishwarya (AI/ML engineer, Deeploy) |
| Introduced by | Prof. Ujwal Gadiraju, TU Delft |
| Mode | Remote |
| Starting domain | AI-assisted decision making (explanations, confidence, appropriate reliance on AI advice) |

## 2. What the project is trying to do

Designing a user study well is hard. A researcher has to make many connected decisions:

- the hypothesis
- the task scenario
- the participants
- the experimental conditions
- what to measure
- how to collect the data
- how to analyse it

Experienced HCI researchers know how to make these decisions. Newcomers often don't.

The team wants to build an AI agent that helps a researcher turn a research question and a rough idea into a feasible, rigorous study design. The researcher stays in control: they review the agent's suggestions and steer it.

To do this, the agent needs methodological know-how. The plan is to extract that know-how from published HCI papers and package it as **skills** the agent can consult when designing a new study.

## 3. Key terms

| Term | Meaning |
| --- | --- |
| Skill | A folder containing a `SKILL.md` instruction file, plus optional reference files or scripts. The agent loads it only when the task matches the skill's description. |
| Skill distillation | Turning evidence from a source (here, a published paper) into a reusable skill: when it applies, what inputs it needs, what steps to follow, and what to check. |
| Evidence record | A structured summary of what a paper actually did, with a page or section locator for every claim. Each claim is marked as reported, inferred or not reported. |
| Provenance | Being able to trace every piece of guidance in a skill back to its source: the paper, an existing skill, or your own addition. |
| Appropriate reliance | Following AI advice when it is right and rejecting it when it is wrong. This is the topic of the first paper. |

## 4. The overall workflow (from the slides)

1. **Extract study evidence.** Identify the research question, conditions, tasks, materials, measures and stated rationale. Keep links to the supporting passages.
2. **Structure candidate skills.** Describe when a methodological choice applies, what inputs it needs, how to carry it out, and what needs checking.
3. **Consolidate and review.** Combine related evidence across papers, keep contextual differences, and flag missing or inferred guidance.

## 5. Candidate skill families (later work)

| Design decision | Possible skill output |
| --- | --- |
| Refining an RQ or hypothesis | A clear construct, scope, measurable prediction, and unresolved assumptions |
| Designing task scenarios | A task description, material-selection criteria and applicability constraints |
| Specifying experimental conditions | A condition table separating manipulations, baselines, controlled factors and covariates |
| Planning measurement and collection | Metric definitions, a trial protocol and required data fields |
| Planning analysis | Intended comparisons, unit of analysis, dependence, assumptions and checks |

The first task covers one part of the "planning measurement and collection" family.

## 6. Scope of the pilot

In scope:

- one paper, one candidate skill, one test on a new study brief
- inspecting and trying existing skill repositories
- a short note on which tools are worth pursuing

Out of scope for now:

- model training
- recruiting participants
- building a complete study-design application
- processing the whole bibliography

The slides mention collecting three papers. The instruction file is more recent and more specific: start with one, then expand after review. Follow the instruction file, and mention this in your first update.

## 7. Later papers (after the first example is reviewed)

| ID | Paper | BibTeX key | Candidate skill |
| --- | --- | --- | --- |
| P2 | Zhang, Liao, Bellamy (FAT* 2020), confidence and explanation | `Zhang-FAT-2020` | Specifying comparisons for confidence and explanation displays |
| P3 | Buçinca, Malaya, Gajos (CSCW 2021), cognitive forcing functions | `buccinca2021trust` | Designing an advice-interaction procedure and measuring its costs |
| P4 | Bansal et al. (CHI 2021), complementary team performance | `bansal2021does` | Selecting baselines for complementary human–AI performance |
| P5 | Vasconcelos et al. (CSCW 2023), explanations reduce overreliance | `vasconcelos2023explanations` | Operationalising verification effort and task difficulty |
| P6 | Zhang, Buchner, Liu, Butz (MuC 2024), verify when you know | `zhang2024you` | Selecting task instances, difficulty as a boundary condition |
| P7 | He, Kuiper, Gadiraju (CHI 2023), Knowing About Knowing | `he2023knowing` | Measuring competence self-assessment |
| P8 | Ma et al. (CHI 2025), human–AI deliberation | `ma2024towards` | Evaluating conversational assistance and deliberation |
| B1 | Lai et al. (FAccT 2023), design space survey | `lai2021towards` | Background on tasks, assistance and evaluation choices |
| B2 | Vereschak, Bailly, Caramiaux (CSCW 2021), evaluating trust | `vereschak2021evaluate` | Background on trust vs reliance vs performance |

Note that P7 is Gaole's own paper.

## 8. Working rules that apply throughout

- Every substantive claim in an evidence record gets a locator (page, section, table, figure or equation) and a status: **reported**, **inferred** or **not reported**.
- Keep guidance from the paper separate from general advice borrowed from an existing skill, and from your own proposals.
- A method used in one paper is evidence of that one implementation. It is not proof that it suits a new setting.
- If the paper doesn't give a reason for a design choice, record the gap. Don't invent a reason.
- For every agent run, record: date, model, settings, skill version, how the skill was loaded (natively or pasted in manually), prompt and raw output.
- Keep "I read the documentation" separate from "I ran it successfully".
- Keep the original generated drafts next to your corrected versions.
- An incomplete example with a clearly described obstacle is useful feedback. Bring unclear choices to Gaole and Nilay early.

---

# Part B: The First Task in Detail

## 1. Goal

Distil one reusable skill, **appropriate-reliance-protocol**, from one paper. Test it on a new study brief, and report what helped and what didn't.

## 2. What you hand in

1. **Paper and evidence record**: citation, version, source URL, and the checked study information with locators.
2. **One candidate skill**: `SKILL.md`, `references/evidence.md`, the original generated draft, and your corrections.
3. **A worked application**: the new brief, prompt, model, output, and your review. Include the run without the skill if you did one.
4. **A short exploration note**: which repos you inspected or ran, their inputs and outputs, setup issues, and what you recommend next.

## 3. The paper

Schemmer, M., Kühl, N., Benz, C., Bartos, A., Satzger, G. (2023). *Appropriate Reliance on AI Advice: Conceptualization and the Effect of Explanations.* Proceedings of IUI 2023, pp. 410–422.

- DOI: https://doi.org/10.1145/3581641.3584066
- arXiv: https://arxiv.org/abs/2302.02187 (latest version v3, revised 13 April 2023)
- BibTeX key: `schemmer2023appropriate`
- The ACM version carries the note "Corrected Version of Record V.1.1, published April 16, 2023".

Pick one version (ACM v1.1 or arXiv v3), record which, and use its page numbers throughout. The locators in this document use the ACM page numbers (410–422).

### 3.1 What the paper does, in brief

The paper makes three contributions:

1. **A definition and a measurement.** It defines "appropriate reliance" and proposes a measure called Appropriateness of Reliance (AoR), which has two dimensions (Section 3).
2. **A research model.** It sets out hypotheses about how explanations affect AoR, with trust and change in self-confidence as mediators (Section 4).
3. **One experiment.** 200 Prolific participants (199 after exclusion) classify hotel reviews as genuine or deceptive. They are randomly assigned to one of two conditions: AI advice alone, or AI advice with LIME feature-importance highlighting (Sections 5–6).

This is a single study, so you only need one study record.

### 3.2 The core idea the skill is built on

Each trial is sequential:

1. The person makes an initial decision on their own.
2. They see the AI's advice.
3. They make a final decision.

Every trial is then compared with the ground truth.

Trials where the initial human decision and the AI advice agree are **confirmation cases**. They are excluded from the reliance measure, because you can't tell whose judgment the person relied on (Section 3.2, p. 413).

That leaves two kinds of disagreement trial:

| Case | Initial human | AI advice | Good outcome | Bad outcome |
| --- | --- | --- | --- | --- |
| CA (correct advice) | wrong | right | switch to AI: correct AI reliance (CAIR) | stay: under-reliance |
| IA (incorrect advice) | right | wrong | stay: correct self-reliance (CSR) | switch: over-reliance |

The two measures:

- **RAIR (relative AI reliance)** = number of CAIR trials ÷ number of CA trials (Eq. 1, p. 413)
- **RSR (relative self-reliance)** = number of CSR trials ÷ number of IA trials (Eq. 2, p. 414)
- **AoR** = the pair (RSR; RAIR), each between 0 and 1. The ideal is (1; 1) (Eq. 3, p. 414)

The paper defines **appropriate reliance (AR)** as a binary state. AR is achieved when the human-with-AI performance is higher than both the human alone and the AI alone, which is complementary team performance (Eq. 4, p. 414).

What this means for the skill: to compute these measures, every trial must record four things: the initial human decision, the AI advice, the final decision, and the ground truth. A study that shows the AI advice before the person answers cannot produce RAIR or RSR.

## 4. Step-by-step plan

### Step 0. Set up your workspace and run log (do this first)

Suggested folder structure:

```text
skill-distillation-pilot/
    README.md                     what this is, current status
    paper/
        schemmer2023.pdf
        source.md                 URL, version, date downloaded
    runs/
        2026-11-10_01_critical-thinking/
            prompt.md
            output.md             raw, unedited
            notes.md              corrections, observations
    evidence/
        schemmer2023_draft.md     LLM-generated
        schemmer2023_checked.md   after your checking
    skills/
        drafts/                   original generated SKILL.md versions
        appropriate-reliance-protocol/
            SKILL.md
            references/
                evidence.md
    tests/
        brief.md
        with-skill/
        without-skill/
        review.md
    notes/
        exploration-note.md
        questions-for-gaole-nilay.md
```

Run log template (one `notes.md` per run):

```text
Date:
Purpose:
Model and version:
Interface (claude.ai / Claude Code / API / other):
Settings (temperature, extended thinking, etc.):
Skill(s) used and version or commit:
Skill loading: native / pasted manually / none
Files supplied:
Prompt: see prompt.md
Output: see output.md
What was right:
What was wrong (with locator):
Time taken:
```

Done when: the folder exists and you have pushed it to a private GitHub repo.

### Step 1. Get the paper

1. Download the PDF from arXiv (v3) or the ACM Digital Library.
2. In `paper/source.md`, record the URL, version, date downloaded, and the page numbering you will use.
3. Check whether any supplementary material exists (for example on the ACM page). Record "none found" if so.
4. Read Sections 3, 5 and 6, and the Limitations paragraph in Section 7. Skim the rest.

Done when: you have the PDF and `source.md`, and have read the methods and measurement sections yourself.

### Step 2. Inspect Scientific Agent Skills and try one skill

Repository: https://github.com/K-Dense-AI/scientific-agent-skills

1. Clone the repo and record the commit hash (`git rev-parse HEAD`).
2. Read `skills/scientific-critical-thinking/SKILL.md` closely. Skim `statistical-analysis` and `hypothesis-generation`. Also read `CONTRIBUTING.md`.
3. For each skill, note:
   - how the `description` field says when to use it
   - how the workflow is ordered
   - what checks it includes
   - what sits in `SKILL.md` and what sits in supporting files
4. Run `scientific-critical-thinking` on the paper. There are two ways:
   - **Native:** in Claude Code, put the skill folder where Claude Code discovers skills, then ask it explicitly to use the skill.
   - **Manual:** in a fresh chat, paste the SKILL.md and attach the PDF.
   Record which one you used.
5. Example prompt:

```text
Use the scientific-critical-thinking skill. Read the attached paper
(Schemmer et al., IUI 2023). Identify the study's research question or
hypotheses, design, measurements and methodological uncertainties.
Give a page or section locator for each point. Distinguish what the
paper reports from what you infer.
```

6. Check the output against the PDF. In `notes.md`, write down every error, missed point and unsupported claim, each with a locator.

Skip `autoskill`. Its input is Screenpipe workflow history, not PDFs.

Done when: you have one run folder with the prompt, raw output and corrections, plus notes on which parts of the skill structure you would reuse.

### Step 3. Build the evidence record

1. Have an agent draft the record using the extraction prompt in Section 4A of `instruction_Nov2.md`. Save it as `evidence/schemmer2023_draft.md`, and log it as a run.
2. Check every row against the PDF yourself. Correct it, and save the result as `schemmer2023_checked.md`.
3. Use the starter record in Section 5 below as a comparison. It is also an LLM draft and must be checked the same way.
4. Pay special attention to the items in Section 6 below. They are places where the paper is unclear or inconsistent.

Fields to cover (from the instructions):

| Field | What to record |
| --- | --- |
| Question and construct | RQ, hypotheses or objective; what the paper means by reliance, appropriateness and performance |
| Task, materials, participants | Scenario, task instances, reference answers, participants, selection criteria |
| Conditions | Manipulated factors, comparison condition, assignment, controlled variables; covariates listed separately |
| Procedure | Training, trial sequence, when AI advice appears, participant responses, feedback |
| Measurement and data | Metric definitions, eligible cases, denominators, observations needed to compute them |
| Analysis and boundaries | Comparisons, unit of analysis, exclusions, assumptions, rationale, limitations relevant to reuse |

Done when: every substantive row has a locator and a status, and you have personally checked the formulas and denominators against the PDF.

### Step 4. Draft the skill

1. Using the checked record, ask an agent to draft the skill. Use the distillation prompt in Section 4B of the instructions, and supply `scientific-critical-thinking` as a structural example.
2. Save the raw draft in `skills/drafts/`.
3. Edit it into `skills/appropriate-reliance-protocol/SKILL.md`, and copy the checked record into `references/evidence.md`.
4. Optionally, check the format against the Agent Skills specification: https://github.com/agentskills/agentskills

Skeleton:

```markdown
---
name: appropriate-reliance-protocol
description: Helps plan a protocol and data record for measuring appropriate
  reliance on AI advice in tasks with reference answers and an independent
  initial judgment. Use when those conditions fit the proposed study.
metadata:
  version: "0.1"
  status: draft
---

# Appropriate-Reliance Measurement Protocol

## When to use and when to reconsider
## Inputs and questions for the researcher
## Procedure
## Expected outputs
## Checks and unresolved issues
## Sources and evidence status
```

What the skill should contain at minimum:

- **Required conditions.** The task has ground-truth reference answers. A per-trial initial judgment can be collected before the advice is shown. The task is classification (the paper notes that the regression extension is future work).
- **Questions for the researcher:**
  - What is the task, and how many classes does it have?
  - Where do the reference answers come from?
  - How accurate is the AI, and how are trial instances selected?
  - How many trials will each participant do?
  - Is a sequential (initial, then final) procedure acceptable for this research question?
- **Required data fields per trial:** participant ID, condition, trial ID, instance ID, ground truth, initial decision, AI advice, final decision, AI correctness, and timestamps. Add initial and final confidence if confidence change is measured.
- **Derived fields:** confirmation case (yes/no), CA (yes/no), IA (yes/no), CAIR (yes/no), CSR (yes/no).
- **Denominator checks.** The instance mix must give each participant enough CA and IA trials, and you need a plan for participants where a denominator is zero.
- **Known trade-offs.** The sequential setup changes the task. It may cause anchoring and reduce overreliance (Section 7, p. 420).
- **A clear label on every piece of guidance:** from the paper, borrowed from an existing skill, or proposed by you.
- **No automatic reuse** of the paper's sample size (200), trial count (16), or statistical tests (t-tests, SEM).

Done when: the folder exists, every guidance item is labelled with its source, and the original draft is kept alongside.

### Step 5. Test on a new study brief

1. Open a fresh session. Supply the skill, natively or by pasting, and confirm the agent actually received it.
2. Use this brief:

```text
I want to investigate whether AI explanations help non-expert adults use AI
advice appropriately when checking factual claims. I have claims with
reference verdicts and AI predictions, and I plan to recruit participants
online. Help me plan the measurement protocol and data collection. Identify
what you need to know before making recommendations.
```

3. Save the brief, the skill version, the prompt, the model, the settings and the output.
4. Run the same brief in another fresh session with the same model and settings, but without the skill.
5. Review both against these questions:
   - Did it ask for missing information that matters to the protocol?
   - Are the planned observations enough to compute RAIR and RSR, including eligible cases and denominators?
   - Did it keep the applicability limits, and avoid copying incidental details such as hotel reviews, 16 trials or 200 participants?
   - Did it separate supported guidance from assumptions?
   - What would still need an HCI researcher's judgment?

Things a good answer for this brief should notice:

- **Number of verdict classes.** Fact-checking often has more than two (true, false, unverifiable). With more than two classes, the final decision can differ from both the initial decision and the AI advice. The paper excludes those cases (p. 413), and the brief must decide how to handle them.
- **Reference verdicts.** Where they come from and how reliable they are.
- **Instance selection.** Without deliberate sampling, a high-accuracy AI gives very few IA trials, so RSR rests on tiny denominators. The paper sampled evenly from the confusion matrix, which put the AI's in-study accuracy at 50% even though its overall accuracy was 86% (pp. 416, 418).
- **Participant knowledge.** Whether non-experts can verify claims at all affects how RAIR and RSR can be interpreted.

Done when: both runs are saved and `tests/review.md` lists concrete differences, including any places where the skill added nothing or made things worse.

### Step 6. Write the exploration note

For each repo you seriously looked at, write one short entry with these fields: component used, input, output, setup effort, observed benefit, follow further (yes/no and why), and whether you read the docs only or actually ran it.

| Repo | Suggested minimum |
| --- | --- |
| Scientific Agent Skills | Ran one skill (required) |
| Agent Skills spec | Checked your SKILL.md format against it |
| SkillFoundry, Resource2Skill, Paper2Agent | Read the docs. Optionally run one on the same paper and skill target, so the comparison is fair |
| Docling / GROBID / MinerU | Only if your PDF reading loses formulas or tables. Start with Docling |
| Autoresearch, AI Scientist | Background only. Don't run them |

Done when: the note fits on about one page and ends with a recommendation for what to try next.

## 5. Starter evidence record (LLM draft, to be checked)

Generated by Claude Opus 5.5 on claude.ai on 9 November 2026, from a copy of the ACM Corrected Version of Record V.1.1. Page numbers are ACM pages. Every row must be checked against your own copy before use.

### Question and construct

| Item | Content | Locator | Status |
| --- | --- | --- | --- |
| Aim | Define AR, propose a measurement concept (AoR), and analyse how explanations affect AoR. No numbered RQ; the aim is expressed as contributions plus hypotheses | §1, pp. 410–411 | reported |
| Reliance | A behaviour (observable action), not an attitude. Distinct from trust | §3.1, p. 412 | reported |
| Appropriateness focus | Focus is the setting where many instances have systematic (detectable) AI errors. With only random errors, the human should simply always or never follow the AI | §3.1, p. 412 | reported |
| AoR | Two-dimensional (RSR; RAIR), each 0–1, ideal (1; 1) | §3.2, Eq. 3, p. 414 | reported |
| AR | Binary: 1 if human+AI performance > max(human, AI) performance (CTP), else 0 | §3.3, Eq. 4, p. 414 | reported |
| Hypotheses | H1a: explanations affect RSR (undirected). H1b: explanations increase RAIR. H2: explanations increase change in self-confidence. H3a/b: change in self-confidence increases RSR/RAIR. H4: explanations increase trust. H5a: trust decreases RSR. H5b: trust increases RAIR | §4, pp. 415–416, Fig. 4 | reported |

### Task, materials, participants

| Item | Content | Locator | Status |
| --- | --- | --- | --- |
| Task | Binary classification of hotel reviews as deceptive or genuine | §5.1, p. 416 | reported |
| Dataset and ground truth | Ott et al.: 400 deceptive and 400 genuine reviews. Deceptive ones written by crowd workers, which gives the labels | §5.1, p. 416 | reported |
| AI | Support Vector Machine, 86% accuracy | §5.1, p. 416 | reported |
| Instance selection | From a 32-review test set, stratified sampling of 4 reviews per confusion-matrix cell (TP, FP, TN, FN), 2 positive and 2 negative sentiment, giving 16 | §5.2, p. 416 | reported |
| In-study AI accuracy | 50% (8 correct, 8 incorrect pieces of advice) | §6.2, p. 418 | reported |
| Same 16 for every participant? | Likely, but not stated explicitly | §5.2, p. 416 | inferred |
| Trial order | Not reported whether order was randomised | — | not reported |
| Participants | Prolific; 200 recruited, 1 excluded, so control 100 and feature-importance 99. Age mean 27.5 (SD 8.5); 46% male, 54% female | §5.2, Table 2, p. 417 | reported |
| Eligibility criteria | Not reported (no country, language or approval-rate filters stated) | — | not reported |
| Payment | Base €5.83 plus €0.12 per correct decision; training trials don't count | §5.2, p. 416 | reported |

### Conditions

| Item | Content | Locator | Status |
| --- | --- | --- | --- |
| Design | Between-subjects, two conditions, random assignment | §5.2, p. 416 | reported |
| Control | AI advice statement only (e.g. "the AI predicts that the review is fake") | §5.2, p. 416 | reported |
| Treatment | AI advice plus LIME feature-importance highlighting with direction and three effect-size levels, following Lai et al. | §5.1, p. 416; Fig. 5, p. 417 | reported |
| AI performance info | Participants given a general intuition of the AI, but no specific performance figures | §5.2, p. 416 | reported |
| Covariates | Demographics collected (age, gender, education); not used as covariates in the reported analyses | Table 2, p. 417 | reported / inferred |

### Procedure

| Item | Content | Locator | Status |
| --- | --- | --- | --- |
| Order | Attention check ("colour of grass"), random assignment, intro to task and AI, 2 training tasks with feedback, 16 main tasks without feedback, then trust and demographics questionnaire | §5.2, p. 416 | reported |
| Trial sequence | Review shown alone; initial classification and confidence (7-point); AI advice shown, with or without explanation; final classification and confidence | §5.2, p. 416 | reported |
| Timing data | Not reported whether response times were recorded | — | not reported |

### Measurement and data

| Item | Content | Locator | Status |
| --- | --- | --- | --- |
| Required observations per trial | Ground truth, initial decision, AI advice, final decision | §3.2, pp. 413–414 | reported |
| Excluded cases | Confirmation cases (initial = AI advice). Also cases where the final decision differs from both initial and advice (only possible with more than 2 classes) | §3.2, p. 413 | reported |
| RAIR | ΣCAIR / ΣCA. CA = initially wrong and AI correct; CAIR = CA and final correct | Eq. 1, p. 413 | reported |
| RSR | ΣCSR / ΣIA. IA = initially correct and AI wrong; CSR = IA and final correct | Eq. 2, p. 414 | reported |
| Level of computation | Probably per participant (needed for the t-tests and SEM), but not stated for RAIR/RSR | §6, pp. 417–418 | inferred |
| Zero denominators | How a participant with 0 CA or 0 IA trials was handled is not reported | — | not reported |
| Change in self-confidence | Σ over 16 trials of (confidence after advice − confidence before) | Eq. 5, p. 417 | reported |
| Trust | 4 items, 7-point Likert, Cronbach's α = 0.89 | §5.3, p. 417 | reported |
| Accuracy | Human accuracy from initial decisions; AI-assisted accuracy from final decisions, over 16 trials | §5.3, p. 417 | reported |

### Analysis and boundaries

| Item | Content | Locator | Status |
| --- | --- | --- | --- |
| Condition comparisons | t-tests "after controlling for normality" | §6.1, p. 417 | reported |
| Model | SEM in lavaan 0.6-9 (R), MLR estimator because of non-normality, "logistic model" for RAIR/RSR | §6.3, p. 418 | reported |
| Significance threshold | Hypotheses marked "supported" at p < 0.1 | Table 5, p. 419 | reported |
| Key results | RAIR higher with explanations (29.59% vs 38.87%, t = −1.95, p = 0.05). RSR not different (71.87% vs 69.45%). No CTP reached, so AR not displayed | §6.1–6.2, pp. 417–418, Table 3 | reported |
| CTP condition | CTP if RSR × IA > (1 − RAIR) × CA, assuming nothing changes in confirmation cases | Eq. 6, p. 420 | reported |
| Limitations | Deception detection is hard for humans (near chance). Only one explanation type. Classification only. Sequential setup changes the task, may anchor, may reduce overreliance, and may explain the low RAIR. Not always feasible in real settings | §7, p. 420 | reported |
| Alternatives to sequential setup | Simulate the initial decision from a model trained on unaided human data, or use a latent reliance construct | §7, p. 420 | reported |
| Rationale for 16 trials and 200 participants | Not given (no power analysis reported) | — | not reported |

## 6. Issues already spotted that need human checking

These are places where the copy used for the starter record looks unclear or inconsistent. Check each one in your own version, record what you find, and raise anything unresolved with Gaole and Nilay.

1. **Exclusion reason differs.** Section 5.2 (p. 417) says one participant was excluded for a failed manipulation check. Section 6.3 (p. 418) says it was a failed attention check.
2. **Change in self-confidence: direction.** The text in Section 6.1 says people felt more confident after AI advice with explanations. But Table 3 shows a higher value for control (0.19) than for feature importance (0.06). Also, Eq. 5 is a sum over 16 trials, while the Table 3 values look like per-trial means.
3. **Wording slip.** Section 5.3 says accuracy is the percentage of correctly classified "images", but the task uses reviews.
4. **Zero denominators.** With 8 correct-advice trials, a participant who got all 8 right initially has CA = 0, so RAIR is undefined. The paper doesn't say how this was handled. This matters directly for the skill.
5. **Per-participant vs pooled.** It isn't stated explicitly whether RAIR and RSR were computed per participant and then averaged, or pooled across trials.
6. **Significance at p < 0.1.** Most "supported" hypotheses in Table 5 rely on the p < 0.1 threshold. Note this, but don't carry it into the skill as a recommendation.
7. **AI accuracy.** 86% overall, but 50% in the study because of the sampling. Any reuse needs to say which figure participants effectively experienced.

## 7. Questions to bring to Gaole and Nilay

1. Which agent environment do you prefer for runs: Claude Code with native skills, or anything I have access to?
2. Should the skill cover only the measurement protocol, or also the instance-selection strategy that makes the denominators workable?
3. For multi-class tasks, should the skill propose a way to handle cases where the final decision differs from both the initial decision and the advice, or flag it as needing researcher judgment?
4. How should guidance be labelled when it comes from a later paper that critiques or extends Schemmer et al.?
5. Where should I share work: a GitHub repo, a shared drive, or a document?
6. How often should we check in, and what would you like to see first?

## 8. Checklist

- [ ] Workspace and run log set up, private repo created
- [ ] Paper downloaded; version, URL and page numbering recorded
- [ ] Sections 3, 5, 6 and the Limitations read personally
- [ ] Scientific Agent Skills cloned; commit hash recorded
- [ ] `scientific-critical-thinking` run on the paper; output checked and corrected
- [ ] Evidence record drafted by an agent and saved raw
- [ ] Evidence record checked against the PDF; issues in Section 6 resolved or recorded
- [ ] Skill drafted by an agent and saved raw
- [ ] Skill corrected; every guidance item labelled by source
- [ ] Brief tested with the skill
- [ ] Brief tested without the skill
- [ ] Review of differences written
- [ ] Exploration note written
- [ ] Update sent to Gaole and Nilay with the four deliverables and open questions
