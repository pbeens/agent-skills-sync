# Machine Record: `<hostname>`

- **Hostname**: `<hostname>`
- **Friendly Name**: `<optional, e.g. LocalHostName>`
- **OS**: `<macOS / Windows / Linux + version>`
- **Status**: `Pending` | `Confirmed`
- **Last Verified**: `YYYY-MM-DD`
- **Platforms Enabled**: `Shared`, `Gemini`, `Claude`, `Grok` *(keep only what applies)*

## Phase 1: Read-Only Inventory

- `~/.agents/AGENTS.md`: `<present / missing / notes>`
- `~/.agents/skills/`: `<list existing skills or none>`
- `~/.gemini/GEMINI.md`: `<present / missing / notes>`
- `~/.claude/CLAUDE.md`: `<present / missing / notes>`
- `~/.claude/skills/`: `<symlinks / local copies / none>`
- `~/.grok/rules/`: `<present / missing / notes>`
- **No installed files were modified during Phase 1**: `[ ] Confirmed`

## Merge & Backup Notes

- **Backup location**: `<path to backup folder>`
- **Decisions**: `<keep / merge / discard notes>`

## Phase 4: Verification

- [ ] `~/.agents/AGENTS.md` matches `deploy/AGENTS.md`
- [ ] Selected platform entry files installed and pointing to `~/.agents/AGENTS.md`
- [ ] Canonical skills synced to `~/.agents/skills/`
- [ ] Claude skill links point to `~/.agents/skills/` (if Claude enabled)
- [ ] Machine added to `project-docs/machines.md`
