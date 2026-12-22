# Site Source

This folder contains the standalone HTML, CSS, and JavaScript source for the `agent-skills-sync` GitHub Pages showcase website.

## Design Standard & Build

- Visual tokens, typography, layout, and theme-switching behavior follow root [`DESIGN.md`](../DESIGN.md) (Peter Beens Website Standard).
- Build the generated GitHub Pages output in `docs/` from the repository root:

```sh
./tools/build-site.sh
```

- Never edit files in `docs/` by hand—always edit `site/` and rebuild.

## If You Copied This Template

Most users copying `agent-skills-sync` for a personal AI agent vault do not need a public website.

- **To remove the website**: delete `site/`, `docs/`, `tools/build-site.sh`, and root `DESIGN.md` (see [`project-docs/first-run-setup.md`](../project-docs/first-run-setup.md)).
- **To build your own website**: replace root `DESIGN.md` with your own design standard (or remove it), update `site/`, and run `./tools/build-site.sh`.
