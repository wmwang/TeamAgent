$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Version = (Get-Content -Raw (Join-Path $ScriptDir "VERSION")).Trim()
$AvailablePacks = @("core", "dev", "ops", "docs")
$AvailableAgents = @("claude", "cline")
$SelectedPacks = @()
$Agent = "claude"
$TargetDir = ""
$NonInteractive = $false
$DryRun = $false
$ForceOverwrite = $false
$Preset = ""
$ListPacks = $false
$ShowVersion = $false

function Show-Usage {
  Write-Output "Usage:"
  Write-Output "  .\install.ps1 [-Agent NAME] [-Target PATH] [-Packs core,dev,...] [-Preset NAME] [-Yes]"
  Write-Output ""
  Write-Output "Options:"
  Write-Output "  -Agent NAME     Target agent. Available: claude, cline. Default: claude"
  Write-Output "  -Target PATH    Install into an agent directory. Default varies by agent:"
  Write-Output "                    claude: $HOME\.claude"
  Write-Output "                    cline:  $HOME\.cline"
  Write-Output "  -Packs LIST     Comma-separated packs. Available: core,dev,ops,docs"
  Write-Output "  -Preset NAME    Named pack preset. Available: developer, ops, full"
  Write-Output "  -ListPacks      Show available packs and presets"
  Write-Output "  -Version        Show TeamAgent version"
  Write-Output "  -DryRun         Print planned file operations without copying files"
  Write-Output "  -Force          Overwrite existing files without prompting"
  Write-Output "  -Yes            Non-interactive mode"
  Write-Output "  -Help           Show this message"
}

function Test-ValidAgent {
  param([string]$AgentName)
  return $AvailableAgents -contains $AgentName
}

function Get-DefaultTargetForAgent {
  param([string]$AgentName)
  switch ($AgentName) {
    "claude" { return Join-Path $HOME ".claude" }
    "cline"  { return Join-Path $HOME ".cline" }
    default  { throw "Unknown agent: $AgentName" }
  }
}

function Test-ValidPack {
  param([string]$Pack)
  return $AvailablePacks -contains $Pack
}

function Set-SelectedPacks {
  param([string]$Raw)
  $script:SelectedPacks = @()
  foreach ($pack in ($Raw -split ",")) {
    $trimmed = $pack.Trim()
    if (-not (Test-ValidPack $trimmed)) {
      throw "Unknown pack: $trimmed"
    }
    $script:SelectedPacks += $trimmed
  }
}

function Set-PresetSelection {
  param([string]$Name)
  $script:Preset = $Name
  switch ($Name) {
    "developer" { $script:SelectedPacks = @("core", "dev") }
    "ops" { $script:SelectedPacks = @("core", "dev", "ops") }
    "full" { $script:SelectedPacks = @("core", "dev", "ops", "docs") }
    default { throw "Unknown preset: $Name" }
  }
}

function Show-Catalog {
  Write-Output "Available packs:"
  Write-Output "  core  Shared guidance, planning, review"
  Write-Output "  dev   Build/debug workflows for developers"
  Write-Output "  ops   Incident/deploy workflows for operations"
  Write-Output "  docs  Documentation and runbook support"
  Write-Output ""
  Write-Output "Available presets:"
  Write-Output "  developer  core + dev"
  Write-Output "  ops        core + dev + ops"
  Write-Output "  full       core + dev + ops + docs"
}

function Prompt-ForPacks {
  Show-Catalog
  $raw = Read-Host "Enter packs to install (comma-separated, default core,dev)"
  if ([string]::IsNullOrWhiteSpace($raw)) {
    $raw = "core,dev"
  }
  Set-SelectedPacks $raw
}

function Confirm-Overwrite {
  param([string]$Destination)
  if ($ForceOverwrite -or $NonInteractive) {
    return $true
  }

  $response = Read-Host "Overwrite existing path $Destination ? [y/N]"
  return $response -match '^(y|Y|yes|YES)$'
}

