# Draft update to Gaole and Nilay

Send once the items marked TODO are done, or earlier if you want to share an obstacle.

---

Subject: Check-in 1: appropriate-reliance skill pilot

Hi Gaole and Nilay,

Here is where the first pilot stands. The repository is at https://github.com/aditya-arora24/HCI-skill-distillation (I'll add you both as collaborators if you share your GitHub usernames).

Done so far:
- Paper: Schemmer et al. (IUI 2023), arXiv v3.
- Evidence record: done, with page locators and reported / inferred / not reported labels, checked against the PDF. I've listed a few places where the paper looks unclear or inconsistent, such as the exclusion reason, the direction of the confidence-change result, and how zero denominators were handled.
- Existing tools: I inspected Scientific Agent Skills, the Agent Skills spec, SkillFoundry, Resource2Skill and Paper2Agent. The exploration note says which I ran and which I only read. I plan to use Scientific Agent Skills as the structural template and validate drafts with skills-ref.
- Skill: a first draft of appropriate-reliance-protocol (v0.1), with every instruction labelled by source (paper, inferred, general, or my own proposal). It passes the Agent Skills format validator.
- Runs: I ran the fact-checking brief with and without the skill on ChatGPT GPT-5. With the skill, the agent covered the measurement details the baseline missed (initial answers, eligible cases, RAIR/RSR, verdict classes, AI accuracy on the chosen items, anchoring), but it also added an unlabelled extension and narrowed the design. It's one run each in Auto mode, so I'd like to repeat it properly.

Next:
- Finish checking the evidence record, then draft the skill from it.
- Run the fact-checking brief with the skill and compare it against the baseline.

A few questions where your view would help:
1. Should the skill also cover how to select task instances, so the eligible-case counts are workable?
2. For tasks with more than two answers, should the skill propose a rule or flag it for researcher judgment?
3. Which agent environment would you like me to use for runs?

Best,
Aditya
