# Exploration note

Prepared 9 November 2026. The inspection and the commands marked "ran" were carried out by Claude Opus 5.5 in the claude.ai sandbox (Linux, Python 3.12), on Aditya's behalf. Nothing here was run on the Schemmer PDF yet.

## Summary

| Repo | Commit (date) | Read docs / ran | Input | Output | Fit for this pilot | Follow further? |
| --- | --- | --- | --- | --- | --- | --- |
| Scientific Agent Skills | `2d2065f` (2026-11-09) | Read 3 skills + CONTRIBUTING; ran the format validator on one skill | A task plus the skill text | Agent guidance; some skills ship scripts and templates | High, as the structural template | Yes: run critical-thinking on the paper |
| Agent Skills spec | `83021e2` (2026-11-04) | Read spec; installed and ran `skills-ref` 0.1.0 | A skill folder | Pass/fail validation; `<available_skills>` prompt XML | High, for packaging | Yes: validate every draft |
| SkillFoundry | `4a8cc0c` (2026-04-26) | Installed; ran `make validate`; did not run `design-skill` | Task description plus mined repos/APIs/papers | Executable skill packages with tests | Low for study-design guidance | Only if someone has Codex CLI access |
| Resource2Skill | `856e15b` (2026-11-05) | Read docs and code only | Tutorial videos, articles, code, artifacts | Executable skills for web, PPT, Excel, Blender, audio | Low: not a paper pipeline | No, but borrow its provenance fields |
| Paper2Agent (Paper2Skill) | `8c2d059` (2026-09-17) | Read Paper2Skill SKILL.md and setup only | PDFs, supplements, spreadsheets, figures | A reviewed, agent-readable paper bundle | Medium: could help evidence checking | Yes: one try on Schemmer in Claude Code |
| Docling / GROBID / MinerU | — | Not inspected | — | — | Only if PDF reading loses formulas or tables | Not yet |
| Autoresearch / AI Scientist | — | Not inspected | — | — | Background only | No |

## Scientific Agent Skills

- 177 skills in the repo. I inspected `scientific-critical-thinking` (v1.5, 235 lines, 8 reference files, no scripts), `statistical-analysis` (v2.0, 453 lines, 5 references, 1 script) and `hypothesis-generation` (v2.4, 290 lines, 10 references, 8 scripts, 8 templates).
- Ran: `skills-ref validate skills/scientific-critical-thinking` passed.
- Not yet run on the paper.
- Useful for us:
  - Step 2 of the critical-thinking workflow says to locate denominators and to keep "missing reporting" separate from "the procedure was not performed". That is exactly our reported / not reported distinction.
  - Its traceable-critique format (location, observation, consequence, uncertainty, remedy) is a good model for our "Checks and unresolved issues" section.
  - The "Keep the objects distinct" table in hypothesis-generation is a good model for labelling paper evidence, inference and our own proposals.
  - hypothesis-generation's `assets/` (evidence ledger, source ledger, operationalisation templates) show how to ship templates alongside a skill. This is an option for a data-field template later.
- Caveats:
  - The critical-thinking skill is built around clinical appraisal tools (GRADE, Cochrane RoB 2, ROBINS-I, QUADAS), which fit HCI experiments only loosely.
  - Its last section tells the agent to cite the Scientific Agent Skills paper and to fetch arXiv. That can add noise to test outputs.
- Setup: none needed to read or paste a skill. Running the scripts in statistical-analysis and hypothesis-generation needs the repo's Python environment (`uv sync`).

## Agent Skills specification

- Ran: installed `skills-ref` 0.1.0 from the repo's `skills-ref/` folder. `validate` passed on our skeleton `appropriate-reliance-protocol`. `to-prompt` showed that only `name` and `description` are shown to the agent at start-up, so the description has to say clearly when the skill applies.
- Key rules:
  - `name` matches the folder name.
  - `description` is at most 1024 characters and says both what the skill does and when to use it.
  - Only six top-level fields are allowed; everything else goes under `metadata`.
  - Keep SKILL.md under 500 lines and move detail into `references/` (progressive disclosure).
- Format validity does not establish methodological validity.

## SkillFoundry

