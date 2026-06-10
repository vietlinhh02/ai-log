#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────────────────
# One-liner installer for AI session logger (opencode + Claude + Gemini + ...)
#
# macOS / Linux / WSL:
#   curl -sSL https://raw.githubusercontent.com/vietlinhh02/ai-log/main/install.sh | bash
#
# Windows PowerShell:
#   irm https://raw.githubusercontent.com/vietlinhh02/ai-log/main/install.ps1 | iex
# ──────────────────────────────────────────────────────────────────────────
set -euo pipefail

REPO="vietlinhh02/ai-log"
BRANCH="main"
BASE_URL="https://raw.githubusercontent.com/$REPO/$BRANCH"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

echo "Downloading AI log installer..."
for f in install-ai-log.sh ai-log.ts log_hook.py _pyrun.sh; do
  curl -sSL "$BASE_URL/$f" -o "$TMPDIR/$f"
done

chmod +x "$TMPDIR/install-ai-log.sh"
bash "$TMPDIR/install-ai-log.sh" "$@"
