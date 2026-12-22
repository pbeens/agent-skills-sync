# First-Run Setup

Use this guide when you first copy `agent-skills-sync` to create your own personal agent vault.

You can run through this manually or ask your AI agent: *"Walk me through `project-docs/first-run-setup.md` step by step."*

## Step 1: Choose Your AI Platforms

Decide which AI platforms you actually use on your computers:

- **Shared / Codex / Antigravity / generic agents** -> `deploy/AGENTS.md` (`~/.agents/AGENTS.md`)
- **Gemini** -> `deploy/Gemini.md` (`~/.gemini/GEMINI.md`)
- **Claude Code** -> `deploy/Claude.md` (`~/.claude/CLAUDE.md` + skill links under `~/.claude/skills/`)
- **Grok** -> `deploy/Grok.md` (`~/.grok/rules/00-shared-agents-profile.md`)

You can keep unused files in `deploy/` for later or remove the ones you do not plan to use.

## Step 2: Decide on Prompt Logging

Decide whether you want `prompts.md` tracking enabled:

- **Keep prompt logging**: Clear the starter entry in root `prompts.md` (or keep it as an example) and leave the Prompt Traceability section in `deploy/AGENTS.md`.
- **Disable prompt logging**: Delete root `prompts.md`, remove prompt-log references from root `AGENTS.md` and `deploy/AGENTS.md` (and `deploy/Grok.md` if used), and record that choice in `decisions.md`.

## Step 3: Remove or Replace the Showcase Website and `DESIGN.md`

This template includes a standalone GitHub Pages showcase website (`site/`, generated `docs/`, `tools/build-site.sh`) and its author's design standard (`DESIGN.md`).

Most users copying this repository for a personal agent vault **will not need a website**.

- **Recommended for most users (no website)**:
  1. Delete `site/`, `docs/`, `tools/build-site.sh`, and root `DESIGN.md`.
  2. Remove website references from `README.md`, `AGENTS.md`, and `tools/README.md`.
  3. Make sure GitHub Pages is turned off in your copied repository's settings.
- **If you do want your own website**:
  1. Replace root `DESIGN.md` with your own design standard (or delete it if you prefer a different design approach).
  2. Edit `site/index.html`, `site/assets/css/site.css`, and `site/assets/js/theme.js` for your own project.
  3. Run `./tools/build-site.sh` to regenerate `docs/`.

## Step 4: Audit and Consolidate Scattered Skills Safely

If you already have skills or instruction files scattered across multiple tools on this computer (for example `~/.agents/skills/`, `~/.claude/skills/`, `~/.gemini/skills/`, `~/.codex/skills/`, or custom folders):

1. **Inventory first (read-only)**: List every existing profile file and skill folder across your home directory without modifying anything.
2. **Back up everything**: Copy existing profile files and skill directories to a timestamped backup folder outside the repo before making changes.
3. **Compare and classify**: Mark each existing skill or rule as **keep**, **merge**, **discard**, or **review**. Watch for duplicate skills with slightly different versions.
4. **Consolidate into `skills/`**: Place the single approved canonical version of each skill under `skills/<skill-name>/SKILL.md` in this repository. Decide whether to keep or remove the bundled `skills/humanize/` exemplar.
5. **Update inventories**: List your canonical skills in `skills/README.md` and `deploy/AGENTS.md`.

## Step 5: Onboard and Confirm Your First Computer

1. Complete [`new-computer-setup.md`](new-computer-setup.md) for this machine.
2. Add this computer to [`machines.md`](machines.md) and save its record under [`machine-records/`](machine-records/README.md).
3. Run the sync script for your OS:
   - macOS / Linux: `./tools/sync-profile.sh`
   - Windows (PowerShell): `.\tools\sync-profile.ps1`
4. Commit your customized vault to your own private Git repository.
