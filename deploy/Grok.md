# Shared user profile (always on for Grok)

Grok loads every `*.md` file under `~/.grok/rules/` for all projects.
This file wires the shared agent profile into Grok sessions.

Install this file as:

- `~/.grok/rules/00-shared-agents-profile.md`

## Mandatory profile source

At the start of meaningful work in a project, treat this file as binding:

- Shared profile: `~/.agents/AGENTS.md`
- Re-read `~/.agents/AGENTS.md` if it may have changed.
- Prefer the shared profile over conflicting ad-hoc habits.

## Shared profile summary

- Skills live under `~/.agents/skills/`.
- Update relevant `README.md` and `AGENTS.md` files when repository behavior, workflow, or policy changes.
- Follow the prompt traceability policy in `~/.agents/AGENTS.md` when enabled.

Full detail always wins from `~/.agents/AGENTS.md` when this summary is incomplete.
