# With-skill run

Run after the skill is drafted and corrected.

1. Open a clean session with the same model and settings as the baseline.
2. Supply the skill. Easiest: paste the whole of `prompt_full.md` (below its line) as one message. It already contains SKILL.md, evidence.md and the brief. If you edit the skill, rebuild it first with `./tools/make_with_skill_prompt.sh`.
   Alternative: load the skill natively in Claude Code, then send the brief from `prompt.md`.
3. Send nothing else.
4. Save the full reply in `output.md` and commit before reading it closely.
5. In `notes.md`, record the skill version and how you confirmed the agent received it.
