# How existing skills are structured

Notes from Scientific Agent Skills, commit `2d2065f`, and the Agent Skills specification. These are for designing `appropriate-reliance-protocol`.

## Common shape

| Part | scientific-critical-thinking | statistical-analysis | hypothesis-generation |
| --- | --- | --- | --- |
| Frontmatter | name, description, allowed-tools, license, compatibility, metadata (version, last-reviewed, author) | name, description, license, compatibility, metadata | name, description, license, compatibility, metadata |
| "When to use" | Bullet list of situations | Bullet list; "even if they never name a specific test" | Implied by the description; starts with "Non-negotiable boundaries" |
| Core workflow | 6 numbered steps (fix question and unit, extract before judging, assess, choose framework, synthesise, write traceable critique) | Workflow, then test selection, assumptions, tests, effect sizes, power, reporting | 12 numbered steps from scope gate to human accountability |
| Detail | 8 reference files linked from SKILL.md | 5 reference files + 1 script | 10 reference files, 8 scripts, 8 templates |
| Uncertainty handling | "When uncertain" section: acknowledge, ask, give conditional assessments | Says numerical screens cannot certify assumptions | Separates hypothesis, prediction, evidence; prevents HARKing |
| Length | 235 lines | 453 lines | 290 lines |

## What to copy

- A description that names concrete trigger situations, written in the third person.
- A short numbered workflow in SKILL.md, with depth moved into `references/`.
- An explicit step that extracts evidence and denominators before making any judgment.
- A "when uncertain" or "checks" section that turns gaps into questions for the researcher.
- A table of distinct objects. For us: paper evidence, inference, general advice and our own proposals.
- Templates in `assets/` only if they earn their place. A per-trial data-field template (CSV header) might.

## What to avoid

- Long background explanations. The contributing guide asks for workflows and checks, not essays.
- Frameworks from other fields applied by default (for example clinical appraisal tools).
- Over 500 lines in SKILL.md.
- Extra top-level frontmatter fields, or `metadata` written as single-line JSON. Both break the validator.

## Draft skeleton check

`skills-ref validate skills/appropriate-reliance-protocol` passes on the current skeleton (9 Nov 2026).
