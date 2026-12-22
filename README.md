# agent-skills-sync

`agent-skills-sync` is a clean, shareable template and ongoing workspace for keeping personal AI agent instructions and reusable skills synchronized across multiple computers (macOS, Windows, and Linux) using Git.

## What This Repository Does

1. **Maintains one source of truth** — keeps a shared master profile (`deploy/AGENTS.md` for `~/.agents/AGENTS.md`), thin platform entry files (`deploy/Gemini.md`, `deploy/Claude.md`, `deploy/Grok.md`), and a single canonical `skills/` directory synced to `~/.agents/skills/` without duplicating files across tools.
2. **Consolidates scattered skills safely** — guides new users through an interactive first-run setup ([`project-docs/first-run-setup.md`](project-docs/first-run-setup.md)) to pick their AI platforms, decide whether to enable prompt logging, remove the showcase website if they do not need it, and safely audit, back up, merge, and consolidate scattered skills into `skills/`.
3. **Onboards new computers safely** — starts with a read-only audit ([`project-docs/new-computer-setup.md`](project-docs/new-computer-setup.md)) before backing up, merging, or installing anything, and tracks confirmed machines in [`project-docs/machines.md`](project-docs/machines.md) and [`project-docs/machine-records/`](project-docs/machine-records/README.md).
4. **Stays organized day to day** — includes a [`Tasks.md`](Tasks.md) startup checklist, cross-platform sync scripts in [`tools/`](tools/README.md), a decision log in [`decisions.md`](decisions.md), and an optional [`prompts.md`](prompts.md) development log.
5. **Stays personal-data free** — contains no personal skills, hostnames, machine records, or private prompt history, so anyone can copy it and make it their own.

## Quick Start

1. **Create your own copy** of this repository (use GitHub's template/copy workflow or clone and push to your own private repository).
2. **Just talk (or dictate) to your AI agent** — you do not need to run scripts manually. Open the repo in your AI agent and explain what you want in plain language, such as:
   - *"Walk me through `project-docs/first-run-setup.md`."*
   - *"Do an audit of this computer to see if it's up to date."*
   - *"I want to add a new skill."*
   - *"Add this skill from this web page or from this GitHub repository."*
   - Most users copying this repo for a personal vault do not need the showcase website and should delete `site/`, `docs/`, `tools/build-site.sh`, and `DESIGN.md` during setup.
3. **Onboard each computer read-only first** using [`project-docs/new-computer-setup.md`](project-docs/new-computer-setup.md) before changing any files under `~/.agents/`, `~/.gemini/`, `~/.claude/`, or `~/.grok/`.
4. **Optional manual sync** — if you prefer running the sync scripts yourself on confirmed computers, see [`tools/README.md`](tools/README.md):
   - macOS / Linux: `./tools/sync-profile.sh`
   - Windows (PowerShell): `.\tools\sync-profile.ps1`

> [!TIP]
> **Mac & Linux users seeing a PowerShell warning?** `tools/sync-profile.ps1` is included for Windows PCs. If your editor has the PowerShell extension installed (for example via Settings Sync) and displays *"Unable to find PowerShell!"*, nothing is wrong—you can safely dismiss it or disable the PowerShell extension on Mac/Linux.

## Important Split: Root `AGENTS.md` vs `deploy/`

- Root [`AGENTS.md`](AGENTS.md) is for **repository administration only** (how agents maintain this repo).
- [`deploy/AGENTS.md`](deploy/AGENTS.md) is the **deployable shared profile** intended for `~/.agents/AGENTS.md`.
- [`deploy/Gemini.md`](deploy/Gemini.md), [`deploy/Claude.md`](deploy/Claude.md), and [`deploy/Grok.md`](deploy/Grok.md) are **thin platform entry files** pointing back to `~/.agents/AGENTS.md` and `~/.agents/skills/`.

## Included Exemplar Skill

- [`skills/humanize/`](skills/humanize/SKILL.md) — revises pasted text so it reads naturally while preserving meaning, intent, tone, and structure. Included as a clean, generic example of how canonical skills are structured.

## Key Files & Folders

- [`AGENTS.md`](AGENTS.md) — repository administration instructions.
- [`Tasks.md`](Tasks.md) — startup safety checklist and active task tracker.
- [`decisions.md`](decisions.md) — dated rationale for consequential repository decisions.
- [`prompts.md`](prompts.md) — optional reverse-chronological log of program-related prompts.
- [`DESIGN.md`](DESIGN.md) — design standard for this repository's showcase website (delete or replace when copying the template).
- [`deploy/`](deploy/README.md) — deployable shared profile and platform entry files.
- [`project-docs/`](project-docs/README.md) — setup guides, onboarding checklists, and machine-record templates.
- [`skills/`](skills/README.md) — single canonical copy of reusable AI skills.
- [`tools/`](tools/README.md) — cross-platform sync scripts (`sync-profile.sh`, `sync-profile.ps1`) and site build script (`build-site.sh`).
- [`site/`](site/README.md) — standalone HTML/CSS/JS source for the showcase GitHub Pages site.
- `docs/` — generated GitHub Pages website output (built from `site/`; never edit by hand).
