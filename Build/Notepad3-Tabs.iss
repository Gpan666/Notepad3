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
OutputDir=InstallerOutput
OutputBaseFilename=Notepad3-Tabs-x64-setup-{#AppVer}
ArchitecturesInstallIn64BitMode=x64
LicenseFile=LICENSE.txt
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog commandline

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"
Name: "addtopath"; Description: "Add installation directory to PATH"; GroupDescription: "Environment:"

[Files]
Source: "Bin\Release_x64_v145\Notepad3.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "Bin\Release_x64_v145\minipath.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "Bin\Release_x64_v145\np3encrypt.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "Bin\Release_x64_v145\lng\*"; DestDir: "{app}\lng"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "Build\Notepad3.ini"; DestDir: "{app}"; Flags: onlyifdoesntexist
Source: "TABS.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Notepad3 (Tabbed Edition)"; Filename: "{app}\Notepad3.exe"
Name: "{autodesktop}\Notepad3 (Tabbed Edition)"; Filename: "{app}\Notepad3.exe"; Tasks: desktopicon

[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: none

[Run]
Filename: "{app}\Notepad3.exe"; Description: "Launch Notepad3 (Tabbed Edition)"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: filesandordirs; Name: "{app}\lng"
