# Log Simulator: remove the program. Asks before deleting your settings and runs.
#   -KeepData     keep the data folder without asking
#   -DeleteData   delete the data folder without asking
param(
  [string]$InstallDir = (Join-Path $env:LOCALAPPDATA 'Programs\Log Simulator'),
  [string]$ShortcutDir = (Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'),
  [string]$DataDir = (Join-Path $env:LOCALAPPDATA 'LogSimulator'),
  [switch]$KeepData,
  [switch]$DeleteData,
  [switch]$NoPause
)
$ErrorActionPreference = 'Stop'
function Finish([int]$code) {
  if (-not $NoPause) { Write-Host ''; Read-Host 'Press Enter to close' | Out-Null }
  exit $code
}
try {
  if (Get-Process -Name 'LogSimulator' -ErrorAction SilentlyContinue) { Write-Host 'Log Simulator is running. Press Quit on its page first, then run this again.'; Finish 1 }
  Set-Location -LiteralPath $env:TEMP

  $lnk = Join-Path $ShortcutDir 'Log Simulator.lnk'
  if (Test-Path -LiteralPath $lnk) { Remove-Item -LiteralPath $lnk -Force }

  # Only the files this program installed are removed, never the whole folder blindly.
  if (Test-Path -LiteralPath $InstallDir) {
    foreach ($f in 'LogSimulator.exe', 'README.txt', 'LICENSE.txt', 'uninstall.ps1', 'Uninstall.cmd') {
      $p = Join-Path $InstallDir $f
      if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Force }
    }
    if (-not (Get-ChildItem -LiteralPath $InstallDir -Force)) { Remove-Item -LiteralPath $InstallDir -Force }
    else { Write-Host "Left $InstallDir in place: it holds other files." }
  }
  Write-Host 'Removed the program and its Start menu entry.'

  if (Test-Path -LiteralPath $DataDir) {
    $delete = $false
    if ($DeleteData) { $delete = $true }
    elseif (-not $KeepData) {
      $bytes = (Get-ChildItem -LiteralPath $DataDir -Recurse -Force -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
      $mb = [math]::Round(($bytes / 1MB), 0)
      $a = Read-Host "Delete your settings, keys and runs in $DataDir ($mb MB)? This cannot be undone. [y/N]"
      $delete = ($a -match '^(y|yes)$')
    }
    # The data folder is only deleted when it looks like Log Simulator's own.
    $own = (Test-Path -LiteralPath (Join-Path $DataDir 'launch_token')) -or (Test-Path -LiteralPath (Join-Path $DataDir 'runs')) -or (Test-Path -LiteralPath (Join-Path $DataDir 'settings.json'))
    if ($delete -and -not $own) { Write-Host "Left $DataDir alone: it does not look like a Log Simulator data folder." }
    elseif ($delete) { Remove-Item -LiteralPath $DataDir -Recurse -Force; Write-Host "Deleted $DataDir" }
    else { Write-Host "Kept your settings and runs in $DataDir" }
  }
  Write-Host 'Log Simulator is uninstalled.'
  Finish 0
} catch {
  Write-Host "Uninstall failed: $($_.Exception.Message)"
  Finish 1
}
