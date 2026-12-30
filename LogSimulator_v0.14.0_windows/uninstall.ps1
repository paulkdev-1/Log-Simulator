# Log Simulator: remove the program. Asks before deleting your settings and runs.
#   -KeepData     keep the data folder without asking
#   -DeleteData   delete the data folder without asking
param(
  [string]$InstallDir = (Join-Path $env:LOCALAPPDATA 'Programs\Log Simulator'),
  [string]$ShortcutDir = (Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'),
  [string]$DesktopDir = [Environment]::GetFolderPath('Desktop'),
  [string]$DataDir = (Join-Path $env:LOCALAPPDATA 'LogSimulator'),
  [switch]$KeepData,
  [switch]$DeleteData,
  [string]$PathKey = 'HKCU:\Environment',
  [switch]$NoPause
)
$ErrorActionPreference = 'Stop'
function Finish([int]$code) {
  if (-not $NoPause) { Write-Host ''; Read-Host 'Press Enter to close' | Out-Null }
  exit $code
}
try {
  if (Get-Process -Name 'LogSimulator' -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq (Join-Path $InstallDir 'LogSimulator.exe') }) { Write-Host 'Log Simulator is running (perhaps in the background). Start Log Simulator again and choose 2 (Quit) in its window, or press Close on its page and turn everything off. Then run this again.'; Finish 1 }
  Set-Location -LiteralPath $env:TEMP

  $lnk = Join-Path $ShortcutDir 'Log Simulator.lnk'
  if (Test-Path -LiteralPath $lnk) { Remove-Item -LiteralPath $lnk -Force }
  # The desktop shortcut is removed only when it points at this install.
  if ($DesktopDir) {
    $desk = Join-Path $DesktopDir 'Log Simulator.lnk'
    if (Test-Path -LiteralPath $desk) {
      $t = (New-Object -ComObject WScript.Shell).CreateShortcut($desk).TargetPath
      if ($t -eq (Join-Path $InstallDir 'LogSimulator.exe')) { Remove-Item -LiteralPath $desk -Force }
      else { Write-Host "Left $desk in place: it points somewhere else." }
    }
  }

  # Take the program folder out of this user's search path again.
  try {
    if (Test-Path -LiteralPath $PathKey) {
      $cur = (Get-Item -LiteralPath $PathKey).GetValue('Path', '', 'DoNotExpandEnvironmentNames')
      $parts = @($cur -split ';' | Where-Object { $_ -ne '' })
      if ($parts -contains $InstallDir) {
        Set-ItemProperty -LiteralPath $PathKey -Name 'Path' -Value ((@($parts | Where-Object { $_ -ne $InstallDir })) -join ';') -Type ExpandString
        if ($PathKey -eq 'HKCU:\Environment') { [Environment]::SetEnvironmentVariable('LOGSIM_REFRESH', $null, 'User') }
      }
    }
  } catch { Write-Host "Could not remove the terminal command: $($_.Exception.Message)" }

  # Only the files this program installed are removed, never the whole folder blindly.
  if (Test-Path -LiteralPath $InstallDir) {
    foreach ($f in 'LogSimulator.exe', 'README.txt', 'LICENSE.txt', 'uninstall.ps1', 'Uninstall.cmd') {
      $p = Join-Path $InstallDir $f
      if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Force }
    }
    if (-not (Get-ChildItem -LiteralPath $InstallDir -Force)) { Remove-Item -LiteralPath $InstallDir -Force }
    else { Write-Host "Left $InstallDir in place: it holds other files." }
  }
  Write-Host 'Removed the program and its shortcuts.'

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
