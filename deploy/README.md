# Deploy

This folder contains the deployable user-profile set.

Use these files when installing or refreshing global AI agent instructions on a confirmed computer. Do not confuse this folder with the repository root [`AGENTS.md`](../AGENTS.md), which is for maintaining this repository itself.

## File Mapping

| Repository File | Installed Destination | Purpose |
| :--- | :--- | :--- |
| [`deploy/AGENTS.md`](AGENTS.md) | `~/.agents/AGENTS.md` | Shared cross-platform master profile |
| [`deploy/Gemini.md`](Gemini.md) | `~/.gemini/GEMINI.md` | Thin Gemini entry file |
| [`deploy/Claude.md`](Claude.md) | `~/.claude/CLAUDE.md` | Thin Claude Code entry file |
| [`deploy/Grok.md`](Grok.md) | `~/.grok/rules/00-shared-agents-profile.md` | Thin Grok always-on adapter |

## Rules

- Keep `deploy/AGENTS.md` as the single source of truth for shared agent behavior.
- Keep platform entry files (`Gemini.md`, `Claude.md`, `Grok.md`) thin—only add platform-specific overrides that cannot live in `deploy/AGENTS.md`.
- Claude's `CLAUDE.md` imports `~/.agents/AGENTS.md` and uses symlinks (or directory junctions on Windows) from `~/.claude/skills/` to `~/.agents/skills/` so skills are never duplicated.
- On a new or unconfirmed computer, complete the read-only onboarding steps in [`project-docs/new-computer-setup.md`](../project-docs/new-computer-setup.md) before installing these files.
- Use [`tools/sync-profile.sh`](../tools/sync-profile.sh) (macOS/Linux) or [`tools/sync-profile.ps1`](../tools/sync-profile.ps1) (Windows) to deploy updates on confirmed machines.
