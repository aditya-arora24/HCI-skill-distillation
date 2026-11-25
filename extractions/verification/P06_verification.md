# Verification of P06

Reviewer: independent Claude helper. Date: 24 November 2026. Rows checked: 120.

| Verdict | Count |
| --- | --- |
| Correct | 117 |
| Minor | 3 |
| Wrong | 0 |
| Unverifiable | 0 |

## Problems

| Row | Verdict | What the extraction says | What the paper says (page) | Correction |
| --- | --- | --- | --- | --- |
| P06-2-13 | Minor | Reason given by the authors: "Follows requirement (2) in P06-2-08" | The paper states the exclusion of the eleven biographies where the volunteers' most frequent answer matched the AI prediction, but gives no explicit reason at that point; the link to requirement (2) is implied by Section 3.3 and Figure 2 ("19 task instances where majority disagrees with AI") (3, 4) | Mark the reason as inferred, e.g. "None given at this step (implied by requirement (2), p. 3)" |
| P06-5-05 | Minor | "No separate practice trials; the labeling phase served to familiarise participants with the task", status Reported | The paper says the main part consisted of a labeling and a trial phase and that the labeling phase helped participants "to familiarize with the task" (4). It does not state that there were no practice trials | Change status to Inferred for the "no separate practice trials" part; the familiarisation purpose is Reported |
| P06-7-06 | Minor | Reason given by the authors: "Described as a surprise to the authors" | "To our surprise, AI recommendations induced overreliance even for the easiest decisions" (7); this is a reaction, not a reason | Reason column should read "None given"; the surprise can be noted in the content column |

## Important omissions

1. Sample sizes of the exit-survey models: 370 observations from 91 participants (AI consideration), 211 from 76 (consideration to switch to agree) and 162 from 78 (consideration to switch to disagree), so the self-report analyses rest on much smaller and self-selected subsets (Table 7, p. 15).
2. Composition of the 14 wrong-AI instances: 7 of the 14 wrong AI predictions are "Professor", and the hardest instances are mostly psychologist/teacher biographies mislabelled as professor or psychologist, so profession pair and difficulty are partly confounded (Table 1, pp. 10-12).
3. Sample expertise: 73.5% of participants reported no machine learning experience and 50.5% a neutral AI attitude; no participant rated themselves expert (Tables 3-4, p. 13).
4. In the cluster models the participant random-intercept variance is near zero for the medium and hard clusters (0.00-0.01) but 0.96 / 0.73 for the easy cluster (Table 6, p. 14).
5. The labeling (no-AI) phase always preceded the trial phase, so the no-AI baseline used in the cluster comparisons was collected earlier in the session than all AI-supported decisions (Section 3.4 and Figure 3, pp. 4-5).
