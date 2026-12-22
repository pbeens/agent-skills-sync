# Tools

Shared utilities for syncing profiles/skills across macOS, Linux, and Windows, plus building the showcase website into `docs/`.

## Profile Sync

Before running a sync script on any computer, check [`Tasks.md`](../Tasks.md) and confirm the computer is listed in [`project-docs/machines.md`](../project-docs/machines.md).

### macOS & Linux (`sync-profile.sh`)

```sh
# Sync shared profile, canonical skills, and all platform adapters (Gemini, Claude, Grok)
./tools/sync-profile.sh

# Preview what would change without writing files
./tools/sync-profile.sh --dry-run

# Sync only specific platforms (shared profile and ~/.agents/skills/ always sync)
./tools/sync-profile.sh --gemini --claude
```

### Windows PowerShell (`sync-profile.ps1`)

```powershell
# Sync shared profile, canonical skills, and all platform adapters (Gemini, Claude, Grok)
.\tools\sync-profile.ps1

# Preview what would change without writing files
.\tools\sync-profile.ps1 -DryRun

# Sync only specific platforms (shared profile and ~/.agents/skills/ always sync)
.\tools\sync-profile.ps1 -Gemini -Claude
```

On Windows, Claude skill links use NTFS directory junctions (`New-Item -ItemType Junction`), which work without Administrator privileges and keep `~/.agents/skills/` as the single canonical copy.

> [!TIP]
> **Using macOS or Linux and seeing *"Unable to find PowerShell!"* in your editor?**
> `sync-profile.ps1` is only for Windows PCs. If your IDE has the PowerShell extension installed (often synced automatically from a Windows machine), it may pop up a warning whenever it sees a `.ps1` file. Nothing is broken—you can safely dismiss the message or disable the PowerShell extension on macOS/Linux.

## Showcase Site Build (`build-site.sh`)

Generates the GitHub Pages output folder `docs/` from [`site/`](../site/README.md):

```sh
./tools/build-site.sh
```

> [!NOTE]
> If you copied this repository for your own personal vault and deleted the showcase website during [`project-docs/first-run-setup.md`](../project-docs/first-run-setup.md), you can delete `tools/build-site.sh` as well.
