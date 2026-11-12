# Run 2: with the skill (v0.3)

## Run details

- Date: 2026-11-11
- Model and version: ChatGPT, GPT-5, Auto mode (ChatGPT chooses the underlying model per message; which one answered was not recorded)
- Interface: chatgpt.com in a browser incognito window
- Settings: Auto mode; not logged in
- Clean session: yes. Browser incognito window, not logged in, so no account memory or past chats
- Skill version: 0.3
- Skill loading: pasted manually, one message containing SKILL.md, references/evidence.md and the brief (`run2-prompt.md`)
- How I confirmed the agent received the skill: the reply cites Schemmer et al. page numbers and uses the skill's labels (Reported, General practice), which are only in the supplied skill
- Follow-up questions answered: no

- Observation: like the baseline, the reply rendered an interactive form with a "Submit" button. Nothing was submitted.

## Prompt

One message containing the skill (SKILL.md v0.3), its evidence reference, and then the same brief. The full text is in `run2-prompt.md`.

## Output (exactly as received, not edited)

Your study is a promising fit for the appropriate-reliance framework (RAIR, RSR and AoR) proposed by Schemmer et al. (2023). However, factual-claim verification introduces some important design questions, particularly around what counts as a verifiable claim, whether non-experts can recognise incorrect AI advice, and how explanations might affect their ability to challenge the AI.

I would recommend developing the protocol in two stages:

1. Study-design diagnosis: establish whether your task and data support valid RAIR and RSR measurements.
2. Measurement and data-collection plan: specify the trial procedure, variables, item selection, outcome measures and analysis decisions.

I won't assume the design is ready for RAIR/RSR calculations until we resolve the questions below.

## 1. Initial assessment of study suitability

Potentially suitable, with conditionsYour study already appears to satisfy several requirements:

| Requirement | Current status |
| --- | --- |
| Factual claims with reference verdicts | Available |
| AI predictions | Available |
| Online human participants | Planned |
| Non-expert participants | Specified |
| Independent human decision before AI advice | Not confirmed |
| AI sometimes gives incorrect predictions | Not confirmed |
| AI errors are recognisable by participants | Not confirmed |
| Fixed classification options | Not confirmed |

The most important distinction is that having correct reference verdicts and AI predictions is not sufficient by itself.

To calculate appropriate reliance, you also need participants' independent initial verdicts and their final verdicts after receiving AI advice.

My preliminary recommendation: use a sequential decision-making design in which participants assess each claim before seeing the AI prediction.

This is the procedure used in Schemmer et al. (2023, p. 12).

## 2. Proposed study structure

I suggest initially considering a between-subjects experiment with two conditions:

## Experimental conditions

Condition A

ControlAI prediction without explanation.

Participants see the claim and the AI verdict.

Condition B

TreatmentAI prediction with explanation.

Participants see the claim, AI verdict and explanation.

Trial sequence (both conditions)

1. Display factual claim.
   Participant independently selects a verdict.
2. Record initial confidence.
   For example, a 1–7 scale.
3. Display AI prediction.
   Treatment participants also see the explanation.
4. Participant reviews the advice.
   They can retain or change their verdict.
5. Record final verdict and confidence.

Important design consideration: the explanation should be the principal difference between the conditions. The AI prediction, claim, interface, timing and available response options should otherwise be comparable.

This lets you investigate whether explanations affect both:

- Appropriate acceptance of correct AI advice.
- Appropriate rejection of incorrect AI advice.

(Reported: Schemmer et al., pp. 6–7, 12.)

## 3. Measures you should collect

Your primary behavioural outcomes should be the two dimensions of appropriate reliance.

| Measure | What it captures |
| --- | --- |
| RAIR | Whether participants adopt correct AI advice when initially wrong |
| RSR | Whether participants retain their correct answer when AI advice is wrong |
| AoR | The pair (RSR; RAIR) |
| Human accuracy | Accuracy of initial independent decisions |
| AI accuracy | Accuracy of AI predictions |
| Team accuracy | Accuracy of final decisions after AI advice |

The formulas are:

$$
RAIR = \frac{CAIR}{CA}
$$

$$
RSR = \frac{CSR}{IA}
$$

Where:

- CAIR: participant initially wrong, AI correct, participant switches to a correct final answer.
- CA: participant initially wrong and AI correct.
- CSR: participant initially correct, AI wrong, participant retains the correct answer.
- IA: participant initially correct and AI wrong.

The two measures should be reported separately, rather than combined into one trust or reliance score.

You should also evaluate actual performance:

$$
AR=1 \quad \text{if} \quad
P_{H\&AI}>\max(P_H,P_{AI})
$$

This is important because an explanation might increase participants' willingness to follow correct AI advice without improving their overall decision accuracy.

(Reported: Schemmer et al., pp. 7–8, 15.)

## 4. Information I need before making specific recommendations

I have grouped the questions into six areas. These are the design decisions that could materially change your protocol.

## Study-design questions

You can answer what you already know. Unknown or undecided answers are perfectly fine.

A. Task and response format

1. What verdict options will participants use?

binary Binary: True / False

