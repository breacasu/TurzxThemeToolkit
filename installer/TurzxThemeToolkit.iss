; ============================================================================
; TurzxThemeToolkit Installer
; ============================================================================
; Standalone installer for TurzxThemeToolkit.
; ============================================================================

#ifndef AppVersion
  #define AppVersion "1.0.1"
#endif

[Setup]
AppName=TurzxThemeToolkit
AppVersion={#AppVersion}
VersionInfoVersion={#AppVersion}
AppPublisher=breacasu
AppPublisherURL=https://github.com/breacasu
AppSupportURL=https://github.com/breacasu/TurzxThemeToolkit/issues
AppUpdatesURL=https://github.com/breacasu/TurzxThemeToolkit/releases
LicenseFile=..\LICENSE
SetupIconFile=..\src\icon.ico
DefaultDirName={commonpf}\TurzxThemeToolkit
DefaultGroupName=TurzxThemeToolkit
OutputDir=output
OutputBaseFilename=TurzxThemeToolkitSetup-{#AppVersion}
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
WizardStyle=modern
DisableProgramGroupPage=no
ChangesAssociations=yes
UninstallDisplayIcon={app}\TurzxThemeToolkit.exe

[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"
Name: "de"; MessagesFile: "compiler:Languages\German.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop shortcut for TurzxThemeToolkit"; GroupDescription: "Additional shortcuts:"

[Files]
Source: "build\TurzxThemeToolkit.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "build\TurzxThemeToolkit.exe.config"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist
Source: "build\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "build\TECHNICAL.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "build\LICENSE"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\TurzxThemeToolkit"; Filename: "{app}\TurzxThemeToolkit.exe"
Name: "{group}\Uninstall TurzxThemeToolkit"; Filename: "{uninstallexe}"
Name: "{commondesktop}\TurzxThemeToolkit"; Filename: "{app}\TurzxThemeToolkit.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\TurzxThemeToolkit.exe"; Description: "Launch TurzxThemeToolkit now"; Flags: postinstall nowait skipifsilent runascurrentuser

[UninstallDelete]
Type: filesandordirs; Name: "{app}"

[Code]
function IsDotNet48Installed: Boolean;
var
  ReleaseKey: Cardinal;
begin
  Result := False;
  if RegQueryDWordValue(HKLM, 'SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full', 'Release', ReleaseKey) then
    Result := ReleaseKey >= 528040;
end;

function InitializeSetup: Boolean;
var
  ErrorCode: Integer;
begin
  Result := True;
  if not IsDotNet48Installed() then
  begin
    if MsgBox('.NET Framework 4.8 is not installed.' #13#10 #13#10
              'TurzxThemeToolkit requires .NET Framework 4.8.' #13#10
              'Do you want to open the download page now?',
              mbConfirmation, MB_YESNO) = IDYES then
      ShellExec('open', 'https://dotnet.microsoft.com/download/dotnet-framework/net48', '', '', SW_SHOWNORMAL, ewNoWait, ErrorCode);
    Result := False;
  end;
end;
