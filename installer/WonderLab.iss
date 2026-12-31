[Setup]
AppName=Wonder Lab
AppVersion=0.1.0
AppPublisher=VicWon
DefaultDirName={autopf}\Wonder Lab
DefaultGroupName=Wonder Lab
OutputDir=..\dist
OutputBaseFilename=WonderLab-Setup
SetupIconFile=..\assets\wonder-lab.ico
UninstallDisplayIcon={app}\Wonder Lab.exe
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
ChangesAssociations=yes

[Files]
Source: "..\build\WonderLab_artefacts\Release\Wonder Lab.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\assets\wonder-lab.ico"; DestDir: "{app}"

[Dirs]
Name: "{app}\Project database"; Permissions: users-modify
Name: "{app}\Plugin database"; Permissions: users-modify
Name: "{app}\Presets"; Permissions: users-modify
Name: "{app}\Packs\Drumkits"; Permissions: users-modify
Name: "{app}\Audio\Recordings"; Permissions: users-modify
Name: "{app}\Audio\Modified samples"; Permissions: users-modify
Name: "{app}\Audio\Imported"; Permissions: users-modify

[Icons]
Name: "{group}\Wonder Lab"; Filename: "{app}\Wonder Lab.exe"
Name: "{autodesktop}\Wonder Lab"; Filename: "{app}\Wonder Lab.exe"

[Registry]
Root: HKA; Subkey: "Software\Classes\.wlab"; ValueType: string; ValueData: "WonderLab.Project"; Flags: uninsdeletevalue
Root: HKA; Subkey: "Software\Classes\WonderLab.Project"; ValueType: string; ValueData: "Wonder Lab Project"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\WonderLab.Project\DefaultIcon"; ValueType: string; ValueData: "{app}\wonder-lab.ico"
Root: HKA; Subkey: "Software\Classes\WonderLab.Project\shell\open\command"; ValueType: string; ValueData: """{app}\Wonder Lab.exe"" ""%1"""

[Run]
Filename: "{app}\Wonder Lab.exe"; Description: "Open Wonder Lab"; Flags: nowait postinstall skipifsilent
