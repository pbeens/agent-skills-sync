# Decisions

Concise, dated record of consequential architectural, workflow, and organizational decisions for `agent-skills-sync`.

Current code, configuration, and explicit newer instructions take precedence if an entry becomes stale.

---

## 2026-12-22 — Separate `project-docs/` from generated GitHub Pages `docs/`

- **Decision**: Store general repository documentation, onboarding guides, and machine records in `project-docs/`, and reserve `docs/` strictly for generated GitHub Pages website output built from `site/`.
- **Context**: GitHub Pages publishes directly from `docs/` on the default branch. Mixing hand-edited repository docs with generated website output creates accidental overwrite risks and makes it harder for users copying the template to delete the showcase website cleanly.
- **Alternatives considered**:
  - Put general docs in `docs/` and use a separate `gh-pages` branch.
  - Omit a showcase website altogether.
- **Revisit if**: GitHub Pages publishing moves to a dedicated branch or GitHub Actions artifact deployment and `docs/` is no longer needed as a generated output folder.

## 2026-12-22 — Split root `AGENTS.md` from deployable `deploy/` profiles

- **Decision**: Keep repository administration rules in root `AGENTS.md`, and place all deployable user-profile files (`AGENTS.md`, `Gemini.md`, `Claude.md`, `Grok.md`) under `deploy/`.
- **Context**: Mixing repository maintenance instructions with global user-profile instructions causes repo-specific rules to leak into unrelated projects when deployed to `~/.agents/AGENTS.md`.
- **Alternatives considered**:
  - Maintain a single `AGENTS.md` at the root and copy it into `~/.agents/`.
- **Revisit if**: Agent runtimes adopt a single manifest that cleanly separates repository scope from global user scope in one file.

## 2026-12-22 — Canonical `~/.agents/skills/` with platform symlinks/junctions

- **Decision**: Treat `skills/` in this repository as the source of truth, sync skills to `~/.agents/skills/`, and link Claude's `~/.claude/skills/<skill>` entries to `~/.agents/skills/<skill>` rather than copying skill contents into multiple platform folders.
- **Context**: Duplicating skill directories across Gemini, Claude, Codex, and Grok causes drift and merge conflicts across machines.
- **Alternatives considered**:
  - Copy skills into each platform's own skills directory.
- **Revisit if**: A target platform stops supporting symlinks or directory junctions for skill discovery.

## 2026-12-22 — Standalone HTML/CSS/JS showcase site with opt-out teardown for template users

- **Decision**: Build the repository's public showcase website as standalone HTML/CSS/JS in `site/` (following root `DESIGN.md`) and generate `docs/` via `tools/build-site.sh`. Instruct users who copy this template to delete `site/`, `docs/`, `tools/build-site.sh`, and `DESIGN.md` during first-run setup unless they intentionally want their own website (in which case they should replace `DESIGN.md`).
- **Context**: The showcase website helps share this template publicly, but most users cloning it for a personal vault will not want a public website or another author's `DESIGN.md`.
- **Alternatives considered**:
  - Use Quarto or a Node static-site generator (adds toolchain dependencies for a simple showcase page).
  - Keep `DESIGN.md` hidden inside `site/` (deviates from the standard root placement of `DESIGN.md`).
- **Revisit if**: The showcase site grows into a multi-page documentation portal that benefits from a static-site generator.
