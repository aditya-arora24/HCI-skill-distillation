# Verification of P08

Reviewer: independent Claude helper. Date: 24 November 2026. Rows checked: 121.

| Verdict | Count |
| --- | --- |
| Correct | 115 |
| Minor | 4 |
| Wrong | 2 |
| Unverifiable | 0 |

## Problems

| Row | Verdict | What the extraction says | What the paper says (page) | Correction |
| --- | --- | --- | --- | --- |
| S2 / AI behaviour | Minor | "Preliminary Deliberative AI; LLM GPT-3.5" | Footnote 3 says GPT-3.5 was used "During our experiment (conducted in August 2023)"; the pilot is described only as using "a preliminary version Deliberative AI (with basic deliberative discussion capability)". The paper does not name the LLM used in the pilot (p.7). | Say "Preliminary Deliberative AI; the LLM used in the pilot is not stated (GPT-3.5 is stated for the main experiment)". Status for the LLM part should be Inferred. |
| P08-1-03 | Minor | Reason given by the authors: "None given" | Section 6.3 states the aim behind RQ3: "we aimed to gain a deeper understanding of participants' perceptions of the helpfulness of the proposed Human-AI Deliberation ... We also sought insights to inform future design improvements for Human-AI Deliberation" (p.13); the open-ended questions are also motivated on p.12. | Reason: to understand perceptions of the deliberation feature (especially opinion updating) and to inform future design improvements (p.12-13). |
| P08-6-02 | Minor | Reason: "Data did not fit normality; only two conditions involve AI." | The paper gives only the normality result as the reason for non-parametric tests; it uses Mann-Whitney "to compare Deliberative AI and XAI (such as humans' reliance on AI, and their perceptions of AI)" but does not state "only two conditions involve AI" as a reason (p.12). | Keep the normality reason; mark the second part as inferred, not given by the authors. |
| P08-7-10 | Minor | Doubts in 32%, acknowledgement 17%, self-reflection 15% "(p.15)"; 15/48 identified biases | The 32%/17%/15% figures and the 15/48 bias finding are on p.14 (left and right columns below Figure 8), not p.15. The 31% statement is on p.16. | Change the inline page for the 32%/17%/15% figures to p.14; page list 14, 16. |
| P08-7-05 | Wrong | Over-reliance lower in DAI; reason: "None given" | "This result aligns with existing research on cognitive forcing functions [16], where high cognitive effort reduces over-reliance on AI ... This indicates that our tool mitigates over-reliance not merely by increasing cognitive effort but by fostering meaningful deliberation" (p.13); also Sec. 7.2: participants "become more aware of AI's limitations through engagement with conflicting opinions, reducing over-reliance" (p.16). | Reason: cognitive forcing/independent opinion formation plus deliberation exposing AI's limitations reduce over-reliance (p.13, p.16). |
| P08-7-07 | Wrong | XAI confidence higher than Human Alone; reason: "None given" | "However, from Figure 6 (a) we found that the final accuracy of participants in XAI is even lower than those in Human Alone. This indicates that the traditional XAI might lead to humans' illusionary confidence, which could prevent humans from making optimal decisions." (p.13) | Reason: authors interpret the higher confidence (with lower accuracy) as illusory confidence induced by XAI (p.13). |

## Important omissions

1. Distribution of participants' deliberative statements in the pilot (Table 1): data-irrelevant questions/arguments 34%, contribution of an attribute 20%, contrastive evaluation 18%, distribution/level 15%, overall importance 10%, holistic review 10%; this shows that about a third of human arguments fall outside what the DS model can answer (p.8).
2. Opinion input mechanics in the Deliberative AI condition: participants rate each attribute on a slider (or by typing a contribution value), and the overall prediction bar is the sum of the dimension-level bars; any change on a dimension immediately updates the overall prediction (p.10). The extraction mentions the sliders but not that the overall prediction is computed from the dimension inputs.
3. The authors' proposals for reducing the burden of deliberation, based on the satisfaction result: let users focus on the dimensions they find most critical or give rough opinions in natural language; let users lead or share dialogue initiation, or acknowledge reflection with simple actions; reframe conflicts using constructive-conflict and positive-psychology ideas (p.16-17).
4. Design recommendation: systems should explicitly highlight potential AI errors rather than give a generic "AI may make errors" warning (p.16).
