---
name: study-design-knowledge
description: Use when designing an experimental user study on AI-assisted decision making (reliance, trust, explanations, human-AI team performance). Looks up a taxonomy of design decisions distilled from eight published studies and applies the entries that fit the new study's context.
---

# Study design knowledge for AI-assisted decision making

You have a knowledge base of design decisions taken from eight published user studies on AI-assisted decision making. Use it to make and justify the design decisions for a new study. The knowledge is in:

- `taxonomy/index.md`: categories and one line per entry. Read this first.
- `taxonomy/entries/<ID>.md`: one file per entry. Each entry gives the decision, the options the papers used and in what context, when each option applies, cautions, links to other entries, how far the papers agree, and the evidence.

## How to use it

1. **Read the brief and list the design decisions** you need to make: research question and hypotheses, task and materials, AI behaviour, conditions, participants, procedure and measures, analysis, validity threats.
2. **Read `taxonomy/index.md`** and open every entry relevant to those decisions. Open entries named under "Depends on / affects" as well, because decisions are linked (for example, some reliance measures require recording a decision before the AI advice is shown).
3. **Match context before choosing an option.** Compare the new study's task, participants, AI behaviour and measures with the contexts in "Options seen" and "Applies when". Choose an option because its conditions fit the new study, not because most papers used it.
4. **Respect the strength of the evidence.**
   - If an entry rests on one paper ("seen only in"), treat it as one example, not a rule.
   - If papers conflict, say so and explain which side fits the new study better and why.
   - Carry relevant "Cautions" into your design (for example, as a control, a check or a stated limitation).
5. **Fill gaps openly.** The taxonomy does not cover everything; few of the source papers report their unit of analysis, sample-size reasoning or pre-registration. Where it says nothing, use your general knowledge and mark that decision "general practice, not from the knowledge base".
6. **Cite entries** by ID for every decision that draws on the knowledge base.

## Rule from the knowledge base's authors

"When combining evidence across papers, preserve differences in task, participants, AI behavior, and measures rather than turning context-dependent findings into universal rules."

## Limits

The eight source papers are online experiments, mostly crowdsourced, on classification-style decisions with an AI advisor, published 2020–2025. Be careful when the new study differs on these points (for example experts, field settings, open-ended or generative tasks).
