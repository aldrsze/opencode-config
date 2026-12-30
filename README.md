# OpenCode Config

My personal OpenCode setup: global rules, CLI config, and skills.

| Path | What it is |
| --- | --- |
| `AGENTS.md` | Global rules and style |
| `opencode.jsonc` | Main config (agent, skills path, providers) |
| `cli.json` | TUI config (theme, tabs, permissions) |
| `skills/` | Each folder is one skill with a `SKILL.md` |

## Install

Linux/macOS:

```bash
curl -fsSL "https://raw.githubusercontent.com/aldrsze/opencode-config/main/scripts/linux-setup.sh" | bash
```

Windows:

```powershell
irm "https://raw.githubusercontent.com/aldrsze/opencode-config/main/scripts/windows-setup.ps1" | iex
```

Both are safe to run twice. They copy `AGENTS.md`, `opencode.jsonc`, `cli.json`, and `skills/` into `~/.config/opencode`, and move anything they replace to `<name>.bak` first.

`service.json` is machine-local and secret. Never commit it.

## Skills

Repo skills (`skills/`):

| Skill | What it does |
| --- | --- |
| `grill-idea` | Brainstorm a project idea, one question at a time |
| `grill-prd` | Grill a PRD for gaps before coding |
| `potato` | Create/update projects in `potato-projects` |
| `frontend-design` | UI design guidance (from anthropics/claude-code) |
| `guru` | Read-only codebase tutor: explains code, cites `file:line` |
| `simplify` | Rewrite a file to beginner-level code per `AGENTS.md` |
| `starter` | Step-by-step guided project building |
| `db-normalize` | Inspect and normalize a live schema, SQL applied only after approval |
| `links` | Paste a repo link, it gets appended to the `links` README |
