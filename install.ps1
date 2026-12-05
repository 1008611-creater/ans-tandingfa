<#
.SYNOPSIS
  ANS PeakFirst (ANS 探顶法 V3.2) — Safe Windows PowerShell Skill Installer.
.DESCRIPTION
  Installs skills/ans-peakfirst into Claude Code, Antigravity, Codex CLI, Agent Skills (~/.agents),
  and/or Cursor under $HOME.
  - Defaults to safe standalone copy (immune to deleting this cloned folder later).
  - -All auto-detects existing tool config folders so it never pollutes $HOME with unused dot-folders.
  - -Link opts into Directory Junctions (with automatic copy fallback) and deletes junctions safely
    via [System.IO.Directory]::Delete() so target repo files are never touched during reinstall/uninstall.
.EXAMPLE
  .\install.ps1 -All
.EXAMPLE
  .\install.ps1 -Claude -Agents -DryRun
.EXAMPLE
  .\install.ps1 -ForceAll -Link
#>
[CmdletBinding()]
param(
  [switch]$Claude,
  [switch]$Antigravity,
  [switch]$Codex,
  [switch]$Agents,
  [switch]$Cursor,
  [switch]$All,
  [switch]$ForceAll,
  [switch]$Copy,
  [switch]$Link,
  [switch]$DryRun,
  [switch]$Uninstall
)

$ErrorActionPreference = "Stop"

$SkillName = "ans-peakfirst"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SourceDir = Join-Path $ScriptDir "skills\$SkillName"

# Default is safe copy; -Link opts into Directory Junction
$UseLink = [bool]$Link
if ($Copy) {
  $UseLink = $false
}

if ($ForceAll) {
  $Claude = $true
  $Antigravity = $true
  $Codex = $true
  $Agents = $true
  $Cursor = $true
} elseif ($All) {
  if (Test-Path (Join-Path $HOME ".claude")) { $Claude = $true }
  if (Test-Path (Join-Path $HOME ".gemini")) { $Antigravity = $true }
  if (Test-Path (Join-Path $HOME ".codex"))  { $Codex = $true }
  if (Test-Path (Join-Path $HOME ".agents")) { $Agents = $true }
  if (Test-Path (Join-Path $HOME ".cursor")) { $Cursor = $true }
}

if (-not ($Claude -or $Antigravity -or $Codex -or $Agents -or $Cursor)) {
  if ($All) {
    Write-Host "No existing agent config folders detected under $HOME (.claude, .gemini, .codex, .agents, .cursor)."
    Write-Host "No dot-folders were created. Specify a tool flag explicitly (e.g. .\install.ps1 -Claude -Agents)"
    Write-Host "or pass .\install.ps1 -ForceAll to create all 5 skill directories."
    exit 0
  }
  Write-Host "ANS PeakFirst (ANS 探顶法 V3.2) Skill Installer"
  Write-Host ""
  Write-Host "Usage:"
  Write-Host "  .\install.ps1 -All                        # Auto-detect installed tools (safe copy default)"
  Write-Host "  .\install.ps1 -ForceAll                   # Create and install to all 5 tool directories"
  Write-Host "  .\install.ps1 -Claude -Agents -Codex      # Target specific tools"
  Write-Host "  .\install.ps1 -All -Link                  # Opt into Directory Junctions (keep repo folder)"
  Write-Host "  .\install.ps1 -All -DryRun                # Preview only"
  Write-Host "  .\install.ps1 -All -Uninstall             # Remove cleanly without touching repo files"
  exit 0
}

if (-not $Uninstall -and -not (Test-Path (Join-Path $SourceDir "SKILL.md"))) {
  throw "Source skill not found at $SourceDir\SKILL.md"
}

