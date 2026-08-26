# No-JD mode

Triggered whenever the user provides a CV without a job description and does
not intend to supply one (e.g., "just check my CV", "general review", no JD
pasted and none found in `input/`). This is a normal, common use case — not a
degraded one. Treat it as **general-fit evaluation**, not as a version of the
JD-match workflow with missing data.

## What changes

1. **`05-jd-match.md` is still created**, but its body is:
   ```
   Status: N/A — no job description provided.

   This report evaluates JD-requirement match, which needs a target job
   description to compute. If you share a job posting or role description,
   this report will be regenerated with a requirement-by-requirement table.

   What would normally be measured here: keyword coverage against the JD,
   a requirement -> evidence table, and a transferable-vs-missing gap list.
   ```
2. **Weights re-normalize to 100 across the remaining 5 dimensions** (JD match's
   22 points are redistributed, not simply dropped) — use the "no JD" column in
   `dimensions.md`'s weight table directly; don't recompute it live.
3. **Never penalize for "missing keywords"** in this mode — there is no target
   keyword set to be missing against. Instead, in `01-ats-compatibility.md`'s
   keyword-placement sub-check, evaluate keyword *self-consistency* only
   (e.g., a skill listed in Skills but never mentioned in Experience is still
   a valid finding — that's an internal consistency issue, not a JD gap).
4. **Infer the candidate's apparent target role/seniority from the CV itself**
   (most recent title, stated summary/objective if present) and note this
   inference explicitly at the top of the summary, e.g. "Evaluated as a
   general fit for: Senior Backend Engineer roles (inferred from most recent
   title — confirm this matches your target)." Do not silently assume a role
   the CV doesn't support.
5. **`00-SUMMARY.md` opens with a one-line mode notice**: "No job description
   was provided — this is a general CV evaluation. JD-match scoring is
   excluded; see `05-jd-match.md`."

## What does not change

ATS compatibility, bullet quality, red flags, recruiter scan, and structure
are evaluated identically whether or not a JD is present — these are
role-agnostic quality checks, not JD-comparison checks.
