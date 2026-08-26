<#
Installs the repo's git hooks (scripts/hooks/) as the active hooks path.
Optional but recommended — adds a pre-commit safety net against accidentally
committing a real CV, job description, or personal data.
#>
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root
git config core.hooksPath scripts/hooks
Write-Host "Installed: core.hooksPath -> scripts/hooks"
