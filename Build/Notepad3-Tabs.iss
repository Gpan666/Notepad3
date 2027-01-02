; Inno Setup script for Notepad3 (Tabbed Edition)
; Compiled in GitHub Actions after the x64 Release build.

#define AppName "Notepad3 (Tabbed Edition)"
#define AppVer "7.26.1208.1"
#define AppPublisher "Gpan666"

[Setup]
AppId={{B1A2C3D4-E5F6-4A7B-8C9D-0E1F2A3B4C5D}
AppName={#AppName}
AppVersion={#AppVer}
AppVerName={#AppName} {#AppVer}
AppPublisher={#AppPublisher}
AppPublisherURL=https://github.com/Gpan666/Notepad3
AppSupportURL=https://github.com/Gpan666/Notepad3/issues
AppUpdatesURL=https://github.com/Gpan666/Notepad3/releases
DefaultDirName={autopf}\Notepad3
DefaultGroupName=Notepad3 (Tabbed Edition)
UninstallDisplayIcon={app}\Notepad3.exe
Compression=lzma2/max
SolidCompression=yes
OutputDir=..\InstallerOutput
OutputBaseFilename=Notepad3-Tabs-x64-setup-{#AppVer}
ArchitecturesInstallIn64BitMode=x64
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog commandline

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"
Name: "addtopath"; Description: "Add installation directory to PATH"; GroupDescription: "Environment:"

[Files]
Source: "..\Bin\Release_x64_v145\Notepad3.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\Bin\Release_x64_v145\minipath.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\Bin\Release_x64_v145\np3encrypt.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\Bin\Release_x64_v145\lng\*"; DestDir: "{app}\lng"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\Build\Notepad3.ini"; DestDir: "{app}"; Flags: onlyifdoesntexist
Source: "..\TABS.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Notepad3 (Tabbed Edition)"; Filename: "{app}\Notepad3.exe"
Name: "{autodesktop}\Notepad3 (Tabbed Edition)"; Filename: "{app}\Notepad3.exe"; Tasks: desktopicon

[Registry]
; Register Notepad3 as a chooseable default app (no admin needed, HKCU only).
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\App Paths\Notepad3.exe"; ValueType: string; ValueName: ""; ValueData: "{app}\Notepad3.exe"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\App Paths\Notepad3.exe"; ValueType: string; ValueName: "Path"; ValueData: "{app}"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Notepad3.Tabbed.txt"; ValueType: string; ValueName: ""; ValueData: "Notepad3 Text Document"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Notepad3.Tabbed.txt\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\Notepad3.exe,0"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Notepad3.Tabbed.txt\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\Notepad3.exe"" ""%1"""; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Applications\Notepad3.exe"; ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Notepad3 (Tabbed Edition)"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Applications\Notepad3.exe\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\Notepad3.exe"" ""%1"""; Flags: uninsdeletekey
; Appear in the "Choose an app" list for basic plain-text file types only.
Root: HKCU; Subkey: "Software\Classes\.txt\OpenWithProgids"; ValueType: string; ValueName: "Notepad3.Tabbed.txt"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.log\OpenWithProgids"; ValueType: string; ValueName: "Notepad3.Tabbed.txt"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.ini\OpenWithProgids"; ValueType: string; ValueName: "Notepad3.Tabbed.txt"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.md\OpenWithProgids"; ValueType: string; ValueName: "Notepad3.Tabbed.txt"; ValueData: ""; Flags: uninsdeletevalue
; NOTE: executable/script types (.bat, .cmd, .ps1, .py, ...) are intentionally NOT
; registered here — doing so makes Explorer treat them as text documents
; instead of running them.
; Clean up registrations written by older builds: script types (they broke
; execution) and extra data types that are no longer offered by default.
Root: HKCU; Subkey: "Software\Classes\.bat\OpenWithProgids"; ValueType: none; ValueName: "Notepad3.Tabbed.txt"; Flags: deletevalue
Root: HKCU; Subkey: "Software\Classes\.cmd\OpenWithProgids"; ValueType: none; ValueName: "Notepad3.Tabbed.txt"; Flags: deletevalue
Root: HKCU; Subkey: "Software\Classes\.ps1\OpenWithProgids"; ValueType: none; ValueName: "Notepad3.Tabbed.txt"; Flags: deletevalue
Root: HKCU; Subkey: "Software\Classes\.py\OpenWithProgids"; ValueType: none; ValueName: "Notepad3.Tabbed.txt"; Flags: deletevalue
Root: HKCU; Subkey: "Software\Classes\.cpp\OpenWithProgids"; ValueType: none; ValueName: "Notepad3.Tabbed.txt"; Flags: deletevalue
Root: HKCU; Subkey: "Software\Classes\.json\OpenWithProgids"; ValueType: none; ValueName: "Notepad3.Tabbed.txt"; Flags: deletevalue
Root: HKCU; Subkey: "Software\Classes\.xml\OpenWithProgids"; ValueType: none; ValueName: "Notepad3.Tabbed.txt"; Flags: deletevalue
Root: HKCU; Subkey: "Software\Classes\.csv\OpenWithProgids"; ValueType: none; ValueName: "Notepad3.Tabbed.txt"; Flags: deletevalue

[Run]
Filename: "{app}\Notepad3.exe"; Description: "Launch Notepad3 (Tabbed Edition)"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: filesandordirs; Name: "{app}\lng"
