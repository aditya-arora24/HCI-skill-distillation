# Run 1: without the skill (baseline)

## Run details

- Date: 2026-11-11
- Model and version: ChatGPT, GPT-5, Auto mode (ChatGPT chooses the underlying model per message; which one answered was not recorded)
- Interface: chatgpt.com in a browser incognito window
- Settings: Auto mode; not logged in
- Clean session: yes. Browser incognito window, not logged in, so no account memory or past chats
- Skill: none
- Anything else in the session: none
- Follow-up questions answered: no

- Observation: the reply rendered interactive answer options and a "Submit" button, so the interface offered a form. Nothing was submitted.

## Prompt

Only the five-line brief, nothing else:

```text
I want to investigate whether AI explanations help non-expert adults use AI
advice appropriately when checking factual claims. I have claims with
reference verdicts and AI predictions, and I plan to recruit participants
online. Help me plan the measurement protocol and data collection. Identify
what you need to know before making recommendations.
```

## Output (exactly as received, not edited)

This is a valuable research question, and I would recommend designing the study around whether AI explanations improve people's ability to use AI advice appropriately, rather than simply whether explanations increase trust in AI.

That distinction matters. An explanation could make participants more likely to accept AI predictions without making them better at identifying correct and incorrect claims. Ideally, your protocol should measure whether participants become better calibrated in their reliance on AI advice.

Before recommending a measurement protocol, I would like to clarify several aspects of your study. These will determine the experimental design, outcome measures, sample size, and data collection procedure.

## 1. Research objectives and hypotheses

First, what is the primary research question?

Some possible interpretations are:

- Appropriate reliance: Do AI explanations help people accept correct AI predictions and reject incorrect ones?
- Calibration: Do explanations improve the relationship between participants' confidence and the actual correctness of their decisions?
- Understanding: Do explanations help participants understand why an AI prediction might be right or wrong?
- Trust: Do explanations change participants' trust in AI advice?
- Critical evaluation: Do explanations encourage participants to independently assess factual claims rather than follow AI recommendations?

My initial recommendation would be to make appropriate reliance the primary outcome, with trust, confidence, and understanding as secondary outcomes.

## 2. Your claims and AI predictions

I need to understand the dataset you already have.

1. What kind of factual claims are you using?

For example:

- General knowledge and scientific claims.
- Health and medical claims.
- Political or news-related claims.
- Financial claims.
- Claims drawn from social media or fact-checking websites.
- A mixture of different topics.

2. What information do you have for each claim?

For example:

| Claim | Reference verdict | AI prediction |
| --- | --- | --- |
| Claim 1 | True | True |
| Claim 2 | False | True |
| Claim 3 | True | False |
| Claim 4 | False | False |

Do you also have:

- AI confidence scores?
- AI-generated explanations?
- Sources or evidence supporting the reference verdict?
- Multiple AI predictions for each claim?

3. How reliable are the reference verdicts?

Are they based on expert fact-checkers, established fact-checking databases, scientific sources, or another verification procedure?

This is important because the quality of the reference verdicts determines how confidently we can assess participants' performance.

## 3. Experimental conditions

What exactly do you mean by AI explanations?

I see several possible experimental conditions:

Condition A: No AI assistance

ControlParticipants independently assess a factual claim.

Condition B: AI prediction only

AI assistanceParticipants see the AI's verdict, such as TRUE or FALSE.

Condition C: AI prediction + explanation

Explanation conditionParticipants see the AI's verdict and an explanation of its reasoning.

Would this three-condition design reflect your intended study?

Alternatively, you might be comparing different explanation types, such as:

- Short versus detailed explanations.
- Evidence-based versus reasoning-based explanations.
- Explanations that communicate uncertainty versus confident explanations.

An important design consideration is that explanations should not inadvertently reveal the reference verdict. Otherwise, you may measure participants' ability to extract answers from explanations rather than their ability to use AI advice appropriately.

## 4. Participant characteristics and recruitment

You mentioned recruiting non-expert adults online.

I would like to know:

1. Which population are you targeting? Adults in India, the US, another country, or an international sample?
2. What age range are you considering?
3. Will participants need to have prior experience using generative AI?
4. Do you intend to recruit through Prolific, CloudResearch, Amazon Mechanical Turk, university mailing lists, or another platform?
5. Are you planning a single-session experiment or a study with multiple sessions?

