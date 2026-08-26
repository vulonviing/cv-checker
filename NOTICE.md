# NOTICE

This project vendors (copies, unmodified) skill definitions from third-party open-source repositories.
Each entry below records the exact upstream commit vendored, for traceability and updates.

**License scope:** the repository's top-level `LICENSE` (MIT) covers only this
project's own work (`AGENTS.md`, `scripts/`, `skills/cv-check/`, docs). Every
vendored directory listed below keeps its own upstream license — see each
entry's "License" line. `resume-tailor-borghei` is MIT + Commons Clause
(no commercial resale of that skill).

## resume-craft
- Source: https://github.com/ravsau/resume-craft
- Vendored path: skills/resume-craft/
- Commit: 44c8844d08a935acb106a13677521f77ce53c760
- License: See upstream repo

## resume-tailor-plugin
- Source: https://github.com/olegvg/resume-tailor-plugin
- Vendored path: skills/resume-tailor-plugin/
- Commit: a9eb11f25e384c437e25a75f2c4b8c6f51928af9
- License: See upstream repo

## resume-tailoring
- Source: https://github.com/varunr89/resume-tailoring-skill
- Vendored path: skills/resume-tailoring/ (SKILL.md + flattened root deps: research-prompts.md, matching-strategies.md, branching-questions.md, multi-job-workflow.md)
- Commit: 9a4a0f20f5983d1b533627b8c5191acd1ca0cd89
- License: See upstream repo (LICENSE present)

## resume-tailor-borghei
- Source: https://github.com/borghei/Claude-Skills
- Vendored path: skills/resume-tailor-borghei/
- Commit: ddca910e95580c63a236303fc1534054f0f14d4c
- License: MIT + Commons Clause (see upstream LICENSE) -- Commons Clause restricts SELLING this skill; internal/personal use for this project is fine.

## resume-builder
- Source: https://github.com/dabydat/resume-builder-skill
- Vendored path: skills/resume-builder/ (skill/ subtree only; binary .skill and .docx examples excluded)
- Commit: bf6355fd226410c4028124ec14f711bbe87b52d3
- License: See upstream repo LICENSE

## ats-resume-tailor
- Source: https://github.com/yassinedhaya/CV-Maker-Local
- Vendored path: skills/ats-resume-tailor/ (.agents/skills/resume-tailor as primary + resume-writing, resumx as references/; app code (backend/frontend/chrome-extension) excluded)
- Commit: f4c102b6cf345c68fb3a2c6cfbbdfa70514a9222
- License: See upstream repo

## Known upstream defect — ats-resume-tailor

`skills/ats-resume-tailor/SKILL.md` (as committed upstream) references
`agents/gap-analyzer.md`, `agents/bullet-rewriter.md`, `agents/diff-generator.md`,
`agents/ats-scorer.md`, `agents/cover-writer.md`, `agents/interview-prep.md`,
and `agents/jd-comparator.md`. **None of these files exist anywhere in the
upstream repository** (verified against a full tree listing of
`yassinedhaya/CV-Maker-Local` at the vendored commit — 153 files total, no
`agents/` directory). This is not a vendoring omission on our side; upstream's
SKILL.md documents a pipeline whose agent files were never committed.
`cv-check` therefore treats this skill's gap-analyzer/bullet-rewriter/
ats-scorer/diff-generator language as a conceptual framing only (see
`skills/cv-check/rubrics/source-map.md`) and never attempts to read those
paths.

## cv-writing-guide (substitution)
- No standalone repo found for 'cv-writing-guide' under this name.
- Canonical bullet-quality rubric instead sourced from dabydat/resume-builder-skill's references/bullet-writing-guide.md (see resume-builder entry above).

