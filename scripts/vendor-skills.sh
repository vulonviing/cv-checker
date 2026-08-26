#!/usr/bin/env bash
# Vendors upstream resume/ATS skills into skills/. Idempotent: re-run to update.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$ROOT/vendor_tmp"
SKILLS="$ROOT/skills"
NOTICE="$ROOT/NOTICE.md"

mkdir -p "$TMP" "$SKILLS"

clone_sparse() {
  local repo="$1" dir="$2" shift_paths=("${@:3}")
  rm -rf "$TMP/$dir"
  git clone --quiet --filter=blob:none --no-checkout "https://github.com/$repo.git" "$TMP/$dir"
  (
    cd "$TMP/$dir"
    git sparse-checkout init --cone
    git sparse-checkout set "${shift_paths[@]}"
    git checkout --quiet HEAD
  )
}

sha_of() {
  (cd "$TMP/$1" && git rev-parse HEAD)
}

echo "# NOTICE" > "$NOTICE"
echo "" >> "$NOTICE"
echo "This project vendors (copies, unmodified) skill definitions from third-party open-source repositories." >> "$NOTICE"
echo "Each entry below records the exact upstream commit vendored, for traceability and updates." >> "$NOTICE"
echo "" >> "$NOTICE"

record_notice() {
  local name="$1" repo="$2" sha="$3" license="$4" path="$5"
  {
    echo "## $name"
    echo "- Source: https://github.com/$repo"
    echo "- Vendored path: $path"
    echo "- Commit: $sha"
    echo "- License: $license"
    echo ""
  } >> "$NOTICE"
}

# 1. resume-craft (ravsau/resume-craft) -- SKILL.md at repo root
clone_sparse "ravsau/resume-craft" "resume-craft" "SKILL.md" "scripts"
rm -rf "$SKILLS/resume-craft"
mkdir -p "$SKILLS/resume-craft"
cp -r "$TMP/resume-craft/SKILL.md" "$SKILLS/resume-craft/"
[ -d "$TMP/resume-craft/scripts" ] && cp -r "$TMP/resume-craft/scripts" "$SKILLS/resume-craft/"
record_notice "resume-craft" "ravsau/resume-craft" "$(sha_of resume-craft)" "See upstream repo" "skills/resume-craft/"

# 2. resume-tailor-plugin (olegvg/resume-tailor-plugin) -- skills/resume-tailor/**
clone_sparse "olegvg/resume-tailor-plugin" "resume-tailor-plugin" "skills/resume-tailor"
rm -rf "$SKILLS/resume-tailor-plugin"
mkdir -p "$SKILLS/resume-tailor-plugin"
cp -r "$TMP/resume-tailor-plugin/skills/resume-tailor/." "$SKILLS/resume-tailor-plugin/"
record_notice "resume-tailor-plugin" "olegvg/resume-tailor-plugin" "$(sha_of resume-tailor-plugin)" "See upstream repo" "skills/resume-tailor-plugin/"

# 3. resume-tailoring (varunr89/resume-tailoring-skill) -- SKILL.md + root-level deps flattened in
clone_sparse "varunr89/resume-tailoring-skill" "resume-tailoring" \
  "skills/resume-tailoring" "research-prompts.md" "matching-strategies.md" \
  "branching-questions.md" "multi-job-workflow.md" "docs/schemas"
rm -rf "$SKILLS/resume-tailoring"
mkdir -p "$SKILLS/resume-tailoring/schemas"
cp -r "$TMP/resume-tailoring/skills/resume-tailoring/." "$SKILLS/resume-tailoring/"
# Flatten the root-level dependency files next to SKILL.md (this is what SKILL.md's bare-name refs expect)
for f in research-prompts.md matching-strategies.md branching-questions.md multi-job-workflow.md; do
  cp "$TMP/resume-tailoring/$f" "$SKILLS/resume-tailoring/$f"