Also, how are you defining a non-expert?

For instance, someone without professional fact-checking experience, someone without domain-specific expertise, or someone with limited AI literacy?

## 5. Measurement protocol

This is probably the most important part of the study.

I would distinguish between the following measures:

| Construct | Possible measurement |
| --- | --- |
| Factual accuracy | Agreement with reference verdict |
| Appropriate reliance | Whether participants follow correct AI advice and resist incorrect AI advice |
| Trust in AI | Self-reported trust scale |
| Confidence | Confidence rating after each judgment |
| Calibration | Relationship between confidence and actual accuracy |
| AI literacy | Short AI literacy assessment |
| Explanation comprehension | Questions assessing understanding of the explanation |
| Decision time | Time taken to assess each claim |

One particularly useful approach would be to measure participants' judgments at two stages:

1. Initial judgment: Participants assess the claim before seeing AI advice.
2. Final judgment: Participants reassess the claim after receiving AI advice, with or without an explanation.

This allows you to distinguish between initial knowledge and the ability to appropriately revise a judgment in response to AI assistance.

I would also consider measuring whether participants change their minds in response to correct versus incorrect AI predictions.

## 6. Data collection and analysis

A few additional decisions will help me recommend a practical protocol:

- Approximately how many claims will each participant evaluate?
- Will every participant see the same claims?
- Will claims be randomly assigned to experimental conditions?
- Will participants see the AI prediction before or after making their initial judgment?
- Will you collect confidence ratings for every claim?
- Are you planning to analyse the data using R, Python, SPSS, or another statistical package?

I would particularly consider a randomized between-subjects design, potentially with repeated claim-level observations, and a mixed-effects statistical analysis.

## 7. Information I need from you

To make the next recommendation concrete, please answer these six questions. Brief answers are sufficient.

1. What is your main outcome of interest?

Appropriate reliance and calibration Appropriate reliance and calibration

Trust in AI advice

Factual accuracy

Critical thinking and explanation comprehension

A combination of these

2. What types of claims do you have?

Mixed factual claims Mixed factual claims

Scientific and health claims

News and political claims

General knowledge claims

Other / not yet decided

3. What data are already available?

Reference verdicts + AI predictions Reference verdicts + AI predictions

Reference verdicts + AI predictions + confidence scores

Reference verdicts + AI predictions + explanations

All of the above

Something else

4. What experimental conditions are you considering?

Three conditions: no AI, AI prediction, AI prediction + explanation Three conditions: no AI, AI prediction, AI prediction + explanation

Two conditions: AI prediction vs. AI prediction + explanation

Different types of AI explanations

Not decided

5. Who will participate?

Adults in India Adults in India

Adults in the US

International online participants

Another specific population

Not decided

6. What is your recruitment plan?

Approximate sample size

Fewer than 100

100–300

300–500

500–1,000

More than 1,000

Not decided Not decided

Recruitment platform

Prolific

CloudResearch / MTurk

Other online recruitment platform

Independent website / survey link

Not decided Not decided

Anything else about your existing dataset or research constraints?

 Submit research details

## What I will develop after your answers

I can then help you build a complete, research-ready protocol covering:

1. Conceptual framework and hypotheses – defining appropriate AI reliance and how explanations might influence it.
2. Experimental design – conditions, randomization, counterbalancing, and participant flow.
3. Measurement instruments – exact questions, confidence scales, trust measures, and behavioral outcomes.
4. Online survey protocol – a step-by-step participant experience, including example screens.
5. Sampling and power analysis – sample-size estimation based on your intended primary outcome.
6. Data collection schema – a structured dataset with participant-level and claim-level variables.
7. Statistical analysis plan – appropriate-reliance scores, calibration, mixed-effects models, and robustness checks.
8. Ethics and quality control – informed consent, attention checks, exclusions, privacy, and debriefing.

My strongest initial recommendation: Make the central dependent variable appropriate reliance on AI advice, not self-reported trust. The most interesting finding would be whether explanations help people discriminate between situations where AI should be followed and situations where it should not.
