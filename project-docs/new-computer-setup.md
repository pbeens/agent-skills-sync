# New Computer Setup

Use this 4-phase process before changing any installed profile files on a new or unconfirmed computer.

## Phase 1: Read-Only Inventory

1. Identify the computer:
   - macOS / Linux / Windows: `hostname`
   - macOS friendly name (optional): `scutil --get LocalHostName`
2. Check whether the machine already appears in [`machines.md`](machines.md).
3. Create a machine record in [`machine-records/`](machine-records/README.md) using [`machine-records/template.md`](machine-records/template.md).
4. Inspect existing profile locations in **read-only mode**:
   - `~/.agents/` (`AGENTS.md`, `skills/`)
   - `~/.gemini/` (`GEMINI.md`, `skills/`)
   - `~/.claude/` (`CLAUDE.md`, `skills/`)
   - `~/.grok/rules/` (`00-shared-agents-profile.md` or other rules)
5. Record what exists, what appears active, and any local skills that are not yet in this repository.
6. Explicitly confirm that **no installed profile files were modified** during Phase 1.

## Phase 2: Review

1. Compare the inventory against [`deploy/AGENTS.md`](../deploy/AGENTS.md), the platform entry files in [`deploy/`](../deploy/README.md), and [`skills/`](../skills/README.md).
2. Classify each existing local file or skill as **keep**, **merge**, **discard**, or **unknown**.
3. Review and approve the merge plan before changing any installed files.

## Phase 3: Backup and Install

1. Create backups of all existing installed profile files and skill folders before modifying them.
2. Apply only the approved merges (if any local skills belong in this repository, add them to `skills/` first and commit).
3. Register the computer in [`machines.md`](machines.md).
4. Run the sync script from the repository root for the platforms used on this machine:
   - macOS / Linux: `./tools/sync-profile.sh`
   - Windows (PowerShell): `.\tools\sync-profile.ps1`

## Phase 4: Verify

1. Confirm `~/.agents/AGENTS.md` matches `deploy/AGENTS.md`.
2. Confirm selected platform entry files (`~/.gemini/GEMINI.md`, `~/.claude/CLAUDE.md`, `~/.grok/rules/00-shared-agents-profile.md`) are installed and point back to `~/.agents/AGENTS.md`.
3. Confirm canonical skills exist under `~/.agents/skills/<skill-name>/SKILL.md`.
4. If Claude is enabled, confirm each entry under `~/.claude/skills/` links to `~/.agents/skills/<skill-name>` and contains a readable `SKILL.md`.
5. If Grok is enabled, verify rule discovery (for example, `grok inspect` when installed).
6. Update the machine record under `project-docs/machine-records/` with the final verified status.
