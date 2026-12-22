# Tasks

This file serves two roles for `agent-skills-sync`:
1. The **startup safety checklist** before syncing profiles or skills on any computer.
2. The **active task tracker** for ongoing repository work.

## Startup Checklist (Before Any Profile Sync)

1. Read `README.md`, `AGENTS.md`, `Tasks.md`, and `decisions.md`.
2. Identify the current computer (`hostname` on macOS, Linux, or Windows; optionally `scutil --get LocalHostName` on macOS).
3. Compare the computer against `project-docs/machines.md`.
4. If the computer is not listed, stop before modifying `~/.agents/`, `~/.gemini/`, `~/.claude/`, or `~/.grok/`.
5. On a new or unconfirmed computer, follow the read-only inventory process in `project-docs/new-computer-setup.md` first.
6. Do not copy installed skills from one machine to another until the target computer is confirmed in `project-docs/machines.md` and has a record in `project-docs/machine-records/`.

## Current Focus

- Review the initialized template repository, test the showcase site in a browser (light/dark modes and mobile layout), and make the initial commit when ready.

## Next Tasks

- [ ] Review generated files and verify `docs/index.html` in a browser (light mode, dark mode, mobile layout, keyboard focus).
- [ ] Commit and push the initialized repository, then enable GitHub Pages from `docs/` on `main` if desired.
- [ ] Optional: test `tools/sync-profile.ps1 -DryRun` on a Windows machine.

## Blocked / Open Questions

- None currently.

## Recently Completed

- [x] Created root repository files (`README.md`, `AGENTS.md`, `Tasks.md`, `decisions.md`, `prompts.md`, `DESIGN.md`, `.gitignore`).
- [x] Created `deploy/` templates (`AGENTS.md`, `Gemini.md`, `Claude.md`, `Grok.md`, `README.md`).
- [x] Created `project-docs/` guides (`first-run-setup.md`, `new-computer-setup.md`, `setup.md`, `workflow.md`, `machines.md`, `machine-records/template.md`, and folder READMEs).
- [x] Bundled `skills/humanize/SKILL.md` as the generic exemplar skill and documented conventions in `skills/README.md`.
- [x] Created cross-platform tools (`tools/sync-profile.sh`, `tools/sync-profile.ps1`, `tools/build-site.sh`, `tools/README.md`).
- [x] Built the standalone showcase website in `site/` following `DESIGN.md` and generated `docs/`.
- [x] Verified shell syntax (`sh -n`), dry-run sync (`./tools/sync-profile.sh --dry-run`), and personal-data-free cleanliness.
