# Evidence table: Aditya's first pass (do not edit)

Author: Aditya Arora
Paper version: arXiv v3 (2302.02187v3.pdf); page numbers are arXiv v3 pages
Saved unchanged on 11 November 2026. Corrections and additions are in `schemmer2023_checked.md`.

| ID | What the paper says / establishes | What this tells us | Location |
| --- | --- | --- | --- |
| E1 | AI systems are imperfect, so maximising trust, acceptance or reliance is not necessarily desirable. | The goal should be appropriate reliance, not blind acceptance of AI. | Abstract; §1, pp. 1–3 |
| E2 | Existing research lacks a precise definition of Appropriate Reliance (AR), a unified measurement concept and clarity on how explanations influence it. | There is a conceptual and measurement gap that the paper aims to address. | §1–2, pp. 2–5 |
| E3 | Reliance is observable behaviour (following advice), whereas trust is an attitude or belief about the AI. Random errors are difficult to identify; systematic errors may be recognisable. | Trust and reliance are different, and humans may be able to identify and correct some AI errors. | §3.1, pp. 5–6 |
| E4 | The authors use a sequential decision process: initial human decision → AI advice → final human decision. They distinguish correct AI reliance, incorrect AI reliance, correct self-reliance and incorrect self-reliance. | Initial decisions are necessary to determine whether a person actually relied on AI or independently maintained their judgement. | §3.2, pp. 6–7 |
| E5 | Appropriateness of Reliance (AoR) is measured through Relative AI Reliance (RAIR) and Relative Self-Reliance (RSR). | Both correctly following good AI advice and correctly rejecting bad AI advice must be measured. | §3.2, pp. 7–8 |
| E6 | Appropriate Reliance (AR) is defined through Complementary Team Performance (CTP): human–AI performance must exceed both human-only and AI-only performance. | Better reliance measurements do not automatically mean the human–AI team performs better. | §3.3, p. 8 |
| E7 | H1–H5 propose relationships between explanations, RAIR, RSR, changes in self-confidence and trust. | The authors develop a theoretical model to investigate how explanations and psychological factors influence reliance. | §4, pp. 8–11 |
| E8 | The experiment uses deceptive hotel-review classification, an SVM with 86% accuracy, and LIME feature-importance explanations. | The researchers compare AI advice alone with AI advice accompanied by explanations. | §5.1, p. 11 |
| E9 | The study uses a between-subject design: control and feature-importance conditions. There were 200 recruited participants and 199 analysed, each completing 16 main tasks. | The two groups allow the authors to compare decision-making with and without explanations. | §5.2, pp. 11–12 |
| E10 | Reviews were sampled across TP, FP, TN and FN. Participants made initial and revised decisions and reported confidence before and after AI advice. | The design captures correct and incorrect AI advice, enabling measurement of RAIR, RSR and confidence change. | §5.2, pp. 12–13 |
| E11 | AoR was measured using RAIR and RSR; confidence change, trust and classification accuracy were also measured. | The authors operationalise their conceptual framework using observed decisions and self-reported measures. | §5.3, p. 13 |
| E12 | RAIR increased from 29.59% to 38.87% with explanations (significant); RSR decreased from 71.87% to 69.45% (not significant). | Explanations improved correct acceptance of AI advice, without a statistically significant change in correct rejection. | §6.1–6.2, pp. 13–15 |
| E13 | Human–AI team performance did not significantly exceed human-only performance. CTP was therefore not demonstrated. | Improving RAIR alone was insufficient to establish Appropriate Reliance under the paper's performance-based definition. | §6.2, p. 15 |
| E14 | SEM results support H1b, H2, H3b, H5a and H5b; H1a, H3a and H4 are not supported. | Explanations increase RAIR and confidence change; trust is positively associated with RAIR and negatively associated with RSR. | §6.3, pp. 15–16 |
| E15 | Change in confidence partially mediates the relationship between explanations and RAIR. Explanations do not significantly increase trust. | The explanation effect on correct AI reliance is partly associated with changes in participants' confidence, rather than increased trust. | §6.3, pp. 15–16 |
| E16 | The authors express the CTP condition as RSR × IA > (1 − RAIR) × CA. | The benefit of correctly rejecting bad AI advice must exceed the loss from failing to follow correct AI advice. | §7, pp. 16–17 |
| E17 | The study is limited by its classification task, explanation technique and experimental setup. The authors suggest exploring other explanation approaches and mechanisms. | Findings should not automatically be generalised to all AI systems, tasks or explanation methods. | §7, pp. 17–18 |
| E18 | The paper argues that research should move beyond AI adoption and acceptance towards understanding when reliance on AI is appropriate. | The central objective is better human–AI decision-making, not simply greater AI usage. | §8, p. 18 |

## The paper's central argument (Aditya's summary)

1. Problem: maximising AI trust and acceptance can lead to over-reliance, while insufficient reliance can cause people to miss useful AI advice.
2. Conceptual contribution: define AR through CTP and measure AoR through RAIR and RSR.
3. Proposed mechanism: explanations may influence reliance through changes in confidence and trust.
4. Empirical finding: explanations significantly improve RAIR, but do not significantly affect RSR or demonstrate CTP.
5. Overall conclusion: appropriate reliance is more important than simply increasing trust, acceptance or reliance on AI.
