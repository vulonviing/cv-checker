<#
Copies the canonical skills/ directory into .claude/skills and .agents/skills so
Claude Code and Codex both see the same skill files. This project commits real
copies (not symlinks/junctions) so a fresh `git clone` works with zero setup —
run this script only after you've edited something under skills/ and want the
two agent-facing copies refreshed to match.
#>
$root = Split-Path -Parent $PSScriptRoot
$canonical = Join-Path $root "skills"

function Sync-Copy($target) {
    if (Test-Path $target) {
        Remove-Item -Recurse -Force $target
    }
    Copy-Item -Recurse -Force $canonical $target
    Write-Host "Synced: $target"
}

Sync-Copy (Join-Path $root ".claude\skills")
Sync-Copy (Join-Path $root ".agents\skills")

Write-Host "`nDone. Canonical skills live in: $canonical"
