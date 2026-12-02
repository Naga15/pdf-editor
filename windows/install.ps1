# Installs PDF Editor for the current user (no admin needed) and registers it
# for .pdf files so it appears in "Open with" and in Settings > Default apps.
# Run from the repo:  powershell -ExecutionPolicy Bypass -File windows\install.ps1
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
$app  = Join-Path $env:LOCALAPPDATA 'Programs\PDF Editor'
$exe  = Join-Path $app 'PDFEditor.exe'
$csc  = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'

# 1. Build the single-file editor and the launcher.
python (Join-Path $repo 'build.py') | Out-Null
if (-not (Test-Path (Join-Path $PSScriptRoot 'icon.ico'))) { python (Join-Path $PSScriptRoot 'make_icon.py') | Out-Null }
New-Item -ItemType Directory -Force $app | Out-Null
& $csc /nologo /target:winexe /optimize+ "/out:$exe" "/win32icon:$(Join-Path $PSScriptRoot 'icon.ico')" `
       /reference:System.Windows.Forms.dll (Join-Path $PSScriptRoot 'Launcher.cs')
if ($LASTEXITCODE -ne 0) { throw 'Compiling the launcher failed.' }
Copy-Item (Join-Path $repo 'dist\PDF-Editor.html') $app -Force
Copy-Item (Join-Path $PSScriptRoot 'icon.ico') $app -Force

# 2. Register it (all under HKCU\Software, current user only).
$cmd    = "`"$exe`" `"%1`""
$progId = 'LocalPDFEditor.pdf'
function Set-Key($path, $values) {
    $k = "Registry::HKEY_CURRENT_USER\Software\$path"
    New-Item -Path $k -Force | Out-Null
    foreach ($name in $values.Keys) {
        if ($name -eq '') { Set-Item -Path $k -Value $values[$name] }
        else { New-ItemProperty -Path $k -Name $name -Value $values[$name] -PropertyType String -Force | Out-Null }
    }
}
Set-Key "Classes\$progId"                    @{ '' = 'PDF Document'; 'FriendlyTypeName' = 'PDF Document' }
Set-Key "Classes\$progId\DefaultIcon"        @{ '' = "`"$exe`",0" }
Set-Key "Classes\$progId\shell\open"         @{ 'FriendlyAppName' = 'PDF Editor' }
Set-Key "Classes\$progId\shell\open\command" @{ '' = $cmd }
Set-Key "Classes\.pdf\OpenWithProgids"       @{ $progId = '' }

Set-Key "Classes\Applications\PDFEditor.exe"                    @{ 'FriendlyAppName' = 'PDF Editor' }
Set-Key "Classes\Applications\PDFEditor.exe\DefaultIcon"        @{ '' = "`"$exe`",0" }
Set-Key "Classes\Applications\PDFEditor.exe\SupportedTypes"     @{ '.pdf' = '' }
Set-Key "Classes\Applications\PDFEditor.exe\shell\open\command" @{ '' = $cmd }

# Right-click "Edit with PDF Editor" (on Windows 11 it is under "Show more options").
Set-Key "Classes\SystemFileAssociations\.pdf\shell\EditWithPDFEditor"         @{ '' = 'Edit with PDF Editor'; 'Icon' = "`"$exe`",0" }
Set-Key "Classes\SystemFileAssociations\.pdf\shell\EditWithPDFEditor\command" @{ '' = $cmd }

Set-Key 'LocalPDFEditor\Capabilities' @{ 'ApplicationName' = 'PDF Editor'; 'ApplicationIcon' = "`"$exe`",0";
                                         'ApplicationDescription' = 'Edit, fill and sign PDFs offline. Nothing is uploaded.' }
Set-Key 'LocalPDFEditor\Capabilities\FileAssociations' @{ '.pdf' = $progId }
Set-Key 'RegisteredApplications' @{ 'PDF Editor' = 'Software\LocalPDFEditor\Capabilities' }

# 3. Point the Desktop shortcut at the launcher.
$lnk = Join-Path ([Environment]::GetFolderPath('Desktop')) 'PDF Editor.lnk'
$s = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
$s.TargetPath = $exe; $s.Arguments = ''; $s.WorkingDirectory = $app
$s.IconLocation = "$exe,0"; $s.Description = 'PDF Editor (offline)'; $s.Save()

# Start Menu entry, so it shows up in Windows Search like any installed app.
$start = Join-Path ([Environment]::GetFolderPath('Programs')) 'PDF Editor.lnk'
$m = (New-Object -ComObject WScript.Shell).CreateShortcut($start)
$m.TargetPath = $exe; $m.WorkingDirectory = $app; $m.IconLocation = "$exe,0"
$m.Description = 'Edit, fill and sign PDFs offline'; $m.Save()

# Installed-apps entry (Settings > Apps > Installed apps), with a working Uninstall button.
Copy-Item (Join-Path $PSScriptRoot 'uninstall.ps1') $app -Force
Set-Key 'Microsoft\Windows\CurrentVersion\Uninstall\LocalPDFEditor' @{ 'DisplayName' = 'PDF Editor'; 'DisplayIcon' = "$exe,0";
    'InstallLocation' = $app; 'DisplayVersion' = '1.0'; 'NoModify' = '1'; 'NoRepair' = '1';
    'UninstallString' = "powershell -NoProfile -ExecutionPolicy Bypass -File `"$app\uninstall.ps1`"" }

# 4. Tell Explorer that file associations changed.
Add-Type -Namespace Win32 -Name Shell -MemberDefinition '[DllImport("shell32.dll")] public static extern void SHChangeNotify(int e, int f, IntPtr a, IntPtr b);'
[Win32.Shell]::SHChangeNotify(0x08000000, 0, [IntPtr]::Zero, [IntPtr]::Zero)
Write-Output "Installed to $app"
