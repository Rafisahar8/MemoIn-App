
#define MyAppName "MemoIn"
#define MyAppVersion "1.0.0"
#define MyAppExeName "MemoIn.exe"

[Setup]
AppId={{A8C41F30-6D21-4B12-9F31-7A10C2E81001}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
DefaultDirName={autopf}\MemoIn
DefaultGroupName=MemoIn
OutputDir=Output
OutputBaseFilename=MemoIn-Setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
ArchitecturesInstallIn64BitMode=x64

[Tasks]
Name: "desktopicon"; Description: "Buat shortcut di Desktop"; Flags: checkedonce

[Files]
Source: "D:\Project_Magang\MemoIn-App\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\MemoIn"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\MemoIn"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Jalankan MemoIn"; Flags: postinstall nowait skipifsilent
