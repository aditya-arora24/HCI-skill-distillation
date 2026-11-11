# Prompt: skill draft (instruction_Nov2.md, Section 4B)

Run this only after `evidence/schemmer2023_checked.md` is finished.

Supply in a clean session:

1. `evidence/schemmer2023_checked.md`
2. The SKILL.md of `scientific-critical-thinking` and `hypothesis-generation` from Scientific Agent Skills (commit 2d2065f) as structural examples
3. The outline at the end of this file

Then paste:

```text
Use the checked study record and source passages to draft one reusable skill
for planning an appropriate-reliance measurement protocol. Use the supplied
Scientific Agent Skills examples as structural references.

Specify applicability, inputs, questions for the researcher, procedure,
outputs, checks, and limitations. Preserve source links for substantive guidance.
Keep paper-specific choices separate from reusable rules. Label general
methodological additions and inferred recommendations explicitly.
Do not automatically reuse the paper's sample size or statistical test.
If the evidence is insufficient, state what needs clarification or review.
Produce SKILL.md and its supporting evidence reference.
```

Save the raw result in `skills/drafts/` before editing anything.

## Outline to supply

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

## After drafting

Validate the format:

```bash
git clone https://github.com/agentskills/agentskills.git
pip install ./agentskills/skills-ref
skills-ref validate skills/appropriate-reliance-protocol
```

Format validity does not mean the method is right.
