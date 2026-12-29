# Log Simulator: install for the current user. No administrator rights needed.
param(
  [string]$InstallDir = (Join-Path $env:LOCALAPPDATA 'Programs\Log Simulator'),
  [string]$ShortcutDir = (Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'),
  [switch]$NoPause
)
$ErrorActionPreference = 'Stop'
function Finish([int]$code) {
  if (-not $NoPause) { Write-Host ''; Read-Host 'Press Enter to close' | Out-Null }
  exit $code
}
try {
  $here = Split-Path -Parent $MyInvocation.MyCommand.Path
  $exe = Join-Path $here 'LogSimulator.exe'
  if (-not (Test-Path -LiteralPath $exe)) { Write-Host 'Cannot find LogSimulator.exe next to this script. Unzip the whole folder first.'; Finish 1 }
  if (Get-Process -Name 'LogSimulator' -ErrorAction SilentlyContinue) { Write-Host 'Log Simulator is running. Press Quit on its page first, then run this again.'; Finish 1 }

  New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
  New-Item -ItemType Directory -Force -Path $ShortcutDir | Out-Null
  foreach ($f in 'LogSimulator.exe', 'README.txt', 'LICENSE.txt', 'uninstall.ps1', 'Uninstall.cmd') {
    $src = Join-Path $here $f
    if (Test-Path -LiteralPath $src) { Copy-Item -LiteralPath $src -Destination (Join-Path $InstallDir $f) -Force }
  }
  $lnk = Join-Path $ShortcutDir 'Log Simulator.lnk'
  $shell = New-Object -ComObject WScript.Shell
  $s = $shell.CreateShortcut($lnk)
  $s.TargetPath = Join-Path $InstallDir 'LogSimulator.exe'
  $s.WorkingDirectory = $InstallDir
  $s.Description = 'Makes simulated security logs for lab and training use'
  $s.Save()

  Write-Host 'Log Simulator is installed.'
  Write-Host "  Program:    $InstallDir"
  Write-Host "  Start menu: $lnk"
  Write-Host "  Uninstall:  $(Join-Path $InstallDir 'Uninstall.cmd')"
  Write-Host ''
  Write-Host 'Start it from the Start menu: Log Simulator.'
  Write-Host "Its settings and runs will be kept in $(Join-Path $env:LOCALAPPDATA 'LogSimulator')"
  Finish 0
} catch {
  Write-Host "Install failed: $($_.Exception.Message)"
  Finish 1
}
