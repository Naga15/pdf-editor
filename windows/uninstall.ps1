# Removes PDF Editor and its file registrations for the current user.
$ErrorActionPreference = 'SilentlyContinue'
$root = 'Registry::HKEY_CURRENT_USER\Software'
Remove-Item "$root\Classes\LocalPDFEditor.pdf" -Recurse -Force
Remove-ItemProperty "$root\Classes\.pdf\OpenWithProgids" -Name 'LocalPDFEditor.pdf' -Force
Remove-Item "$root\Classes\Applications\PDFEditor.exe" -Recurse -Force
Remove-Item "$root\Classes\SystemFileAssociations\.pdf\shell\EditWithPDFEditor" -Recurse -Force
Remove-Item "$root\LocalPDFEditor" -Recurse -Force
Remove-ItemProperty "$root\RegisteredApplications" -Name 'PDF Editor' -Force
Remove-Item (Join-Path $env:LOCALAPPDATA 'Programs\PDF Editor') -Recurse -Force
Remove-Item (Join-Path $env:TEMP 'LocalPDFEditor') -Recurse -Force
Remove-Item (Join-Path ([Environment]::GetFolderPath('Desktop')) 'PDF Editor.lnk') -Force
Remove-Item (Join-Path ([Environment]::GetFolderPath('Programs')) 'PDF Editor.lnk') -Force
Remove-Item "$root\Microsoft\Windows\CurrentVersion\Uninstall\LocalPDFEditor" -Recurse -Force
Write-Output 'PDF Editor removed. If it was your default PDF app, pick another one in Settings > Apps > Default apps.'
