# Removes PDF Editor for the current user. Same as Settings > Apps > PDF Editor > Uninstall.
$exe = Join-Path $env:LOCALAPPDATA 'Programs\PDF Editor\PDF-Editor.exe'
if (Test-Path $exe) { Start-Process -FilePath $exe -ArgumentList '--uninstall', '--quiet' -Wait }
Write-Output 'PDF Editor removed. If it was your default PDF app, pick another one in Settings > Apps > Default apps.'