function Copy-ManagedPath {
  param(
    [string]$SourcePath,
    [string]$DestinationPath
  )

  if ($DryRun) {
    Write-Output "[dry-run] $SourcePath -> $DestinationPath"
    return
  }

  $destDir = Split-Path -Parent $DestinationPath
  if (-not [string]::IsNullOrWhiteSpace($destDir)) {
    New-Item -ItemType Directory -Force -Path $destDir | Out-Null
  }

  if (Test-Path $DestinationPath) {
    if (-not (Confirm-Overwrite $DestinationPath)) {
      Write-Output "Skipped existing path: $DestinationPath"
      return
    }
    Remove-Item -Recurse -Force $DestinationPath
  }

  Copy-Item -Recurse $SourcePath $DestinationPath
}

function Install-Pack {
  param([string]$Pack)

  $manifest = Join-Path $ScriptDir "manifests\$Pack.manifest"
  if (-not (Test-Path $manifest)) {
    throw "Missing manifest for pack: $Pack"
  }

  Get-Content $manifest | ForEach-Object {
    $relativePath = $_.Trim()
    if ([string]::IsNullOrWhiteSpace($relativePath)) {
      return
    }

    $sourcePath = Join-Path (Join-Path $ScriptDir "packages\$Pack") $relativePath
    $destinationPath = Join-Path $TargetDir $relativePath

    if (-not (Test-Path $sourcePath)) {
      throw "Missing package file: $sourcePath"
    }

    Copy-ManagedPath $sourcePath $destinationPath
  }
}

function Write-InstallMetadata {
  $joinedPacks = ($SelectedPacks -join ",")
  Set-Content -Path (Join-Path $TargetDir ".teamagent-version") -Value $Version
  $json = @"
{
  "name": "TeamAgent",
  "version": "$Version",
  "agent": "$Agent",
  "target": "$TargetDir",
  "preset": "$Preset",
  "packs": "$joinedPacks"
}
"@
  Set-Content -Path (Join-Path $TargetDir ".teamagent-install.json") -Value $json
}

for ($i = 0; $i -lt $args.Count; $i++) {
  switch ($args[$i]) {
    "-Agent" {
      $i++
      if (-not (Test-ValidAgent $args[$i])) {
        throw "Unknown agent: $($args[$i]). Available: $($AvailableAgents -join ', ')"
      }
      $Agent = $args[$i]
    }
    "-Target" {
      $i++
      $TargetDir = $args[$i]
    }
    "-Packs" {
      $i++
      Set-SelectedPacks $args[$i]
    }
    "-Preset" {
      $i++
      Set-PresetSelection $args[$i]
    }
    "-ListPacks" {
      $ListPacks = $true
    }
    "-Version" {
      $ShowVersion = $true
    }
    "-DryRun" {
      $DryRun = $true
    }
    "-Force" {
      $ForceOverwrite = $true
    }
    "-Yes" {
      $NonInteractive = $true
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

if ($ListPacks) {
  Show-Catalog
  exit 0
}

if ($ShowVersion) {
  Write-Output $Version
  exit 0
}

if ($SelectedPacks.Count -eq 0) {
  if ($NonInteractive) {
    $SelectedPacks = @("core", "dev")
  } else {
    Prompt-ForPacks
  }
}

if ([string]::IsNullOrWhiteSpace($TargetDir)) {
  $TargetDir = Get-DefaultTargetForAgent $Agent
}

New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null

$AgentDisplay = (Get-Culture).TextInfo.ToTitleCase($Agent)
Write-Output "Installing TeamAgent for $AgentDisplay"
Write-Output "Version: $Version"
Write-Output "Target: $TargetDir"
Write-Output "Packs: $($SelectedPacks -join ' ')"
if (-not [string]::IsNullOrWhiteSpace($Preset)) {
  Write-Output "Preset: $Preset"
}
if ($DryRun) {
  Write-Output "Mode: dry-run"
}

foreach ($pack in $SelectedPacks) {
  Install-Pack $pack
}

if ($DryRun) {
  Write-Output ""
  Write-Output "Dry run complete."
  exit 0
}

Write-InstallMetadata

Write-Output ""
Write-Output "Installation complete."
Write-Output ""
Write-Output "Next steps:"
Write-Output "1. Review $TargetDir\TEAMAGENT.md"
Write-Output "2. Review $TargetDir\commands\ for installed commands"
Write-Output "3. Share the onboarding docs from this repo with your team"
