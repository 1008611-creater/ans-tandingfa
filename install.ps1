<#
.SYNOPSIS
  ANS PeakFirst (V3.2) - Safe Windows PowerShell Skill Installer.
.DESCRIPTION
  Supports both local clone execution AND zero-clone remote pipe:
    irm https://raw.githubusercontent.com/1008611-creater/ans-tandingfa/main/install.ps1 | iex
  - Pure ASCII / UTF-8 without BOM for Windows PowerShell 5.1 Invoke-Expression compatibility.
  - Uses return (never exit) and restores ErrorActionPreference so iex never kills or mutates your terminal.
  - Defaults to safe standalone copy; -All auto-detects installed tools without polluting $HOME.
  - -Link opts into Directory Junctions (local clone only) and unlinks via [System.IO.Directory]::Delete()
    so source repo files are never touched on reinstall/uninstall.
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
  [switch]$Uninstall,
  [string]$TargetHome = $HOME
)

$PrevErrorAction = $ErrorActionPreference
$ErrorActionPreference = "Stop"

$InstallHome = if ($TargetHome) { $TargetHome } else { $HOME }
$SkillName = "ans-peakfirst"
$RawSkillUrl = "https://raw.githubusercontent.com/1008611-creater/ans-tandingfa/main/skills/$SkillName/SKILL.md"
$ScriptPath = $MyInvocation.MyCommand.Path
$ScriptDir = if ($ScriptPath) { Split-Path -Parent $ScriptPath } else { "" }
$SourceDir = if ($ScriptDir) { Join-Path $ScriptDir "skills\$SkillName" } else { "" }
$TmpRemote = ""
$ZhTrigger = [string]([char[]]@(0x4E0B,0x4E00,0x6B65,0x6700,0x4F18))

function Remove-PeakFirstDestSafely {
  param(
    [string]$Label,
    [string]$Dest,
    [string]$Mode
  )

  if (-not (Test-Path -LiteralPath $Dest)) {
    return $true
  }

  $Item = Get-Item -LiteralPath $Dest -Force

  # CRITICAL: NEVER run Remove-Item -Recurse on a Junction / ReparsePoint!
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

try {
  # Default to -All when executed via `irm ... | iex` with no explicit switches
  if (-not $ScriptPath -and -not ($Claude -or $Antigravity -or $Codex -or $Agents -or $Cursor -or $All -or $ForceAll)) {
    $All = $true
  }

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
    if (Test-Path (Join-Path $InstallHome ".claude")) { $Claude = $true }
    if (Test-Path (Join-Path $InstallHome ".gemini")) { $Antigravity = $true }
    if (Test-Path (Join-Path $InstallHome ".codex"))  { $Codex = $true }
    if (Test-Path (Join-Path $InstallHome ".agents")) { $Agents = $true }
    if (Test-Path (Join-Path $InstallHome ".cursor")) { $Cursor = $true }
  }

  if (-not ($Claude -or $Antigravity -or $Codex -or $Agents -or $Cursor)) {
    if ($All) {
      Write-Host "No existing agent config folders detected under $InstallHome (.claude, .gemini, .codex, .agents, .cursor)."
      Write-Host "No dot-folders were created. Specify a tool flag explicitly (e.g. .\install.ps1 -Claude -Agents)"
      Write-Host "or pass .\install.ps1 -ForceAll to create all 5 skill directories."
      return
    }
    Write-Host "ANS PeakFirst (V3.2) Skill Installer"
    Write-Host ""
    Write-Host "Usage:"
    Write-Host "  .\install.ps1 -All                        # Auto-detect installed tools (safe copy default)"
    Write-Host "  .\install.ps1 -ForceAll                   # Create and install to all 5 tool directories"
    Write-Host "  .\install.ps1 -Claude -Agents -Codex      # Target specific tools"
    Write-Host "  .\install.ps1 -All -Link                  # Opt into Directory Junctions (local clone only)"
    Write-Host "  .\install.ps1 -All -DryRun                # Preview only"
    Write-Host "  .\install.ps1 -All -Uninstall             # Remove cleanly without touching repo files"
    return
  }

  if (-not $Uninstall) {
    if (-not $SourceDir -or -not (Test-Path -LiteralPath (Join-Path $SourceDir "SKILL.md"))) {
      if ($UseLink) {
        Write-Host "Note: -Link requires a local git clone; switching to standalone copy mode."
        $UseLink = $false
      }
      if (-not $DryRun) {
        $TmpRemote = Join-Path ([System.IO.Path]::GetTempPath()) ("ans-peakfirst-" + [guid]::NewGuid().ToString("N"))
        $SourceDir = Join-Path $TmpRemote $SkillName
        New-Item -ItemType Directory -Path $SourceDir -Force | Out-Null
        Invoke-WebRequest -UseBasicParsing -Uri $RawSkillUrl -OutFile (Join-Path $SourceDir "SKILL.md")
      } else {
        $SourceDir = "<remote:$RawSkillUrl>"
      }
    }
  }

  if ($Claude)      { Install-PeakFirstTarget -Label "Claude Code"  -ParentDir (Join-Path $InstallHome ".claude\skills") }
  if ($Antigravity) { Install-PeakFirstTarget -Label "Antigravity"  -ParentDir (Join-Path $InstallHome ".gemini\config\skills") }
  if ($Codex)       { Install-PeakFirstTarget -Label "Codex CLI"    -ParentDir (Join-Path $InstallHome ".codex\skills") }
  if ($Agents)      { Install-PeakFirstTarget -Label "Agent Skills" -ParentDir (Join-Path $InstallHome ".agents\skills") }
  if ($Cursor)      { Install-PeakFirstTarget -Label "Cursor"       -ParentDir (Join-Path $InstallHome ".cursor\skills") }

  Write-Host ""
  if ($DryRun) {
    Write-Host "Dry run complete. No files were changed."
  } elseif ($Uninstall) {
    Write-Host "Uninstall complete."
  } else {
    if ($UseLink) {
      Write-Host "Warning: Installed via Directory Junction - keep $ScriptDir in place (or re-run without -Link for a standalone copy)."
    }
    Write-Host "Done! Open a fresh agent session and trigger with:"
    Write-Host "  - Chinese: $ZhTrigger"
    Write-Host "  - English: PeakFirst / Next best move"
  }
} finally {
  $ErrorActionPreference = $PrevErrorAction
  if ($TmpRemote -and (Test-Path -LiteralPath $TmpRemote)) {
    Remove-Item -LiteralPath $TmpRemote -Recurse -Force
  }
}
