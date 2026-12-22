<#
.SYNOPSIS
Sync deploy/AGENTS.md and canonical skills/ to ~/.agents/, plus optional
platform entry files and Claude skill junctions on Windows.

.EXAMPLE
.\tools\sync-profile.ps1

.EXAMPLE
.\tools\sync-profile.ps1 -Gemini -Claude -DryRun
#>
[CmdletBinding()]
param(
    [switch]$All,
    [switch]$Gemini,
    [switch]$Claude,
    [switch]$Grok,
    [switch]$DryRun
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if ($All -or (-not $Gemini -and -not $Claude -and -not $Grok)) {
    $Gemini = $true
    $Claude = $true
    $Grok = $true
}

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$HomeDir = $HOME
$SharedDir = Join-Path $HomeDir '.agents'
$SharedSkills = Join-Path $SharedDir 'skills'

function Invoke-Step {
    param(
        [string]$Description,
        [scriptblock]$Action
    )
    if ($DryRun) {
        Write-Host "[dry-run] $Description"
    } else {
        & $Action
    }
}

Invoke-Step "Ensure $SharedDir and $SharedSkills exist" {
    New-Item -ItemType Directory -Force -Path $SharedDir, $SharedSkills | Out-Null
}

$DeployAgents = Join-Path $RepoRoot 'deploy\AGENTS.md'
$DestAgents = Join-Path $SharedDir 'AGENTS.md'
Invoke-Step "Copy $DeployAgents -> $DestAgents" {
    Copy-Item -Path $DeployAgents -Destination $DestAgents -Force
}

$RepoSkills = Join-Path $RepoRoot 'skills'
if (Test-Path $RepoSkills) {
    Get-ChildItem -Path $RepoSkills -Directory | ForEach-Object {
        $SkillFile = Join-Path $_.FullName 'SKILL.md'
        if (Test-Path $SkillFile) {
            $SkillName = $_.Name
            $SharedTarget = Join-Path $SharedSkills $SkillName
            Invoke-Step "Sync skill $SkillName -> $SharedTarget" {
                New-Item -ItemType Directory -Force -Path $SharedTarget | Out-Null
                Copy-Item -Path (Join-Path $_.FullName '*') -Destination $SharedTarget -Recurse -Force
            }
        }
    }
}

$DeployGemini = Join-Path $RepoRoot 'deploy\Gemini.md'
if ($Gemini -and (Test-Path $DeployGemini)) {
    $GeminiDir = Join-Path $HomeDir '.gemini'
    $DestGemini = Join-Path $GeminiDir 'GEMINI.md'
    Invoke-Step "Copy $DeployGemini -> $DestGemini" {
        New-Item -ItemType Directory -Force -Path $GeminiDir | Out-Null
        Copy-Item -Path $DeployGemini -Destination $DestGemini -Force
    }
}

$DeployGrok = Join-Path $RepoRoot 'deploy\Grok.md'
if ($Grok -and (Test-Path $DeployGrok)) {
    $GrokRules = Join-Path $HomeDir '.grok\rules'
    $DestGrok = Join-Path $GrokRules '00-shared-agents-profile.md'
    Invoke-Step "Copy $DeployGrok -> $DestGrok" {
        New-Item -ItemType Directory -Force -Path $GrokRules | Out-Null
        Copy-Item -Path $DeployGrok -Destination $DestGrok -Force
    }
}

$DeployClaude = Join-Path $RepoRoot 'deploy\Claude.md'
if ($Claude -and (Test-Path $DeployClaude)) {
    $ClaudeDir = Join-Path $HomeDir '.claude'
    $ClaudeSkills = Join-Path $ClaudeDir 'skills'
    $DestClaude = Join-Path $ClaudeDir 'CLAUDE.md'

    Invoke-Step "Copy $DeployClaude -> $DestClaude" {
        New-Item -ItemType Directory -Force -Path $ClaudeDir, $ClaudeSkills | Out-Null
        Copy-Item -Path $DeployClaude -Destination $DestClaude -Force
    }

    if (Test-Path $SharedSkills) {
        Get-ChildItem -Path $SharedSkills -Directory | ForEach-Object {
            if ($_.Name.StartsWith('.')) { return }
            $SkillFile = Join-Path $_.FullName 'SKILL.md'
            if (-not (Test-Path $SkillFile)) { return }

            $SkillName = $_.Name
            $SharedTarget = $_.FullName
            $ClaudeLink = Join-Path $ClaudeSkills $SkillName

            if (Test-Path $ClaudeLink) {
                $Item = Get-Item -LiteralPath $ClaudeLink -Force
                $IsReparse = [bool]($Item.Attributes -band [System.IO.FileAttributes]::ReparsePoint)
                if ($IsReparse) {
                    $CurrentTarget = $Item.Target
                    if ($CurrentTarget -ne $SharedTarget) {
                        Invoke-Step "Update junction $ClaudeLink -> $SharedTarget" {
                            Remove-Item -LiteralPath $ClaudeLink -Force
                            New-Item -ItemType Junction -Path $ClaudeLink -Target $SharedTarget | Out-Null
                        }
                    }
                } else {
                    throw "Refusing to replace existing non-link Claude skill path: $ClaudeLink"
                }
            } else {
                Invoke-Step "Create junction $ClaudeLink -> $SharedTarget" {
                    New-Item -ItemType Junction -Path $ClaudeLink -Target $SharedTarget | Out-Null
                }
            }
        }
    }
}

if ($DryRun) {
    Write-Host "Dry run complete for $RepoRoot."
} else {
    Write-Host "Synced shared profile and selected platform adapters from $RepoRoot."
}
