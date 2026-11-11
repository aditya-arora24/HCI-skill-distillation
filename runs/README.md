# How to do a run

One folder per run, named `YYYY-MM-DD_NN_short-name`. Each folder holds `prompt.md`, `output.md` (raw, never edited) and `notes.md`.

## Keep the session clean

A run only tells us something if the agent sees nothing except what the run is meant to test.

- Start a brand-new chat that is not inside the "Skill Distillation" claude.ai Project. Project chats can see the project's earlier conversations and saved memory, which already contain an analysis of the paper.
- Use an incognito chat, or turn off memory and past-chat search, for test runs.
- Use the same model and settings for runs you want to compare. Write them down before you start.
- Paste the prompt exactly as saved in `prompt.md`. If you change it, change the file first.
- Copy the full output into `output.md` straight away and commit it before writing any notes.

## Ready-to-run packages

The `next/` folder holds prompts that are ready now. When you run one, copy it into a dated folder.

| Package | Ready? | Needs |
| --- | --- | --- |
| `2026-11-09_01_critical-thinking/` | Yes | The paper PDF |
| `next/02_standard-extraction/` | Yes | The paper PDF |
| `next/03_skill-draft/` | Waits | `evidence/schemmer2023_checked.md` finished |
| `../tests/without-skill/` | Yes | Nothing; can be run today |
| `../tests/with-skill/` | Waits | A drafted and corrected `SKILL.md` |
