# Extractions

One file per extraction paper (P01.md to P08.md), all made with the same schema and prompt.

- `schema.md`: what to extract and how (sections, columns, status labels, fixed reporting-gap checklist)
- `prompt.md`: the extraction prompt template
- `prompts/PXX_prompt.md`: the filled prompt for each paper, built with `./tools/make_extraction_prompt.sh PXX`
- `raw/PXX_raw.md`: AI output exactly as received (never edited)
- `PXX.md`: the verified extraction, with a verification log at the end

Workflow per paper: build prompt, start a fresh session, attach the PDF, paste the prompt, save the output to `raw/`, copy to `PXX.md`, check every row against the PDF and log corrections.
