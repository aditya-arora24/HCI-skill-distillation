# Reading notes: cleaned

Aditya's notes on Schemmer et al. (2023, arXiv v3). Spelling and transcription errors fixed by Claude Opus 5.5 on 11 November 2026; the meaning is kept as Aditya wrote it, including mistakes. Corrections from checking the paper are in the last section, not in the notes themselves. The original is in `reading-notes_raw.md`.

## The problem

The researchers want to work out how people can rely on and trust AI appropriately, and how to measure this with a concept called Appropriateness of Reliance (AoR), which judges the human–AI interaction. The experiment uses 200 participants. Put simply: how much to use AI, how much to trust it, and when to trust it and when not to.

Why maximising AI reliance isn't enough:
1. AI advisors aren't perfect. There are nuances that only skilled people with full context understand.
2. The AI advisor and the decision-maker don't always have aligned goals.
3. There is potential for the AI to be complementary, so that the whole team performs better than either the AI alone or the person alone. Just maximising reliance doesn't use that potential.

## AR vs AoR

AR is about when to rely on AI and when not to. AoR is a two-dimensional measure: correctly using the AI's right decisions, and correctly not using its wrong decisions.

## Related work

The judge–advisor system has a decision-maker (the judge) and an advisor, who is the source of the advice. Chandrasekaran et al. looked at whether humans can learn to predict the AI's behaviour. Poursabzi-Sangdeh et al. described the idea of making people follow the model's predictions more closely when it helps them.

Global explanations explain the model as a whole. Local explanations explain one specific prediction. Earlier findings on the effect of explainable AI on AR are mixed: sometimes positive, sometimes negative, sometimes no effect.

## Why the initial decision matters

The authors record the initial human decision because the person may already have been right, in which case the AI's advice didn't change anything. That isn't reliance on the AI.

Over-reliance: your decision was correct, but you switched to the AI's decision.
Under-reliance: the AI's decision was correct, but you didn't rely on it and kept your own wrong decision.

## RAIR and RSR

RAIR (relative AI reliance) compares how often you followed correct AI advice when your initial decision was wrong, against when your initial decision was correct.

RSR (relative self-reliance): when your initial decision was correct, how often you follow the AI's incorrect advice.

## Appropriate reliance (§3.3)

For human–AI decision-making to count as appropriate reliance, the complementary team performance (CTP) of human and AI together has to be higher than either the AI alone or the human alone.

## Hypotheses

H1a (explanations affect RSR) has no direction because explanations could go either way. They could make the AI seem more competent and reliable, so RSR decreases. Or they could make it look incompetent, breaking basic rules, so RSR increases.

In the small-dog example, the explanation increases RAIR because the AI explains the correct answer, which increases trust and so RAIR.

The authors think change in self-confidence matters more than initial confidence, because it shows how much you are relying on the AI's answer. If the AI's explanation makes your confidence drop or rise a lot, that tells you something about reliance.

Trust has opposite effects on RSR and RAIR. Trust is how you feel about the AI's answer. More trust means less self-reliance (lower RSR) and more AI reliance (higher RAIR).

## Study design

Control condition: AI prediction only. Feature-importance condition: AI prediction plus the AI's explanation.

They sampled reviews across TP, FP, TN and FN to get an even spread, so that participants didn't only see cases where the AI was correct and seemed trustworthy.

They collected initial and revised decisions, with confidence before and after, to see how much self-confidence actually changed. If confidence was already very high, the AI advice may not have changed anything.

## Results

RAIR showed a clear improvement, because explanations of the correct answer made people rely on the AI more.

We shouldn't conclude that explanations reduce RSR just because the number went down. We need a significance test, and it wasn't significant.

CTP wasn't achieved because human–AI accuracy wasn't higher than human-only or AI-only accuracy. The difference wasn't statistically significant, so AR wasn't achieved. Even though RAIR improved, the overall accuracy gain wasn't enough for CTP.

Trust vs confidence: change in confidence had a positive effect on RAIR and no effect on RSR. Trust had a negative effect on RSR and a positive effect on RAIR.

## Contribution

A two-dimensional measurement of reliance (RAIR and RSR), and a performance-based definition of appropriate reliance through CTP. Recording initial decisions separates AI reliance from self-reliance.

## The CTP equation

RSR × IA > (1 − RAIR) × CA.

Left side: how much self-reliance you show, compared to the total number of tasks where the human is initially correct. It's the benefit of rejecting the AI's incorrect advice and standing your ground. Right side: one minus RAIR, times CA, the instances where the human was initially incorrect. It's the loss when humans fail to follow the AI's correct advice.

## Main takeaway

The goal is not maximum trust or maximum reliance on AI. It is appropriate reliance that enables better human–AI performance.

---

## Corrections after checking the paper (arXiv v3)

1. RSR is the share of incorrect-advice cases in which you kept your own correct answer, not the share in which you followed the AI. RSR = CSR / IA (§3.2, Eq. 2, p. 7). Following the incorrect advice is over-reliance.
2. RAIR only counts cases where you were initially wrong and the AI was right. It is the share of those in which you switched to the AI. There is no comparison with cases where you were initially correct. RAIR = CAIR / CA (Eq. 1, p. 7).
3. In the CTP equation, IA is the number of instances where the human is initially correct and the AI advice is incorrect, not all tasks where the human is initially correct. CA is where the human is initially incorrect and the AI advice is correct (§7, p. 17). The equation also assumes nothing changes in confirmation cases (footnote 7, p. 17).
4. Over-reliance needs the AI to be wrong as well. If you were right and the AI was also right, it's a confirmation case and is excluded (§3.2, p. 6).
5. In the small-dog example, the paper explains the RAIR increase through knowledge: the explanation helps the person learn and check a new pattern (§4, p. 9). It doesn't say this works through trust. In the results, explanations did not increase trust (H4 not supported, p. 16).
6. Names: Chandrasekaran et al. [12] and Poursabzi-Sangdeh et al. [57] (§2, p. 3).
7. CTP: the paper compares human–AI performance with human accuracy and AI accuracy. In the study, AI accuracy was 50% because of the sampling, and human–AI performance was not significantly different from human accuracy (§6.2, p. 15).
