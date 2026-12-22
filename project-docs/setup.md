# Setup

## Clone the Repository

1. Open a terminal.
2. Clone your copy of this repository from GitHub.
3. Change into the repository directory:

```bash
git clone <your-repo-url>
cd agent-skills-sync
```

## Keep Multiple Computers Synchronized

Use Git as the single shared source of truth across macOS, Windows, and Linux:

1. Edit profiles, skills, or docs inside this repository on one computer.
2. Commit your changes locally and push to GitHub.
3. On another confirmed computer, pull the latest changes before making edits.
4. Run the platform sync script to refresh installed files under `~`.

Before syncing installed skills or profile files on any computer, read [`Tasks.md`](../Tasks.md), confirm the computer is listed in [`machines.md`](machines.md), and on a new or unconfirmed machine complete [`new-computer-setup.md`](new-computer-setup.md) first.

## User Profile Standard

Runtime profile files live in each platform's own home-directory location, while shared instructions and skills stay centralized under `~/.agents/`:

- **Shared master profile**: `~/.agents/AGENTS.md` (from `deploy/AGENTS.md`)
- **Shared canonical skills**: `~/.agents/skills/` (from `skills/`)
- **Gemini entry**: `~/.gemini/GEMINI.md` (from `deploy/Gemini.md`)
- **Claude entry**: `~/.claude/CLAUDE.md` (from `deploy/Claude.md`), with `~/.claude/skills/<skill>` linked to `~/.agents/skills/<skill>`
- **Grok adapter**: `~/.grok/rules/00-shared-agents-profile.md` (from `deploy/Grok.md`)

On macOS and Linux, run `./tools/sync-profile.sh`. On Windows, run `.\tools\sync-profile.ps1`. See [`tools/README.md`](../tools/README.md) for platform flags and options.
