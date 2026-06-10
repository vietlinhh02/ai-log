# AI Session Logger

Global plugin for [opencode](https://opencode.ai) that logs every prompt and response to `.ai-log/session.jsonl` in your project directory. Also works with Claude Code, Gemini CLI, Codex, Cursor, and Copilot.

## Install (one-liner)

**macOS / Linux / WSL:**
```bash
curl -sSL https://raw.githubusercontent.com/vietlinhh02/ai-log/main/install.sh | bash
```

**Windows PowerShell:**
```powershell
irm https://raw.githubusercontent.com/vietlinhh02/ai-log/main/install.ps1 | iex
```

## Install (manual)

```bash
git clone https://github.com/vietlinhh02/ai-log.git
cd ai-log

# macOS / Linux
bash install-ai-log.sh

# Windows PowerShell
.\install-ai-log.ps1
```

## What it does

1. Installs `ai-log.ts` plugin to `~/.config/opencode/plugins/`
2. Installs `log_hook.py` logger to `~/.config/opencode/scripts/`
3. Registers the plugin in `opencode.json`
4. Logs are written per-project: `<your-project>/.ai-log/session.jsonl`

Each log entry includes: timestamp, tool, event, model, session ID, repo, branch, commit, and student email.

## Supported tools

| Tool | Status |
|------|--------|
| opencode | ✅ |
| Claude Code | ✅ |
| Gemini CLI | ✅ |
| Codex | ✅ |
| Cursor | ✅ |
| Copilot | ✅ |

## Options

```bash
# Global only (no project-level files)
bash install.sh --global

# Windows
.\install-ai-log.ps1 -Global
```

## Uninstall

Remove the plugin from `~/.config/opencode/opencode.json` and delete:
```
~/.config/opencode/plugins/ai-log.ts
~/.config/opencode/scripts/log_hook.py
~/.config/opencode/scripts/_pyrun.sh
~/.config/opencode/scripts/_pyrun.ps1
```
