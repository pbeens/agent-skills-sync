# AGENTS

This file contains repository administration instructions for `agent-skills-sync`.

Use it to maintain this repository itself. The deployable user-profile files live under `deploy/` and must not be confused with this file.

## Purpose & Scope

- **Purpose**: Provide a clean, shareable, personal-data-free template and ongoing workspace for synchronizing personal AI agent instructions and reusable skills across macOS, Windows, and Linux computers via Git.
- **Scope**: Repository documentation, deployable user-profile templates (`deploy/`), canonical reusable skills (`skills/`), cross-platform sync utilities (`tools/`), and the standalone GitHub Pages showcase site (`site/` -> `docs/`).
- **Expected deliverables**:
  - Maintainable deployable profile set (`deploy/AGENTS.md`, `deploy/Gemini.md`, `deploy/Claude.md`, `deploy/Grok.md`).
  - Interactive first-run setup and read-only new-computer onboarding guides (`project-docs/`).
  - Cross-platform sync scripts for macOS/Linux and Windows (`tools/`).
  - Canonical reusable skills under `skills/` (starting with `skills/humanize/`).
  - Standalone HTML/CSS/JS showcase website built from `site/` into `docs/`.

## Folder Map

- `deploy/` — Deployable shared profile (`AGENTS.md`) and thin platform entry files (`Gemini.md`, `Claude.md`, `Grok.md`).
- `project-docs/` — General repository documentation, setup guides, onboarding checklists, and machine registry templates.
- `skills/` — Single canonical copy of reusable agent skills (`<skill-name>/SKILL.md`).
- `tools/` — Shared cross-platform sync utilities (`sync-profile.sh`, `sync-profile.ps1`) and site build helper (`build-site.sh`).
- `site/` — Standalone HTML/CSS/JS source files for the showcase GitHub Pages website (governed by `DESIGN.md`).
- `docs/` — Generated GitHub Pages output built from `site/`. Never edit `docs/` by hand.

## Rules for Agents

- Keep this file concise and durable; do not turn `AGENTS.md` into a session log, task dump, or changelog.
- Read `AGENTS.md` first, then `Tasks.md` before starting active work or syncing installed profiles.
- Store active plans, next actions, and open questions in `Tasks.md`. Before non-trivial implementation work, write a concise plan in `Tasks.md` and ask for user approval before substantial, risky, or structurally significant changes.
- Consult `decisions.md` before making consequential architectural, workflow, or organizational changes, and record new durable decisions there.
- Record program-related user prompts in root `prompts.md` in strict reverse chronological order (newest at top) with local timestamp, short goal, paraphrased prompt summary, environment line (`Environment: <hostname> | Agent: <agent name> | Model: <model identifier>` — using the most specific human-readable model name and tier/effort exposed by the runtime rather than shortening to the family name when more detail is available, or `Unknown`/`Not exposed` without guessing), and optional technical context. Keep this public template free of personal hostnames. Do not log unrelated administrative chatter or copy prompts verbatim unless asked.
- Keep this repository free of personal data: never commit personal hostnames, private machine records, personal skills, or private prompt history to the shared template.
- Never replace or modify installed user-profile files (`~/.agents/`, `~/.gemini/`, `~/.claude/`, `~/.grok/`) on a new or unconfirmed computer without completing the read-only onboarding process in `project-docs/new-computer-setup.md`.
- Ask before making major structural changes (adding/removing top-level folders, changing the deploy split, or altering sync behavior).

## Deploy Split

- Root `AGENTS.md` is for repository administration only.
- `deploy/AGENTS.md` -> `~/.agents/AGENTS.md` (shared cross-platform profile).
- `deploy/Gemini.md` -> `~/.gemini/GEMINI.md` (thin Gemini entry).
- `deploy/Claude.md` -> `~/.claude/CLAUDE.md` (thin Claude entry importing `~/.agents/AGENTS.md`; Claude skills linked from `~/.claude/skills/` to `~/.agents/skills/`).
- `deploy/Grok.md` -> `~/.grok/rules/00-shared-agents-profile.md` (thin Grok always-on adapter).

## Conventions

- **Naming**: Use lowercase kebab-case for folders and Markdown files (e.g., `new-computer-setup.md`, `machine-records/`). Preserve `AGENTS.md`, `README.md`, `Tasks.md`, `DESIGN.md`, and platform entry filenames (`Claude.md`, `Gemini.md`, `Grok.md`).
- **Scripts**: Put shared utilities in `tools/`, never in the repository root.
- **Reusable workflows**: Put reusable agent skills in `skills/<skill-name>/SKILL.md`.
- **Outputs**: Generated website output goes in `docs/` via `tools/build-site.sh`; never edit `docs/` manually.
- **Documentation & linking**: Every organizational folder must have a `README.md`. When creating, moving, or updating docs or structure, update the nearest `README.md`, root `README.md`, and `AGENTS.md` in the same change so no orphan documents remain.
- **Website design**: Follow root `DESIGN.md` when editing `site/`. Document intentional site-specific deviations in `DESIGN.local.md`. Ensure `project-docs/first-run-setup.md` instructs users who copy this repo to delete `site/`, `docs/`, `tools/build-site.sh`, and `DESIGN.md` (unless they intentionally want a site, in which case they should replace `DESIGN.md` with their own design standard).

## Task & Checklist Handling

- Keep active tasks and startup guardrails in `Tasks.md`, never inline inside core deliverables.
- Update `Tasks.md` after completing and verifying a task so the next session can resume cleanly.

## Skill Opportunity Detection

- Notice recurring multi-step workflows (such as auditing installed profiles, consolidating scattered skills, or onboarding new computers).
- When a pattern repeats and would benefit from a focused, reusable workflow, propose adding a new skill under `skills/` (with clear trigger conditions, inputs/outputs, safety checks, and verification steps) rather than bloating `AGENTS.md`.

> [!NOTE]
> This project was initialized using the agentic master prompt provided by [AgenticProjectInitializer](https://github.com/pbeens/AgenticProjectInitializer/blob/main/master-prompt.md).
