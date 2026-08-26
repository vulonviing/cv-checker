#!/usr/bin/env bash
# Installs the repo's git hooks (scripts/hooks/) as the active hooks path.
# Optional but recommended — adds a pre-commit safety net against accidentally
# committing a real CV, job description, or personal data.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
git config core.hooksPath scripts/hooks
chmod +x scripts/hooks/pre-commit
echo "Installed: core.hooksPath -> scripts/hooks"
