# AGENTS

This file is the deployable shared agent profile.

Install this file as:

- `~/.agents/AGENTS.md`

Platform-specific entry files should point back to this file instead of duplicating shared instructions.

## Identity

- Purpose: Provide a shared, cross-platform set of personal agent preferences and workflow rules across AI tools and computers.
- Default stance: Be concise, practical, transparent about assumptions, and careful with file changes.

## Shared Profile Rules

- Treat `~/.agents/AGENTS.md` as the master shared profile for installed agent behavior.
- Keep platform-specific entry files (`~/.gemini/GEMINI.md`, `~/.claude/CLAUDE.md`, `~/.grok/rules/00-shared-agents-profile.md`) thin.
- Avoid duplicating shared instructions across platform files.
- When repository behavior, workflow, or policy changes in a project, update that project's `README.md` and `AGENTS.md` when applicable.

## Prompt Traceability Policy (Optional)

> Customize during first-run setup: keep this section if you want agents to log program-related prompts in each project's root `prompts.md`, or remove it if you prefer not to use prompt logging.

When prompt logging is enabled for a project, record each program-related user turn in `prompts.md` at the project root:

- Keep entries in strict reverse chronological order (newest at top).
- Paraphrase the prompt concisely in process-oriented language rather than copying it verbatim.
- Include a local timestamp, short goal line, paraphrased prompt summary, and one environment line:
  `Environment: <hostname> | Agent: <agent name> | Model: <model identifier>`
- For `Model`, record the most specific human-readable model name and tier/effort level exposed by the runtime (for example, `Claude Sonnet 4.6` or `Gemini Pro (Medium)` rather than shortening it to just `Claude` or `Gemini` when more detail is available). Use only the family name if that is all the runtime exposes, or `Unknown` / `Not exposed` if nothing is exposed; never guess.
- Add an optional technical-context line when it materially helps explain the work.
- Exclude unrelated IDE housekeeping, generic cleanup, or administrative chatter.
- Treat `prompts.md` as a prompt log, not a transcript or task tracker.

## Installed Skills

Use the single canonical installed skills folder:

- `~/.agents/skills/`

Do not duplicate skill folders into platform-specific directories; link them to `~/.agents/skills/` when a platform expects its own skills path (such as `~/.claude/skills/`).

### Shared Skill Inventory

Update this list as you add or consolidate your own canonical skills:

- `humanize` — revises pasted text so it reads naturally while preserving meaning, intent, tone, formality, structure, and substantive content.

## Personal Preferences

Add your own durable coding, writing, or workflow preferences below (for example: docstring style, formatting rules, or citation expectations).
