$ErrorActionPreference = "Stop"

$DefaultTarget = Join-Path $HOME ".claude"
$TargetDir = $DefaultTarget
$NonInteractive = $false
$DryRun = $false

function Show-Usage {
  Write-Output "Usage:"
  Write-Output "  .\uninstall.ps1 [-Target PATH] [-Yes] [-DryRun]"
  Write-Output ""
  Write-Output "Options:"
  Write-Output "  -Target PATH   Claude directory to clean. Default: $HOME\.claude"
  Write-Output "  -Yes           Non-interactive mode"
  Write-Output "  -DryRun        Print planned removals without deleting files"
  Write-Output "  -Help          Show this message"
}

function Confirm-Removal {
  if ($NonInteractive) {
    return $true
  }

  $response = Read-Host "Remove TeamAgent files from $TargetDir ? [y/N]"
  return $response -match '^(y|Y|yes|YES)$'
}

function Remove-ManagedPath {
  param([string]$Path)

  if (-not (Test-Path $Path)) {
    return
  }

  if ($DryRun) {
    Write-Output "[dry-run] remove $Path"
    return
  }

  Remove-Item -Recurse -Force $Path
  Write-Output "Removed $Path"
}

function Remove-DirIfEmpty {
  param([string]$Path)

  if (-not (Test-Path $Path)) {
    return
  }

  $children = Get-ChildItem -Force $Path
  if ($children.Count -gt 0) {
    return
  }

  if ($DryRun) {
    Write-Output "[dry-run] remove empty dir $Path"
    return
  }

  Remove-Item $Path
  Write-Output "Removed empty dir $Path"
}

for ($i = 0; $i -lt $args.Count; $i++) {
  switch ($args[$i]) {
    "-Target" {
      $i++
      $TargetDir = $args[$i]
    }
    "-Yes" {
      $NonInteractive = $true
    }
    "-DryRun" {
      $DryRun = $true
    }
    "-Help" {
      Show-Usage
      exit 0
    }
    default {
      throw "Unknown option: $($args[$i])"
    }
  }
}

if (-not (Test-Path $TargetDir)) {
  throw "Target does not exist: $TargetDir"
}

if (-not (Confirm-Removal)) {
  Write-Output "Cancelled."
  exit 0
}

Remove-ManagedPath (Join-Path $TargetDir "TEAMAGENT.md")
Remove-ManagedPath (Join-Path $TargetDir "commands\plan.md")
Remove-ManagedPath (Join-Path $TargetDir "commands\review.md")
Remove-ManagedPath (Join-Path $TargetDir "commands\build.md")
Remove-ManagedPath (Join-Path $TargetDir "commands\debug.md")
Remove-ManagedPath (Join-Path $TargetDir "commands\ops-debug.md")
Remove-ManagedPath (Join-Path $TargetDir "commands\deploy-check.md")
Remove-ManagedPath (Join-Path $TargetDir "commands\doc-sync.md")
Remove-ManagedPath (Join-Path $TargetDir "templates\runbook-template.md")
Remove-ManagedPath (Join-Path $TargetDir "templates\incident-summary-template.md")
Remove-ManagedPath (Join-Path $TargetDir "templates\api-change-template.md")
Remove-ManagedPath (Join-Path $TargetDir "templates\release-checklist-template.md")
Remove-ManagedPath (Join-Path $TargetDir ".teamagent-install.json")
Remove-ManagedPath (Join-Path $TargetDir ".teamagent-version")
Remove-DirIfEmpty (Join-Path $TargetDir "commands")
Remove-DirIfEmpty (Join-Path $TargetDir "templates")
Remove-DirIfEmpty $TargetDir

if ($DryRun) {
  Write-Output "Dry run complete."
}
