; SPDX-License-Identifier: MIT
#define Title "Mineville"
#define AppURL "https://github.com/duskybacon-lab/Mineville-Releases"

[Setup]
AppId=com.duskybaconlab.mineville
AppName={#Title}
AppVersion=5.0.3 Beta
VersionInfoVersion=5.0.3.504
AppPublisher=DuskyBacon
AppPublisherURL={#AppURL}
AppUpdatesURL={#AppURL}/releases/latest
AppSupportURL={#AppURL}/issues
DefaultDirName={localappdata}\Programs\Mineville
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
DisableProgramGroupPage=yes
DisableDirPage=yes
WizardStyle=modern
SetupIconFile=Mineville.ico
UninstallDisplayIcon={app}\Mineville.ico
OutputDir=..\out
OutputBaseFilename=Mineville-Setup
Compression=lzma2/fast
SolidCompression=yes
CloseApplications=yes
RestartApplications=no
AllowCancelDuringInstall=yes

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop shortcut"; GroupDescription: "Shortcuts"

[Files]
Source: "..\input\Mineville\Mineville.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\input\Mineville\Mineville.pck"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\input\Mineville\tools\ApplyUpdate.exe"; DestDir: "{app}\tools"; Flags: ignoreversion
Source: "..\input\Mineville\online\cloudflared.exe"; DestDir: "{app}\online"; Flags: ignoreversion
Source: "..\input\Mineville\online\LICENSE.cloudflare.txt"; DestDir: "{app}\online"; Flags: ignoreversion
Source: "..\input\Mineville\licenses\*"; DestDir: "{app}\licenses"; Flags: ignoreversion
Source: "..\input\Mineville\release-source.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSE.md"; DestDir: "{app}"; DestName: "Mineville-Licence.md"; Flags: ignoreversion
Source: "Mineville.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{userprograms}\Mineville"; Filename: "{app}\Mineville.exe"; WorkingDir: "{app}"; IconFilename: "{app}\Mineville.ico"
Name: "{userdesktop}\Mineville"; Filename: "{app}\Mineville.exe"; WorkingDir: "{app}"; IconFilename: "{app}\Mineville.ico"; Tasks: desktopicon

[Run]
Filename: "{app}\Mineville.exe"; WorkingDir: "{app}"; Description: "Launch Mineville"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: files; Name: "{app}\Mineville.pck.previous"
