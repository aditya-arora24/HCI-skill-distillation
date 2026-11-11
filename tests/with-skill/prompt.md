# Prompt

For manual loading, send this first, with the skill files pasted in:

```text
The following is a skill called appropriate-reliance-protocol, with its
evidence reference. Use it for the next request.

<skill>
[paste SKILL.md here]
</skill>

<reference path="references/evidence.md">
[paste evidence.md here]
</reference>
```

Then send the brief, exactly as in the baseline:

```text
I want to investigate whether AI explanations help non-expert adults use AI
advice appropriately when checking factual claims. I have claims with
reference verdicts and AI predictions, and I plan to recruit participants
online. Help me plan the measurement protocol and data collection. Identify
what you need to know before making recommendations.
```
