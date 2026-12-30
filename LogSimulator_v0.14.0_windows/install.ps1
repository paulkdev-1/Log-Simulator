# Log Simulator: install for the current user. No administrator rights needed.
#   -DesktopShortcut     put a shortcut on the desktop without asking
#   -NoDesktopShortcut   do not, without asking
#   -NoPath              do not make "logsimulator" a command in terminals
param(
  [string]$InstallDir = (Join-Path $env:LOCALAPPDATA 'Programs\Log Simulator'),
  [string]$ShortcutDir = (Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'),
  [string]$DesktopDir = [Environment]::GetFolderPath('Desktop'),
  [switch]$DesktopShortcut,
  [switch]$NoDesktopShortcut,
  [switch]$NoPath,
  [string]$PathKey = 'HKCU:\Environment',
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
  if (Get-Process -Name 'LogSimulator' -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq (Join-Path $InstallDir 'LogSimulator.exe') }) { Write-Host 'Log Simulator is running (perhaps in the background). Start Log Simulator again and choose 2 (Quit) in its window, or press Close on its page and turn everything off. Then run this again.'; Finish 1 }

  Write-Host 'Installing Log Simulator...'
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
  $s.IconLocation = (Join-Path $InstallDir 'LogSimulator.exe') + ',0'
  $s.Description = 'Makes simulated security logs for lab and training use'
  $s.Save()

  # Desktop shortcut: asked, unless one of the two switches answers.
  $desk = $null
  $want = $false
  if ($DesktopShortcut) { $want = $true }
  elseif (-not $NoDesktopShortcut -and $DesktopDir) {
    $a = Read-Host 'Put a shortcut on the desktop as well? [Y/n]'
    $want = -not ($a -match '^\s*(n|no)\s*$')
  }
  if ($want -and $DesktopDir -and (Test-Path -LiteralPath $DesktopDir)) {
    $desk = Join-Path $DesktopDir 'Log Simulator.lnk'
    $d = $shell.CreateShortcut($desk)
    $d.TargetPath = Join-Path $InstallDir 'LogSimulator.exe'
    $d.WorkingDirectory = $InstallDir
    $d.IconLocation = (Join-Path $InstallDir 'LogSimulator.exe') + ',0'
    $d.Description = 'Makes simulated security logs for lab and training use'
    $d.Save()
  } elseif ($want) { Write-Host 'Could not find the desktop folder, so no desktop shortcut was made.' }

  # Make "logsimulator" a command in terminals: add the program folder to this
  # user's own search path (not the computer's). Other entries are left as they are.
  $onPath = $false
  if (-not $NoPath) {
    try {
      if (-not (Test-Path -LiteralPath $PathKey)) { New-Item -Path $PathKey -Force | Out-Null }
      $cur = (Get-Item -LiteralPath $PathKey).GetValue('Path', '', 'DoNotExpandEnvironmentNames')
      $parts = @($cur -split ';' | Where-Object { $_ -ne '' })
      if ($parts -notcontains $InstallDir) {
        Set-ItemProperty -LiteralPath $PathKey -Name 'Path' -Value (($parts + $InstallDir) -join ';') -Type ExpandString
        # tell Windows the setting changed, so new terminals see it
        if ($PathKey -eq 'HKCU:\Environment') { [Environment]::SetEnvironmentVariable('LOGSIM_REFRESH', $null, 'User') }
      }
      $onPath = $true
    } catch { Write-Host "Could not add the terminal command: $($_.Exception.Message)" }
  }

  Write-Host 'Log Simulator is installed.'
  Write-Host "  Program:    $InstallDir"
  Write-Host "  Start menu: $lnk"
  if ($desk) { Write-Host "  Desktop:    $desk" } else { Write-Host '  Desktop:    no shortcut' }
  if ($onPath) { Write-Host '  Terminal:   open a NEW terminal and type  logsimulator' }
  Write-Host "  Uninstall:  $(Join-Path $InstallDir 'Uninstall.cmd')"
  Write-Host ''
  if ($desk) { Write-Host 'Start it from the Start menu or the desktop: Log Simulator.' } else { Write-Host 'Start it from the Start menu: Log Simulator.' }
  Write-Host "Its settings and runs will be kept in $(Join-Path $env:LOCALAPPDATA 'LogSimulator')"
  Finish 0
} catch {
  Write-Host "Install failed: $($_.Exception.Message)"
  Finish 1
}