done
[ -d "$TMP/resume-tailoring/docs/schemas" ] && cp -r "$TMP/resume-tailoring/docs/schemas/." "$SKILLS/resume-tailoring/schemas/"
record_notice "resume-tailoring" "varunr89/resume-tailoring-skill" "$(sha_of resume-tailoring)" "See upstream repo (LICENSE present)" "skills/resume-tailoring/ (SKILL.md + flattened root deps: research-prompts.md, matching-strategies.md, branching-questions.md, multi-job-workflow.md)"

# 4. resume-tailor-borghei (borghei/Claude-Skills) -- personal-productivity/resume-tailor/**
clone_sparse "borghei/Claude-Skills" "resume-tailor-borghei" "personal-productivity/resume-tailor"
rm -rf "$SKILLS/resume-tailor-borghei"
mkdir -p "$SKILLS/resume-tailor-borghei"
cp -r "$TMP/resume-tailor-borghei/personal-productivity/resume-tailor/." "$SKILLS/resume-tailor-borghei/"
record_notice "resume-tailor-borghei" "borghei/Claude-Skills" "$(sha_of resume-tailor-borghei)" "MIT + Commons Clause (see upstream LICENSE) -- Commons Clause restricts SELLING this skill; internal/personal use for this project is fine." "skills/resume-tailor-borghei/"

# 5. resume-builder (dabydat/resume-builder-skill) -- skill/** (SKILL.md + references, no binaries/examples)
clone_sparse "dabydat/resume-builder-skill" "resume-builder" "skill"
rm -rf "$SKILLS/resume-builder"
mkdir -p "$SKILLS/resume-builder"
cp -r "$TMP/resume-builder/skill/." "$SKILLS/resume-builder/"
record_notice "resume-builder" "dabydat/resume-builder-skill" "$(sha_of resume-builder)" "See upstream repo LICENSE" "skills/resume-builder/ (skill/ subtree only; binary .skill and .docx examples excluded)"

# 6. ats-resume-tailor (yassinedhaya/CV-Maker-Local) -- .agents/skills/** only, never backend/frontend
clone_sparse "yassinedhaya/CV-Maker-Local" "ats-resume-tailor" ".agents/skills"
rm -rf "$SKILLS/ats-resume-tailor"
mkdir -p "$SKILLS/ats-resume-tailor"
cp -r "$TMP/ats-resume-tailor/.agents/skills/resume-tailor/." "$SKILLS/ats-resume-tailor/"
mkdir -p "$SKILLS/ats-resume-tailor/references/resume-writing" "$SKILLS/ats-resume-tailor/references/resumx"
if [ -d "$TMP/ats-resume-tailor/.agents/skills/resume-writing" ]; then
  cp -r "$TMP/ats-resume-tailor/.agents/skills/resume-writing/." "$SKILLS/ats-resume-tailor/references/resume-writing/"
fi
if [ -d "$TMP/ats-resume-tailor/.agents/skills/resumx" ]; then
  cp -r "$TMP/ats-resume-tailor/.agents/skills/resumx/." "$SKILLS/ats-resume-tailor/references/resumx/"
fi
record_notice "ats-resume-tailor" "yassinedhaya/CV-Maker-Local" "$(sha_of ats-resume-tailor)" "See upstream repo" "skills/ats-resume-tailor/ (.agents/skills/resume-tailor as primary + resume-writing, resumx as references/; app code (backend/frontend/chrome-extension) excluded)"

# bullet-quality canonical substitute note
{
  echo "## cv-writing-guide (substitution)"
  echo "- No standalone repo found for 'cv-writing-guide' under this name."
  echo "- Canonical bullet-quality rubric instead sourced from dabydat/resume-builder-skill's references/bullet-writing-guide.md (see resume-builder entry above)."
  echo ""
} >> "$NOTICE"

rm -rf "$TMP"
echo "Vendoring complete."
