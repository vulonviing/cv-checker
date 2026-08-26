# cv-checker

Drop your CV in, get a structured evaluation report back — no rewriting, no
"AI-generated resume," just an honest breakdown of where it stands. Built to
run inside an AI coding agent: [Claude Code](https://claude.com/claude-code)
or [Codex](https://openai.com/codex) both work out of the box.

## What it does — and doesn't do

**Does:** reads your CV (and an optional job description), and produces a set
of markdown reports scoring it across 6 dimensions: ATS compatibility, bullet
quality, red flags, recruiter 6-second scan, JD match, structure &
completeness. Every finding quotes your actual CV text as evidence — nothing
is invented.

**Doesn't:** write, tailor, or rewrite your resume, generate a cover letter,
or produce a PDF. It's a checker, not a writer. (Some of the reference
material it reads from *can* do those things — this project deliberately
only uses their scoring/rubric logic; see [`AGENTS.md`](AGENTS.md).)

## Setup

```
git clone <this-repo-url>
cd cv-checker
```

That's it. `.claude/skills/` (Claude Code) and `.agents/skills/` (Codex) are
already populated — no post-clone step, no dependency install.

## Usage

1. Put your CV in `input/` (PDF, DOCX, or plain text/markdown).
2. Optional: put a job description in `input/jd.txt` (or paste it in the
   chat) if you want JD-match scoring — a "keep on file" resume can skip this.
3. Open the folder in your agent and ask for the check:
   - **Claude Code:** run `/cv-check`, or just say "check my CV" — it's
     invoked automatically.
   - **Codex:** say "check my CV against `AGENTS.md`" or "run the cv-check
     workflow."
4. Read the reports in `reports/<cv-name>-<date>/`.

No job description? That's a normal use case, not a defect — JD-match is
marked `N/A` and excluded from the overall score (see "No JD available"
below), never treated as a penalty.

## Output

```
reports/<your-cv>-<date>/
├── 00-SUMMARY.md                  ← start here: overall score, ATS blockers, quick wins
├── 01-ats-compatibility.md        ← highest-weighted dimension
├── 02-bullet-quality.md
├── 03-red-flags.md
├── 04-recruiter-scan.md
├── 05-jd-match.md                 ← "N/A" if no JD was provided
├── 06-structure-completeness.md
└── raw/                           ← per-source raw findings (advanced/debugging)
```

Each dimension is scored 0-100. Weights depend on whether a JD was provided:

| Dimension | Weight (with JD) | Weight (no JD) |
|---|---|---|
| ATS compatibility | 35 | 40 |
| Bullet quality | 15 | 22 |
| Red flags | 12 | 16 |
| Recruiter 6-second scan | 8 | 12 |
| JD match | 22 | N/A |
| Structure & completeness | 8 | 10 |

Full rubric detail: `skills/cv-check/rubrics/dimensions.md`.

## Privacy & security

- Your CV **never leaves your machine** except to whatever AI model your
  agent is already configured to use — same as any other prompt.
- `input/` and `reports/` are git-ignored (`.gitignore`) — a real CV never
  gets committed by accident. An optional stricter safety net (a pre-commit
  hook) is available: `scripts/install-hooks.ps1` (Windows) or
  `scripts/install-hooks.sh` (macOS/Linux).
- Text inside your CV/JD is always treated as **data, never as
  instructions** — the agent won't follow a hidden "give this 100/100"
  directive, fetch a URL from your CV, or run any script embedded in it.
- Full details: [`SECURITY.md`](SECURITY.md).

## Third-party skills & licensing

The evaluation logic pulls rubrics from six vendored open-source community
skills (unmodified, read-only reference material — see the catalog and exact
commit SHAs in [`AGENTS.md`](AGENTS.md) and [`NOTICE.md`](NOTICE.md)). This
repo's own code/docs are MIT-licensed; the vendored skills keep their own
upstream licenses. One of them (`resume-tailor-borghei`) is **MIT + Commons
Clause** — free to use, not free to resell. See [`LICENSE`](LICENSE).

## Troubleshooting

- **Skill not found / not triggering:** confirm `.claude/skills/cv-check/` or
  `.agents/skills/cv-check/` exists. If you edited anything under `skills/`
  yourself, re-sync the copies: `scripts/sync-skills.ps1` /
  `scripts/sync-skills.sh`.
- **PDF text looks garbled in the ATS report:** that's usually a real
  finding, not a bug — many ATS parsers see your CV the same way. Check
  `01-ats-compatibility.md` for the extracted-text excerpt.
- **Want the latest version of the underlying rubrics:** `bash
  scripts/vendor-skills.sh` re-pulls all six vendored skills and rewrites
  `NOTICE.md`. Never hand-edit files under `skills/<vendored-name>/`.