- Ran: `pip install -e .` and `make validate`, which gave "Repository validation passed: 375 resources, 267 skills".
- Not run: `design-skill` and `cycle`. The orchestration wraps the OpenAI Codex CLI (`codex exec`), which isn't available here.
- Its skills target computational science, and its validation is execution-based (execution, system and synthetic-data tests). That would need rethinking for study-design guidance, which can't be "executed".
- The skill I sampled (`meta-maintenance/freshness-audits-starter`) keeps its metadata in `metadata.yaml`, with no YAML frontmatter in SKILL.md. It therefore fails `skills-ref validate` ("SKILL.md must start with YAML frontmatter").
- Worth noting: its `refs.md` + `metadata.yaml` pairing is a simple way to keep provenance next to a skill.

## Resource2Skill

- Read only. It needs Python 3.11, Azure OpenAI keys and per-domain system tools (Playwright, LibreOffice, Blender).
- It distils tutorial videos, articles and code into executable skills for producing web pages, slide decks, workbooks, Blender scenes and audio. It isn't set up for research papers.
- Worth borrowing: every Skill Wiki entry carries a provenance block (source type and ID, the model that distilled it, a confidence value) and quality checks (`core/extraction/quality_gate.py`). We could add similar fields to our skill's `metadata` or `evidence.md`.

## Paper2Agent (Paper2Skill)

- Read only.
- Paper2Skill runs `scripts/paper_bundle.py` (via `uv`) to turn the PDF and supplements into a folder: `<id>-paper/` with `references/paper.md`, figures and tables. Every page is reviewed, sources are snapshotted with SHA-256, and a verification step runs.
- It needs a coding-agent host with shell access and subagents (Claude Code or Codex).
- Not run, because the PDF isn't in the sandbox and there is no agent host here.
- Why it matters: a checked, page-faithful text of the paper would make our evidence checking faster and the locators more reliable. It still does not extract methodology. That remains our step.

## PDF parsing observation

When the paper text was extracted for the starter evidence draft, the fractions in Eq. 1–2 came out split across lines, and table rows lost their alignment. Formulas and tables must be checked against the rendered PDF, as the instructions say. A parser (start with Docling) is worth trying only if this becomes a bottleneck.

## Recommendation

1. Use Scientific Agent Skills as the structural template: the critical-thinking workflow plus the hypothesis-generation "keep objects distinct" idea.
2. Validate every skill draft with `skills-ref`.
3. Try Paper2Skill once on the Schemmer PDF in Claude Code, and compare its text against the PDF for Eq. 1–2 and Table 3.
4. Leave the SkillFoundry and Resource2Skill pipelines for now. Borrow their provenance ideas only.

---

## Appendix: how existing skills are structured

Notes from Scientific Agent Skills, commit `2d2065f`, and the Agent Skills specification. These are for designing `appropriate-reliance-protocol`.

### Common shape

| Part | scientific-critical-thinking | statistical-analysis | hypothesis-generation |
| --- | --- | --- | --- |
| Frontmatter | name, description, allowed-tools, license, compatibility, metadata (version, last-reviewed, author) | name, description, license, compatibility, metadata | name, description, license, compatibility, metadata |
| "When to use" | Bullet list of situations | Bullet list; "even if they never name a specific test" | Implied by the description; starts with "Non-negotiable boundaries" |
| Core workflow | 6 numbered steps (fix question and unit, extract before judging, assess, choose framework, synthesise, write traceable critique) | Workflow, then test selection, assumptions, tests, effect sizes, power, reporting | 12 numbered steps from scope gate to human accountability |
| Detail | 8 reference files linked from SKILL.md | 5 reference files + 1 script | 10 reference files, 8 scripts, 8 templates |
| Uncertainty handling | "When uncertain" section: acknowledge, ask, give conditional assessments | Says numerical screens cannot certify assumptions | Separates hypothesis, prediction, evidence; prevents HARKing |
| Length | 235 lines | 453 lines | 290 lines |

### What to copy

- A description that names concrete trigger situations, written in the third person.
- A short numbered workflow in SKILL.md, with depth moved into `references/`.
- An explicit step that extracts evidence and denominators before making any judgment.
- A "when uncertain" or "checks" section that turns gaps into questions for the researcher.
- A table of distinct objects. For us: paper evidence, inference, general advice and our own proposals.
- Templates in `assets/` only if they earn their place. A per-trial data-field template (CSV header) might.

### What to avoid

- Long background explanations. The contributing guide asks for workflows and checks, not essays.
- Frameworks from other fields applied by default (for example clinical appraisal tools).
- Over 500 lines in SKILL.md.
- Extra top-level frontmatter fields, or `metadata` written as single-line JSON. Both break the validator.

### Draft skeleton check

`skills-ref validate skills/appropriate-reliance-protocol` passes on the current skeleton (9 Nov 2026).
