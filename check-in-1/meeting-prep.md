# Meeting prep: check-in 1

Meeting: Thursday 12 November 2026, 3:30 pm IST, with Gaole He and Nilay Aishwarya.

## 60-second update (say it in your own words)

"I took Schemmer et al. as the first paper. I read it, made my own evidence record with page locators and reported / inferred / not reported labels, and checked it against the PDF. Then I inspected Scientific Agent Skills and four other repos. I ran format validation, but I haven't run the pipelines; the exploration note says which is which. From the record I drafted one skill, appropriate-reliance-protocol, where every instruction is labelled as from the paper, inferred, general, or my own proposal. [Then either:] I've run the fact-checking brief with and without the skill, and here is what changed. [Or:] The baseline run is done; the with-skill run is next."

## What is done and what isn't

Fill in the last column on the morning of the meeting.

| Item | Status |
| --- | --- |
| Repository | https://github.com/aditya-arora24/HCI-skill-distillation |
| Paper chosen and version fixed (arXiv v3) | Done |
| Evidence record, checked against the PDF | Done (v3) |
| Exploration note on 5 repos | Done (read docs vs ran recorded) |
| Skill draft v0.3 | Done |
| Baseline run (no skill) | Done |
| With-skill run | Done (skill v0.3) |
| Review of the two runs | Drafted; checked by me: yes / no |
| scientific-critical-thinking run on the paper | Done; first-pass check by Claude, confirmed by me: yes / no |

## Three things to explain without notes

1. **RAIR vs RSR.** RAIR: of the trials where I was wrong and the AI was right, how often I switched to the AI. RSR: of the trials where I was right and the AI was wrong, how often I kept my answer. Each has its own denominator.
2. **Why confirmation cases are dropped.** If my first answer already matched the advice, you can't tell whether I relied on the AI or on myself.
3. **Why 86% became 50%.** They picked 4 items from each of TP, FP, TN and FN, so half the advice was wrong by design. That's what gives them enough wrong-advice trials to compute RSR.

## Test result in one breath

With the skill, the agent covered the measurement mechanics the baseline missed entirely: eligible cases, RAIR/RSR, verdict classes, AI accuracy on the chosen items, the anchoring cost. Without it, the agent gave good general design advice but none of that. Caveats: one run each on ChatGPT GPT-5 in Auto mode (so the underlying model may have differed between runs), a checklist that favours the skill, and a much longer prompt. The skill also introduced an unlabelled extension (selecting items by expected human correctness) and narrowed the design compared with the baseline.

## Findings worth raising

- **Small denominators.** With 16 trials, 8 wrong pieces of advice and initial accuracy around 55%, each participant has only about 4 CA and 4 IA trials. Their RAIR and RSR jump in steps of about 0.25. The paper doesn't say how zero denominators were handled. That's why the skill includes an expected-count check.
- **Confidence result contradicts itself.** The text (p. 13) says explanations increased confidence change; Table 3 (p. 14) shows the opposite ordering.
- **Weak significance.** RAIR is p = 0.05 in the t-test, and H1b, H2 and H3b are supported only at p < .1 in the SEM.
- **Not reported:** trial order, eligibility filters, whether the bonus counted initial or final decisions, the zero-denominator rule, and the rationale for 16 trials and 200 participants.

## Skill design choices to get feedback on

- The source labels ([paper p. N], [paper-inferred], [general], [proposed]). Is this the provenance level they want?
- The scope: measurement protocol only; sample size and analysis left out on purpose.
- The [proposed] additions: the expected-count check, the zero-denominator rule, and the multi-option rule.

## Questions to ask (pick 3–4)

1. Is the skill's scope right, or should it also cover item selection more fully?
2. For tasks with more than two answers, should the skill propose a rule or always hand it to the researcher?
3. How should we judge whether the skill helped: my checklist, expert ratings, or several briefs?
4. Which agent environment should runs use (Claude Code native skills vs pasted)?
5. Next paper: stay on reliance (Buçinca et al., Vasconcelos et al.) or move to another design decision?

## Questions they may ask you

- *Why is X labelled [proposed]?* Because the paper didn't do or say it; it's my adaptation, and I want it reviewed rather than presented as evidence.
- *How do you know the skill isn't just copying the paper?* The "Do not" section bans reusing 200 / 16 / t-tests / SEM, and the review checklist tests for copied details.
- *Which tool would you follow up?* Paper2Skill, once, for a page-faithful text of the paper; Scientific Agent Skills stays the structural template.
