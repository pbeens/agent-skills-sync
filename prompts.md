# Prompts

Reverse-chronological log of program-related prompts for `agent-skills-sync`.

> [!NOTE]
> This template repository keeps its prompt log free of personal hostnames and private data. When you copy this repository for your own vault, you can choose during first-run setup whether to keep `prompts.md` enabled and start fresh with your own entries.
>
> **Environment format**: `Environment: <hostname> | Agent: <agent name> | Model: <most specific human-readable model name and tier/effort exposed by the runtime, or Unknown / Not exposed>`

---

## 2026-12-22 10:04 EST - Clarify model specificity in prompt-logging instructions

- **Goal**: Prevent agents from truncating the logged model to just a family name (e.g., `Gemini`) when a more specific model name and tier/effort level are exposed by the runtime.
- **Prompt Summary**: Clarify the prompt-logging rules across `AGENTS.md`, `deploy/AGENTS.md`, and `prompts.md` so agents record the most specific human-readable model name and variant/tier exposed by the runtime instead of shortening it to a broad family name.
- **Environment**: `template-host` | Agent: `Antigravity` | Model: `Gemini Neon(Medium)`
- **Technical Context**: Agents can only log the granularity exposed by their runtime/UI; explicit wording prevents unnecessary truncation while keeping the no-guessing fallback (`Unknown` / `Not exposed`).

## 2026-12-22 09:47 EST - Recommend plain-language agent workflow and add friendly PowerShell note

- **Goal**: Update the showcase website and repository documentation to recommend conversational/dictated agent usage over manual script execution, and add a friendly note explaining the macOS/Linux PowerShell IDE extension warning.
- **Prompt Summary**: Address the "Unable to find PowerShell!" IDE warning in a friendly way for Mac/Linux users, and update the Getting Started / Quick Start guidance so users know they do not have to run scripts manually—they can simply ask or dictate to their AI agent (for example, auditing the computer, adding a new skill, or importing a skill from a web page or GitHub repo).
- **Environment**: `template-host` | Agent: `Antigravity` | Model: `Not exposed`
- **Technical Context**: Updated `site/index.html`, `README.md`, `tools/README.md`, and `project-docs/workflow.md`, then rebuilt `docs/` via `tools/build-site.sh`.

## 2026-12-22 09:41 EST - Initialize agent-skills-sync template repository

- **Goal**: Create the initial `agent-skills-sync` template repository structure, documentation, deployable profiles, cross-platform sync tools, `humanize` exemplar skill, and standalone GitHub Pages showcase site.
- **Prompt Summary**: Initialize `agent-skills-sync` as a clean, shareable, personal-data-free template for synchronizing AI agent instructions and reusable skills across macOS, Windows, and Linux using Git, using `agent-vault` as a read-only structural reference, bundling `humanize` as an exemplar skill, adding root `decisions.md`, and building a standalone GitHub Pages site in `docs/` following `DESIGN.md` with clear teardown instructions for template users.
- **Environment**: `template-host` | Agent: `Antigravity` | Model: `Not exposed`
- **Technical Context**: Used the AgenticProjectInitializer master prompt; separated general docs into `project-docs/` so `docs/` stays reserved for generated GitHub Pages output.
