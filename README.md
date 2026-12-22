# OpenCode Config

My personal OpenCode setup: global rules, CLI config, and skills.

| Path | What it is |
| --- | --- |
| `AGENTS.md` | Global rules and style |
| `opencode.jsonc` | Main config (agent, skills path, MCP servers) |
| `cli.json` | TUI config (theme, tabs, permissions) |
| `skills/` | Each folder is one skill with a `SKILL.md` |

## Install

Linux/macOS:

```sh
git clone https://github.com/aldrsze/opencode-config ~/Projects/opencode-config
```

Windows:

```sh
git clone https://github.com/aldrsze/opencode-config %USERPROFILE%\Projects\opencode-config
```

Point `skills` at the clone in `~/.config/opencode/opencode.jsonc`, or let the sync script copy everything. It copies `AGENTS.md`, `opencode.jsonc`, `cli.json`, and `skills/` into `~/.config/opencode`, and saves whatever it replaces as `<name>.bak`.

Linux:

```sh
./scripts/sync.sh
```

Windows:

```powershell
.\scripts\sync.ps1
```

```jsonc
{
  "skills": ["~/Projects/opencode-config/skills"]
}
```

`service.json` is machine-local and secret. Never commit it.

## MCP

`opencode.jsonc` connects the Cloudflare API MCP server:

```jsonc
{
  "mcp": {
    "servers": {
      "cloudflare": {
        "type": "remote",
        "url": "https://mcp.cloudflare.com/mcp"
      }
    }
  }
}
```

The URL is not secret; OAuth tokens are stored by OpenCode outside the config. After syncing, run `/mcps` in OpenCode, pick `cloudflare`, and sign in.

## Skills

Cloudflare skills are installed separately to `~/.agents/skills` (not tracked here):

```sh
npx skills add https://github.com/cloudflare/skills -g -a opencode --copy
```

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
