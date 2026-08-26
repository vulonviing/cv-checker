# Source map — which vendored file feeds which dimension

| Vendored skill | Key files used | Feeds dimensions |
|---|---|---|
| `resume-craft` | `SKILL.md` (honesty principle, one-page discipline, JD analysis approach) | 3 (fabrication risk), 6 (length/structure) |
| `resume-tailor-plugin` | `references/ats-rules.md`, `references/section-templates.md` | 1 (ATS — primary source), 6 |
| `resume-tailoring` | `SKILL.md`, `matching-strategies.md`, `research-prompts.md` | 5 (JD match — primary source), 2 |
| `resume-tailor-borghei` | `references/ats_optimization_guide.md`, `references/bullet_rewrite_patterns.md`, `scripts/resume_matcher.py` (keyword-match logic, read as reference only — do not execute to fabricate scores) | 1, 2, 5 |
| `resume-builder` | `references/ats-and-keywords.md`, `references/bullet-writing-guide.md`, `references/common-mistakes.md`, `references/format-and-structure.md` | 1, 2, 6 |
| `ats-resume-tailor` | `SKILL.md` prose (gap-analyzer / bullet-rewriter / ats-scorer / diff-generator perspectives — used only as conceptual framing, not executed). **Do not attempt to read `agents/*.md`** — upstream's SKILL.md references those paths but they don't exist in the source repo (see `NOTICE.md`, "Known upstream defect"). Also `references/resume-writing/`, `references/resumx/resources/`. | 1, 2, 3 |

## cv-writing-guide substitution

No independent "cv-writing-guide" repository exists under that name. Its
described content (impact-driven bullets; metrics for numbers, percentages,
money, time, team size) is functionally identical to
`resume-builder/references/bullet-writing-guide.md`, which is used as the
canonical bullet-quality rubric instead. See `NOTICE.md` for the recorded
substitution.

## Notes on internal overlap

Several vendored skills cover ATS and bullet quality independently
(resume-tailor-plugin, resume-builder, resume-tailor-borghei, ats-resume-tailor
all touch ATS in some way). This is intentional — cross-checking multiple
rubrics catches more real issues — but it means **raw reports will repeat
findings**. De-duplication happens only at Step 3 (consolidated dimension
reports), never by skipping a source at Step 2.
