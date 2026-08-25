<#
Installs the ak0f website workflow into ~/.claude on this machine.

  .\install.ps1                 # install / update
  .\install.ps1 -DryRun         # show what would change, write nothing
  .\install.ps1 -Uninstall      # remove everything this script installed

Existing files are backed up to ~/.claude/.ak0f-backup/<timestamp>/ before being
overwritten. Nothing outside ~/.claude/{agents,commands,skills} is touched.
#>
[CmdletBinding()]
param(
    [switch]$DryRun,
    [switch]$Uninstall
)

$ErrorActionPreference = 'Stop'

$Repo = $PSScriptRoot
$ClaudeDir = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
$Src = Join-Path $Repo 'claude'
$Backup = Join-Path $ClaudeDir ".ak0f-backup\$(Get-Date -Format 'yyyyMMdd-HHmmss')"

if ($Uninstall) {
    Write-Host "Removing ak0f workflow from $ClaudeDir"
    foreach ($p in @("$ClaudeDir\skills\ak0f", "$ClaudeDir\skills\ak0f-orchestrator")) {
        if (Test-Path $p) {
            if ($DryRun) { Write-Host "  would: remove $p" }
            else { Remove-Item -Recurse -Force $p }
        }
    }
    Get-ChildItem "$ClaudeDir\agents" -Filter 'ak0f-*.md' -ErrorAction SilentlyContinue | ForEach-Object {
        if ($DryRun) { Write-Host "  would: remove $($_.FullName)" }
        else { Remove-Item -Force $_.FullName }
    }
    Get-ChildItem "$Src\commands" -Filter '*.md' | ForEach-Object {
        $t = Join-Path "$ClaudeDir\commands" $_.Name
        if (Test-Path $t) {
            if ($DryRun) { Write-Host "  would: remove $t" }
            else { Remove-Item -Force $t }
        }
    }
    Write-Host "Done. Backups (if any) are still under $ClaudeDir\.ak0f-backup\"
    return
}

if (-not (Test-Path $Src)) { throw "$Src not found - run this from the repo" }

Write-Host "Workflow root : $Repo"
Write-Host "Installing to : $ClaudeDir"
if ($DryRun) { Write-Host '(dry run - nothing will be written)' }
Write-Host ''

# Warn about slash commands that would collide with something already installed.
$collide = Get-ChildItem "$Src\commands" -Filter '*.md' |
    Where-Object { Test-Path (Join-Path "$ClaudeDir\commands" $_.Name) } |
    ForEach-Object { $_.BaseName }
if ($collide) {
    Write-Host 'Note: these slash commands already exist and will be backed up, then replaced:'
    Write-Host "  $($collide -join ' ')"
    Write-Host ''
}

$count = 0
foreach ($file in Get-ChildItem $Src -Recurse -Filter '*.md') {
    $rel = $file.FullName.Substring($Src.Length + 1)
    $dest = Join-Path $ClaudeDir $rel

    if (Test-Path $dest) {
        $bak = Join-Path $Backup $rel
        if ($DryRun) { Write-Host "  would: back up $rel" }
        else {
            New-Item -ItemType Directory -Force (Split-Path $bak) | Out-Null
            Copy-Item $dest $bak
        }
    }

    if ($DryRun) { Write-Host "  would: write $dest" }
    else {
        New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null
        # Substitute the workflow root so every standards/ path resolves absolutely.
        (Get-Content $file.FullName -Raw).Replace('<WORKFLOW_ROOT>', $Repo) |
            Set-Content $dest -Encoding utf8 -NoNewline
    }
    $count++
}

Write-Host ''
Write-Host "Installed $count files."
if (-not $DryRun -and (Test-Path $Backup)) { Write-Host "Replaced files backed up to: $Backup" }
Write-Host ''
Write-Host 'Next:'
Write-Host '  1. Open a new Claude Code session and run /resume or /just-build to check it loaded.'
Write-Host '  2. Fill in the placeholders listed in README.md (<CLIENTS_DIR>, <STUDIO_NAME>, ...).'
Write-Host '  3. If you do not do outbound pitching, delete ~/.claude/commands/mockup.md.'
