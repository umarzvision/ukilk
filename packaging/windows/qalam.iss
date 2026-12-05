; Inno Setup script for uKilk (formerly Qalam; per-user install, no admin rights needed)
; AppId and Qalam.exe stay the same: the installer updates an existing Qalam in place and renames it to uKilk.
#define AppVersion GetEnv("QALAM_VERSION")
#if AppVersion == ""
  #define AppVersion "0.1.0"
#endif

[Setup]
AppId={{6C2B7C1E-5B7A-4C8E-9F3D-1A2B3C4D5E6F}
AppName=uKilk
AppVerName=uKilk {#AppVersion}
AppVersion={#AppVersion}
AppPublisher=uMarz · Asia-Plus
DefaultDirName={localappdata}\Programs\uKilk
DefaultGroupName=uKilk
UsePreviousGroup=no
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=..\..\out
OutputBaseFilename=uKilk-Setup-{#AppVersion}
SetupIconFile=..\..\src\Qalam.App\Assets\qalam.ico
UninstallDisplayIcon={app}\Qalam.exe
UninstallDisplayName=uKilk
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
CloseApplications=force

[Languages]
Name: "ru"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; Flags: unchecked

[InstallDelete]
; old shortcuts from the Qalam name
Type: filesandordirs; Name: "{userprograms}\Qalam"
Type: files; Name: "{userdesktop}\Qalam.lnk"

[Files]
Source: "..\..\out\win-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs

[Icons]
Name: "{group}\uKilk"; Filename: "{app}\Qalam.exe"
Name: "{userdesktop}\uKilk"; Filename: "{app}\Qalam.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\Qalam.exe"; Description: "Запустить uKilk"; Flags: nowait postinstall skipifsilent
; silent update from inside uKilk: start the new version right away
Filename: "{app}\Qalam.exe"; Parameters: "--tray"; Flags: nowait; Check: WizardSilent

[UninstallRun]
Filename: "{cmd}"; Parameters: "/C taskkill /IM Qalam.exe /F"; Flags: runhidden; RunOnceId: "KillQalam"

[UninstallDelete]
Type: filesandordirs; Name: "{userappdata}\Qalam"

[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueName: "Qalam"; Flags: uninsdeletevalue dontcreatekey
