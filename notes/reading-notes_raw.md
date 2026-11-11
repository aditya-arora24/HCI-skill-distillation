# Reading notes: raw (do not edit)

Aditya's voice-transcribed notes on Schemmer et al. (2023), saved exactly as written on 11 November 2026. A cleaned version is in `reading-notes.md`.

---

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
