# Claude

This file is the deployable Claude entry file.

Install this file as:

- `~/.claude/CLAUDE.md`

## Runtime Mapping

@~/.agents/AGENTS.md

Shared skills are linked under `~/.claude/skills/`, pointing to the canonical copies under `~/.agents/skills/`. Run the repository sync tool (`tools/sync-profile.sh` on macOS/Linux or `tools/sync-profile.ps1` on Windows) to create or refresh those links.

## Claude Overrides

- Keep this file thin.
- Add Claude-specific instructions here only when they cannot live in `~/.agents/AGENTS.md`.