Three options: True / False / Uncertain

Four or more categories

Other format

B. Initial human decisions

2. Will participants make their own decision before seeing AI advice?

yes Yes, always

No, AI advice comes first

Not decided

C. AI explanations

3. What kind of explanation are you planning to provide?

Natural-language reasoning explaining the verdict

Supporting sources or evidence behind the verdict

Confidence scores or uncertainty indicators

A combination of explanations and evidence

not-decided Not decided yet

D. AI performance and errors

4. Approximately how accurate is your AI on the claims selected for the study?

Above 90%

80–90%

60–80%

Below 60%

unknown Not yet measured / unknown

5. What do you know about the AI's errors?

Some recurring or systematic error patterns

Mostly random errors

A mixture of systematic and random errors

unknown Not yet investigated

E. Claims and trial count

6. How many factual claims do you currently have?

Fewer than 20

20–50

51–100

More than 100

unknown Not yet determined

7. How many claims should each participant evaluate?

Fewer than 10

10–20

21–30

More than 30

unknown Not decided

F. Participants and additional measures

8. Who are your intended participants?

general General adult population

University students

Online crowdworkers

Another specific population

9. Will you measure confidence?

both Before and after AI advice

Only after AI advice

No

Not decided

10. Will you measure subjective trust in AI separately?

yes Yes

No

Not decided

G. Incentives and research objective

11. How will participants be compensated?

Fixed participation payment only

Bonus based on initial answers

Bonus based on final answers

Bonus based on both answers

not-decided Not decided

12. What is your primary research objective?

both Both appropriate reliance and decision accuracy

Appropriate reliance behaviour

Improvement in factual verification accuracy

Trust and perceptions of AI explanations

Additional information (optional)

For example, the subject area of your claims, how reference verdicts were established, whether you have AI explanations already, or any constraints on recruitment and study duration.

 Submit study details

## 5. Important methodological issues I will assess

Even before receiving your answers, there are five issues worth highlighting.

### A. Reference verdict validity

Factual claims should have defensible reference verdicts.

For example, a claim labelled false because it is outdated, misleading, unverifiable or missing context might not have a straightforward binary ground truth.

We need to establish:

- Who adjudicated each claim?
- What evidence supports each verdict?
- Whether claims are time-sensitive.
- How ambiguous or disputed claims are handled.

General practice: use independent expert adjudication, documented evidence and a procedure for resolving disagreements.

### B. Item selection and balance

You should deliberately select claims where:

- The AI is correct and humans are likely to be wrong.
- The AI is wrong and humans are likely to be correct.

These generate the CA and IA trials needed for RAIR and RSR.

Importantly, a dataset with 95% AI accuracy might produce too few IA trials to estimate RSR reliably.

We should estimate expected CA and IA counts per participant before finalising the trial count.

### C. Multi-category verdicts

If you use True / False / Uncertain, you need to define what happens when a participant changes to an answer that differs from both their initial answer and the AI prediction.

The protocol should specify whether these cases remain in the denominator or are excluded and reported separately.

### D. Explanation quality

A natural-language explanation is not necessarily a useful explanation.

We should consider whether the explanation:

- Provides verifiable supporting evidence.
- Identifies uncertainty.
- Reveals the basis of the prediction.
- Makes it easier to detect incorrect advice.
- Merely makes the AI sound more convincing.

The last possibility is particularly important: explanations could increase over-reliance rather than appropriate reliance.

### E. Sequential-task limitations

Collecting the initial answer before AI advice is necessary for the standard RAIR/RSR approach.

However, it can create anchoring and change participants' normal fact-checking behaviour.

This limitation should be acknowledged when interpreting the findings (Reported: Schemmer et al., p. 17).

## 6. What I will prepare after your answers

I suggest producing a complete study protocol with the following deliverables:

| Deliverable | What it will contain |
| --- | --- |
| 1. Experimental design | Conditions, randomisation and participant allocation |
| 2. Trial procedure | Exact sequence of screens and participant actions |
| 3. Data dictionary | Every variable to collect on every trial |
| 4. Item-selection strategy | Balancing AI correctness and expected human correctness |
| 5. RAIR/RSR calculation specification | Formulas, exclusions and edge-case rules |
| 6. Sample and trial planning | Expected CA/IA counts and justification |
| 7. Questionnaire | Confidence, trust and demographic measures |
| 8. Analysis plan | Condition comparisons, performance outcomes and appropriate statistical methods |
| 9. Data collection implementation | Suggested CSV schema and online experiment structure |
| 10. Reporting framework | How to report appropriate reliance without overstating the findings |

One particularly important point: I will keep appropriate reliance, decision accuracy, trust and confidence as separate constructs. They may be related, but they should not be treated as interchangeable.

The foundation will be Schemmer et al. (2023), with recommendations beyond the paper explicitly labelled as General practice, Inferred or Added, following your supplied evidence reference.

Let's start with the 12 questions above. Once I have those answers, I can determine whether your proposed factual-verification task supports RAIR/RSR and develop a concrete measurement and data-collection protocol without prematurely committing to an unsuitable trial count or analysis.
