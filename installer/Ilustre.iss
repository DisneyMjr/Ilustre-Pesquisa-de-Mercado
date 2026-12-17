#define AppName "Ilustre Pesquisa de Mercado"
#define AppVersion "1.0.3"
#define AppPublisher "Ilustre"

[Setup]
AppId={{B8A2B9A9-4A0A-4BDA-AC6A-202612170001}}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={localappdata}\Programs\Ilustre Pesquisa de Mercado
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=..\dist
OutputBaseFilename=Ilustre-Setup-{#AppVersion}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
UninstallDisplayName={#AppName}
LicenseFile=..\LICENSE

[Tasks]
Name: "desktopicon"; Description: "Criar atalho na área de trabalho"; GroupDescription: "Atalhos:"; Flags: unchecked

[Files]
Source: "..\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion; Excludes: ".git\*;node_modules\*;frontend\node_modules\*;backend\.venv\*;.uv-cache\*;.env;dist\*;*.pyc;*.log;__pycache__\*"

[Icons]
Name: "{group}\Ilustre Pesquisa de Mercado"; Filename: "{sys}\WindowsPowerShell\v1.0\powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File ""{app}\installer\start.ps1"""; WorkingDir: "{app}"
Name: "{autodesktop}\Ilustre Pesquisa de Mercado"; Filename: "{sys}\WindowsPowerShell\v1.0\powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File ""{app}\installer\start.ps1"""; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{sys}\WindowsPowerShell\v1.0\powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File ""{app}\installer\start.ps1"""; Description: "Iniciar Ilustre Pesquisa de Mercado"; Flags: postinstall nowait skipifsilent