function Remove-PeakFirstDestSafely {
  param(
    [string]$Label,
    [string]$Dest,
    [string]$Mode # "uninstall" or "replace"
  )

  if (-not (Test-Path -LiteralPath $Dest)) {
    return $true
  }

  $Item = Get-Item -LiteralPath $Dest -Force

  # CRITICAL P0: NEVER run Remove-Item -Recurse on a Junction / ReparsePoint!
  # Delete the reparse point entry itself so target repository files stay 100% intact.
  if ($Item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
    if ($Item.PSIsContainer) {
      [System.IO.Directory]::Delete($Dest)
    } else {
      [System.IO.File]::Delete($Dest)
    }
    return $true
  }

  if ($Item.PSIsContainer) {
    if (Test-Path -LiteralPath (Join-Path $Dest "SKILL.md")) {
      Remove-Item -LiteralPath $Dest -Recurse -Force
      return $true
    }
    if ($Mode -eq "uninstall") {
      Write-Host "[skip]    ${Label}: $Dest does not look like an ans-peakfirst install; left untouched"
      return $false
    }
    $Stamp = Get-Date -Format "yyyyMMddHHmmss"
    $Backup = "$Dest.bak.$Stamp"
    Move-Item -LiteralPath $Dest -Destination $Backup
    Write-Host "[backup]  ${Label}: moved existing directory to $Backup"
    return $true
  }

  if ($Mode -eq "uninstall") {
    Write-Host "[skip]    ${Label}: $Dest is an unrelated file; left untouched"
    return $false
  }
  $Stamp = Get-Date -Format "yyyyMMddHHmmss"
  $Backup = "$Dest.bak.$Stamp"
  Move-Item -LiteralPath $Dest -Destination $Backup
  Write-Host "[backup]  ${Label}: moved existing file to $Backup"
  return $true
}

function Install-PeakFirstTarget {
  param(
    [string]$Label,
    [string]$ParentDir
  )

  $Dest = Join-Path $ParentDir $SkillName

  if ($Uninstall) {
    if (Test-Path -LiteralPath $Dest) {
      if ($DryRun) {
        $Item = Get-Item -LiteralPath $Dest -Force
        if ($Item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
          Write-Host "[dry-run] Would safely unlink junction ${Label}: $Dest"
        } else {
          Write-Host "[dry-run] Would remove ${Label}: $Dest"
        }
      } else {
        $Removed = Remove-PeakFirstDestSafely -Label $Label -Dest $Dest -Mode "uninstall"
        if ($Removed) {
          Write-Host "[removed] ${Label}: $Dest"
        }
      }
    } else {
      Write-Host "[skip]    ${Label}: not installed ($Dest)"
    }
    return
  }

  if ($DryRun) {
    $Mode = if ($UseLink) { "junction (or copy fallback)" } else { "copy" }
    Write-Host "[dry-run] Would $Mode $SourceDir -> $Dest ($Label)"
    return
  }

  if (-not (Test-Path -LiteralPath $ParentDir)) {
    New-Item -ItemType Directory -Path $ParentDir -Force | Out-Null
  }

  $null = Remove-PeakFirstDestSafely -Label $Label -Dest $Dest -Mode "replace"

  if (-not $UseLink) {
    Copy-Item -LiteralPath $SourceDir -Destination $Dest -Recurse -Force
    Write-Host "[copied]  ${Label}: $Dest"
    return
  }

  try {
    New-Item -ItemType Junction -Path $Dest -Target $SourceDir | Out-Null
    Write-Host "[linked]  ${Label}: $Dest -> $SourceDir"
  } catch {
    Copy-Item -LiteralPath $SourceDir -Destination $Dest -Recurse -Force
    Write-Host "[copied]  ${Label}: $Dest (junction unavailable, fell back to copy)"
  }
}

if ($Claude)      { Install-PeakFirstTarget -Label "Claude Code"  -ParentDir (Join-Path $HOME ".claude\skills") }
if ($Antigravity) { Install-PeakFirstTarget -Label "Antigravity"  -ParentDir (Join-Path $HOME ".gemini\config\skills") }
if ($Codex)       { Install-PeakFirstTarget -Label "Codex CLI"    -ParentDir (Join-Path $HOME ".codex\skills") }
if ($Agents)      { Install-PeakFirstTarget -Label "Agent Skills" -ParentDir (Join-Path $HOME ".agents\skills") }
if ($Cursor)      { Install-PeakFirstTarget -Label "Cursor"       -ParentDir (Join-Path $HOME ".cursor\skills") }

Write-Host ""
if ($DryRun) {
  Write-Host "Dry run complete. No files were changed."
} elseif ($Uninstall) {
  Write-Host "Uninstall complete."
} else {
  if ($UseLink) {
    Write-Host "Warning: Installed via Directory Junction — keep $ScriptDir in place (or re-run without -Link for a standalone copy)."
  }
  Write-Host "Done! Open a fresh agent session and trigger with:"
  Write-Host "  - Chinese: 下一步最优"
  Write-Host "  - English: PeakFirst / Next best move"
}
