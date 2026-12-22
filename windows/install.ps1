# Builds PDF-Editor.exe from this folder and installs it for the current user (no admin needed).
# Most people do not need this: download PDF-Editor.exe from the Releases page and run it instead.
#   powershell -ExecutionPolicy Bypass -File windows\install.ps1
$ErrorActionPreference = 'Stop'
$exe = & (Join-Path $PSScriptRoot 'build-exe.ps1') | Select-Object -Last 1
$p = Start-Process -FilePath $exe -ArgumentList '--install' -Wait -PassThru
if ($p.ExitCode -ne 0) { throw 'Installing failed.' }
Write-Output "Installed to $(Join-Path $env:LOCALAPPDATA 'Programs\PDF Editor')"
