<#
.SYNOPSIS
  EVA-00 // Rei Ayanami Theme Installer for Antigravity (Windows)
.DESCRIPTION
  Backs up existing custom.css / custom.js / config.json in
  $env:USERPROFILE\.gemini\antigravity\theme-patch\user, installs the EVA-00 theme,
  and enables customCss, customJs, and darkThemeVars inside config.json.
#>

$ErrorActionPreference = "Stop"

$RepoRoot   = Split-Path -Parent $PSScriptRoot
$ThemeDir   = Join-Path $RepoRoot "theme"
$PatchRoot  = Join-Path $env:USERPROFILE ".gemini\antigravity\theme-patch"
$TargetDir  = Join-Path $PatchRoot "user"

if (-not (Test-Path $PatchRoot)) {
  Write-Warning "Antigravity theme-patch directory not found at: $PatchRoot"
  Write-Warning "Please install chuanban-antigravity-theme-patch first, then re-run this script."
}

New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
$Stamp = Get-Date -Format "yyyyMMdd-HHmmss"

foreach ($file in @("custom.css", "custom.js", "config.json")) {
  $existing = Join-Path $TargetDir $file
  if (Test-Path $existing) {
    Copy-Item $existing "$existing.bak-$Stamp" -Force
  }
}

Copy-Item (Join-Path $ThemeDir "custom.css") (Join-Path $TargetDir "custom.css") -Force
Copy-Item (Join-Path $ThemeDir "custom.js")  (Join-Path $TargetDir "custom.js")  -Force

$EvaConfigPath  = Join-Path $ThemeDir "config.eva00.json"
$UserConfigPath = Join-Path $TargetDir "config.json"
$EvaCfg = Get-Content $EvaConfigPath -Raw -Encoding UTF8 | ConvertFrom-Json

if (Test-Path $UserConfigPath) {
  $UserCfg = Get-Content $UserConfigPath -Raw -Encoding UTF8 | ConvertFrom-Json
} else {
  $UserCfg = [PSCustomObject]@{}
}

$UserCfg | Add-Member -NotePropertyName "darkPreset" -NotePropertyValue $EvaCfg.darkPreset -Force

if (-not $UserCfg.PSObject.Properties["modules"]) {
  $UserCfg | Add-Member -NotePropertyName "modules" -NotePropertyValue ([PSCustomObject]@{}) -Force
}
$UserCfg.modules | Add-Member -NotePropertyName "customCss" -NotePropertyValue $true -Force
$UserCfg.modules | Add-Member -NotePropertyName "customJs"  -NotePropertyValue $true -Force

if (-not $UserCfg.PSObject.Properties["darkThemeVars"]) {
  $UserCfg | Add-Member -NotePropertyName "darkThemeVars" -NotePropertyValue ([PSCustomObject]@{}) -Force
}
foreach ($prop in $EvaCfg.darkThemeVars.PSObject.Properties) {
  $UserCfg.darkThemeVars | Add-Member -NotePropertyName $prop.Name -NotePropertyValue $prop.Value -Force
}

$JsonOut = $UserCfg | ConvertTo-Json -Depth 10
[System.IO.File]::WriteAllText($UserConfigPath, $JsonOut, [System.Text.UTF8Encoding]::new($false))

Write-Host ""
Write-Host "[OK] EVA-00 // Rei Ayanami theme installed to: $TargetDir" -ForegroundColor Cyan
Write-Host "     If Antigravity is running with hot-reload, changes apply within ~3 seconds." -ForegroundColor Gray
Write-Host "     Switch wallpapers or adjust opacity under: Settings -> Appearance -> EVA-00." -ForegroundColor Gray
