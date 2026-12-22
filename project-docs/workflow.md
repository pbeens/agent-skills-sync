# Workflow

The easiest way to work with this repository is **conversationally**—type or dictate what you want to your AI agent instead of running scripts by hand.

## Recommended: Just Ask Your Agent

Open this repository in your AI tool and say what you want in plain language, for example:

- *"Do an audit of this computer to see if it's up to date."*
- *"I want to add a new skill."*
- *"Add this skill from this web page or from this GitHub repository."*
- *"Pull the latest changes and sync my profiles and skills on this computer."*

Your agent will follow `AGENTS.md` and `Tasks.md`, check that the computer is confirmed in [`machines.md`](machines.md), and run the right sync script for your OS.

## Under the Hood (Manual Steps)

If you prefer to run the steps yourself:

1. **Pull** the latest changes from Git before editing.
2. **Check `Tasks.md`** to confirm the current computer is registered in [`machines.md`](machines.md).
3. **Edit** canonical files inside this repository (`deploy/`, `skills/`, or `project-docs/`), rather than editing installed files under `~` directly.
4. **Sync** to your local home directory using [`tools/sync-profile.sh`](../tools/sync-profile.sh) (macOS/Linux) or [`tools/sync-profile.ps1`](../tools/sync-profile.ps1) (Windows).
5. **Commit and push** your changes so your other computers can pull and sync the same update.

## Rules of Thumb

- Keep one canonical copy of each skill under `skills/` and sync it to `~/.agents/skills/`.
- Keep platform files (`deploy/Gemini.md`, `deploy/Claude.md`, `deploy/Grok.md`) thin so shared rules never diverge.
- Update `README.md`, `AGENTS.md`, and the nearest folder `README.md` when structure or workflow changes.
- Record consequential architectural or workflow changes in [`decisions.md`](../decisions.md).
