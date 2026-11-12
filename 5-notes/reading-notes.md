# Reading notes: cleaned

Aditya's notes on Schemmer et al. (2023, arXiv v3). Spelling and transcription errors fixed by Claude Opus 5.5 on 11 November 2026; the meaning is kept as Aditya wrote it, including mistakes. Corrections from checking the paper are in the last section, not in the notes themselves. The original is in the appendix at the end of this file.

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

---

## Appendix: the original notes, exactly as transcribed


researchers main problem is that they are tryign to figure out how to approprietly rely and trust ai and help measure something called approprietness of reliance aor which helps judge the human ai interaction and this experiment is done w 200 partcicpants so basically trying to figure out how much ai to use and how muhc ai to trust and when nd where to trsut and not trust 

mazimizing ai relaince isnt enough cuz ai advisors are not perfect there are a lot of nuances that only trained skilled people with full context understas
2nd point ai advisor and ddecision maker doesnt always have their goals aligned 
3rd poitn just maximising relaiance is not enoguh when there is space and potential for ai to become highly complementaro to the performace of the whole team which exceed both simply using ai and simply doing idividually 

DIFF BW AR AND AOR
AR is when to rely on ai when to not and aor is a 2d term and considers correctly using ais right decisions and correctly not using the wrong decisions

Judge advisor system is basically when there is a decision maker and there is an advisor who advises the decision maker. So the judge is a decision maker and advisor is the source of the advice.Recent studies has been such as Chandrasekharan et al., where humans can learn to predict AI's behavior. Similarly, Porzubzi, Sange, said that idea of AI in the form of making people more closely follow the model's predictions. And yeah.

Global explanations of AI basically means that it explained the model as a whole, and local explanation means it explained the prediction that it is doing right now, or a specific instance that it explains. So either you get the logic behind the whole model, or you get the logic behind the prediction that you made right now.The previous research findings said that the AR metric, effect of explainable AI on AR, is not always positive. Sometimes it's positive, sometimes it's negative, sometimes it has no effect. So you can't always say that it will always be positive.

Authors need to, like, recall the initial human decision because the initial decision already could be the correct one, and AI's decision really did not impact it. So it was not reliance on AI; it was just human-AI relation. And what's the difference between over-reliance and under-reliance? Over-reliance is when even though your decision was correct, you chose the AI's decision. So you over-relied on the AI. And under-reliance is when the AI's decision was correct, you didn't rely on it enough and you chose your own wrong decision.

RAIR means relative AI reliance, which means the ability to follow, like comparing that you followed the correct AI advice when the initial decision was wrong, compared to when the initial decision was correct. And relative self-reliance is when your initial decision was correct, and how often do you follow the AI's incorrect advice?

To answer the 3.3 question, what condition must satisfy human-AI decision making is that after using AI, the complementary team performance, CTP, of using human and AI together should be higher than either using just AI or either having just individual. So this has to be satisfied for the human-AI decision to count as appropriate reliance.

The authors don't specify a positive and negative explanation for effect for the hypothesis 1, which is providing explanations, having an effect on relative self-reliance. That's because either the explanation could go either ways. Either it could make the AI seem more trusty and make it seem more competent and reliable and cause the RSR to decrease, or it could make it seem incompetent and stupid and violate basic rules and make it seem stupid and increase the RSR. In the small dog example, explanation helps increase the RAIR because the AI was explaining the correct thing and the correct answer. So its correct explanation helped the trust to increase and increase the RAIR.

Change in, Authors believe that change in self-confidence matters more than initial confidence because that tells you how much of a reliance you have on the AI's answer. For example, if you believe something and because of the explanation of the AI, your self-confidence either decreases by a lot or increases by a lot. That's why that reliance matters a lot. The second question: Trust have an opposite effect on RSR and RIR. Trust is something that you are— it's what you are feeling for the AI's answer. So it will have a negative effect on RSR, which means if you trust the AI more, you will have less self-reliance, and if you trust the AI more, you'll have more AI reliance.

The main difference between control and feature importance conditions was one just had the AI predictions, and the other had the AI predictions along with the explanation that the AI gave. Why did researchers deliberately select reviews representing TP, FP, TN, and FN to give it an even spread and to make sure they don't get all the predictions in which the AI is too correct or AI is too trustworthy, to make basically variety and make it equal? Why did they collect both initial and revised human decisions along with confidence ratings? To help them figure out how much change in self-confidence was actually there, because if self-confidence was really high, then maybe the AI advisor actually do much, didn't actually change anything.

REIR showed a clear improvement in this test. That's because explanations by explanations of the AI for the correct answer made them rely on the AI more and change and, yeah, rely on the AI more. Why shouldn't we conclude that explanations reduce SSR just because numerical value went? Because we need to do the hypothesis testing and figure out whether this result is statistically significant or not.

Author concluded CTP was not achieved because CTP means that the human-AI, both working of human-AI accuracy was higher than just human or just AI, which was not true. It was not statistically significant. That's why CTP was not achieved, and CTP was not achieved; that means AR was not achieved. And even though REIR improved, the overall improvement, the accuracy was not significant enough to say that CTP was achieved. Difference between effects of trust and confidence on RSR: change in confidence had a positive effect on REIR, no change as such according to the hypothesis in RSR. Trust had negative on RSR and positive on REIR.

The paper contributes a two-dimensional measurement of reliance (RAIR and RSR) and a performance-based definition of Appropriate Reliance through CTP. Recording initial human decisions helps distinguish AI reliance from self-reliance.

\Okay. CTP equation is RSR into IA, which basically means how much self-reliance you have compared to the total number of tasks where human is initially correct, which means that humans correctly rejected the bad advice. Right side is 1 minus RAR into CS, CS instances where the human was initially incorrect. So the left side is the benefit that you rejected the incorrect advice of AI and you stood your ground, and the right side is the loss that you lose, that you follow when humans fail to follow the advice, which was correct by the AI.

the goal is not maximum trust or maximum reliance on AI; it is appropriate reliance that enables better human–AI performance.
