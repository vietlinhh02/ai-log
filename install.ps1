# ──────────────────────────────────────────────────────────────────────────
# One-liner installer for AI session logger (Windows PowerShell)
#
# Usage:
#   irm https://raw.githubusercontent.com/vietlinhh02/ai-log/main/install.ps1 | iex
# ──────────────────────────────────────────────────────────────────────────

$ErrorActionPreference = "Stop"
$Repo = "vietlinhh02/ai-log"
$Branch = "main"
$BaseUrl = "https://raw.githubusercontent.com/$Repo/$Branch"

$TmpDir = Join-Path $env:TEMP "ai-log-install-$(Get-Random)"
New-Item -ItemType Directory -Path $TmpDir -Force | Out-Null

Write-Host "Downloading AI log installer..." -ForegroundColor Cyan
$files = @("install-ai-log.ps1", "ai-log.ts", "log_hook.py", "_pyrun.ps1", "_pyrun.sh")
foreach ($f in $files) {
    Invoke-WebRequest -Uri "$BaseUrl/$f" -OutFile (Join-Path $TmpDir $f) -UseBasicParsing
}

& (Join-Path $TmpDir "install-ai-log.ps1") @args

Remove-Item -Recurse -Force $TmpDir -ErrorAction SilentlyContinue
