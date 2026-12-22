# Skills

This folder is the single canonical source of truth for reusable AI agent skills in this repository.

## How Canonical Skills Work

- Each skill lives in its own lowercase kebab-case folder with a `SKILL.md` file:
  `skills/<skill-name>/SKILL.md`
- Optional supporting subfolders inside a skill include `scripts/`, `references/`, `assets/`, `prompts/`, or `examples/`.
- Sync tools copy skills from `skills/` into `~/.agents/skills/` and link platform skill directories (such as `~/.claude/skills/`) back to `~/.agents/skills/` instead of duplicating files.
- Keep `deploy/AGENTS.md` and this `README.md` updated whenever you add, rename, or remove a canonical skill.

## Included Exemplar Skill

- [`humanize/`](humanize/SKILL.md) — revises pasted text so it reads naturally while preserving meaning, intent, tone, formality, structure, and substantive content.

## Adding Your Own Skills

1. During first-run setup ([`project-docs/first-run-setup.md`](../project-docs/first-run-setup.md)), audit any existing skills scattered across `~/.agents/skills/`, `~/.claude/skills/`, `~/.gemini/skills/`, or other folders.
2. Back up existing files before moving or merging anything.
3. Consolidate approved skills into `skills/<skill-name>/SKILL.md` here, then sync them to `~/.agents/skills/`.
