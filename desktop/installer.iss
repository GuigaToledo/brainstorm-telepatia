; Instalador do Brainstorm Telepatia (Inno Setup): por usuário, sem pedir administrador.
; Montado por build.ps1. O botão "Atualizar" do programa baixa este instalador e o executa.
#ifndef Version
  #define Version "0.0.0"
#endif

[Setup]
AppId=BrainstormTelepatia
AppName=Brainstorm Telepatia
AppVersion={#Version}
AppVerName=Brainstorm Telepatia {#Version}
AppPublisher=GuigaToledo
AppPublisherURL=https://github.com/GuigaToledo/brainstorm-telepatia
AppSupportURL=https://github.com/GuigaToledo/brainstorm-telepatia/issues
VersionInfoVersion={#Version}
VersionInfoDescription=Instalador do Brainstorm Telepatia
DefaultDirName={localappdata}\Programs\Brainstorm Telepatia
DisableDirPage=yes
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
MinVersion=10.0
OutputDir=dist
OutputBaseFilename=BrainstormTelepatia-Setup
SetupIconFile=build\Brainstorm Telepatia\resources\app\icon.ico
UninstallDisplayIcon={app}\resources\app\icon.ico
UninstallDisplayName=Brainstorm Telepatia
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "pt"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"

[InstallDelete]
; sobra do instalador antigo
Type: files; Name: "{app}\Desinstalar.exe"

[Registry]
; entrada de desinstalação do instalador antigo
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Uninstall\BrainstormTelepatia"; ValueType: none; Flags: deletekey

[Files]
Source: "build\Brainstorm Telepatia\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{autodesktop}\Brainstorm Telepatia"; Filename: "{app}\Brainstorm Telepatia.exe"; IconFilename: "{app}\resources\app\icon.ico"
Name: "{autoprograms}\Brainstorm Telepatia"; Filename: "{app}\Brainstorm Telepatia.exe"; IconFilename: "{app}\resources\app\icon.ico"

[Run]
Filename: "{app}\Brainstorm Telepatia.exe"; Description: "Abrir o Brainstorm Telepatia"; Flags: nowait postinstall skipifsilent
; reabre o programa depois da atualização pedida pelo botão
Filename: "{app}\Brainstorm Telepatia.exe"; Flags: nowait; Check: Relaunch

[Code]
function Relaunch: Boolean;
begin
  Result := WizardSilent and (Pos('/RELAUNCH', UpperCase(GetCmdTail)) > 0);
end;
