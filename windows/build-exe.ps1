# Builds dist\PDF-Editor.exe: the whole editor in one Windows program (the page is embedded inside it).
# Needs only Python and the C# compiler that ships with Windows (.NET Framework 4).
#   powershell -ExecutionPolicy Bypass -File windows\build-exe.ps1
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
$csc  = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
python (Join-Path $repo 'build.py') | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'Building the editor page failed.' }
if (-not (Test-Path (Join-Path $PSScriptRoot 'icon.ico'))) { python (Join-Path $PSScriptRoot 'make_icon.py') | Out-Null }
$out  = Join-Path $repo 'dist\PDF-Editor.exe'
$html = Join-Path $repo 'dist\PDF-Editor.html'
& $csc /nologo /target:winexe /optimize+ "/out:$out" "/win32icon:$(Join-Path $PSScriptRoot 'icon.ico')" `
       "/resource:$html,PDF-Editor.html" /reference:System.Windows.Forms.dll (Join-Path $PSScriptRoot 'Launcher.cs')
if ($LASTEXITCODE -ne 0) { throw 'Compiling PDF-Editor.exe failed.' }
Write-Output $out
