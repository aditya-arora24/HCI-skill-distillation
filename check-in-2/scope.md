# Check-in 2 scope

## Question

Can methodological knowledge extracted from a small set of research papers be organised into a taxonomy that helps an AI agent design better studies for research questions it has not seen?

Check-in 1 distilled one paper (Schemmer et al. 2023) into one skill. That skill captured the paper's details well but could not show whether the knowledge generalises. Check-in 2 tests generalisation with several papers and held-out test cases.

## Decisions

| Component | Decision |
| --- | --- |
| Domain | Human-AI decision making: experimental user studies of reliance, trust and explanations |
| Research activity | Experimental study design (task, conditions, participants, procedure, measures, analysis). Not literature review or end-to-end research |
| Papers | 10 in total, all in Gaole's bibliography |
| Extraction set | 8 papers: Schemmer 2023 plus the 7 papers listed by the supervisors in `instruction_Nov2.md` section 8 |
| Holdout set | 2 papers, drawn at random (seed recorded) from bibliography papers outside section 8, published 2023 or later |
| Extraction | One structured form per paper (same prompt and schema for all), every item with a page number and a status |
| Organisation | A taxonomy of design decisions, built one paper at a time, starting from the supervisors' five design decisions |
| Evaluation | For each holdout paper, an AI agent designs a study from a short brief, with and without the taxonomy (3 runs each); designs scored blind on a 10-criterion rubric by two Claude scorers and GPT |
| Cost | Tokens and estimated API cost per stage, and how cost grows with the number of papers |

## Paper selection criteria

- Empirical user study with participants
- AI-assisted decision making: reliance, trust, explanations or human-AI team performance
- Enough methodological detail to extract
- In the supplied bibliography

## Out of scope for now

- Literature review and research-question generation
- An external database or retrieval system (discussed as the longer-term direction)
- More than 10 papers
- Running any of the designed studies
