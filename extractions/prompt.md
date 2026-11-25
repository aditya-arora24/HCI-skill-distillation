You are extracting the methodology of one empirical research paper on AI-assisted decision making. The attached PDF is the paper. Your output will be checked line by line against the PDF, so accuracy matters more than completeness of wording.

Paper: {{ID}}, {{CITATION}}
Copy attached: {{VERSION}}
Note from the project supervisors for this paper: {{NOTE}}

Task

Fill in the extraction schema below for this paper. Return one Markdown document that follows the file layout exactly, with every section present, in the same order.

Rules

1. Use only this paper. Do not use your own knowledge of the paper, other papers, or later versions. If something is not in the attached PDF, it is not in the paper.
2. Every row needs a page number. Use the page numbers printed on the pages. If the pages are not numbered, use PDF page numbers and say so at the top.
3. Record what the paper did and said. Do not judge whether it was a good choice, and do not say when the method would apply in other studies.
4. In "Reason given by the authors", write a reason only if the paper gives one. Otherwise write "None given".
5. Status is Reported, Inferred or Reported (inconsistent). Use Inferred only when the item follows from what the paper states but is not said directly, and explain the inference in the row. If the paper contradicts itself, give both versions with their pages and use Reported (inconsistent).
6. Copy formulas exactly as written in the paper.
7. If the paper reports more than one study, give each study its own context block in section 0 and tag every row with its study ID.
8. In section 9, go through every item of the fixed checklist. Mark each Reported (with page) or Not reported. Do not skip any.
9. Do not summarise the paper's contribution or add a conclusion. Return only the filled-in document.
10. If you are unsure about a row, keep it and add "(unsure)" to the Status cell rather than leaving it out.

Extraction schema

{{SCHEMA}}
