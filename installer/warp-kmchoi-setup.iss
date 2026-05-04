; ============================================================
; warp-kmchoi-setup.iss
; Inno Setup 6.3 이상 필요
;
; 빌드 방법:
;   iscc.exe warp-kmchoi-setup.iss
;   → Output\warp-kmchoi-setup.exe  (단독 설치 파일)
;
; 배치 파일 구성 (빌드 전 아래 파일을 installer\ 폴더에 준비):
;   필수: warp.exe              ← 커스텀 바이너리
;   선택: conpty.dll
;         dxcompiler.dll
;         dxil.dll
;         msvcp140.dll
;         vcruntime140.dll
;         vcruntime140_1.dll
;         x64\OpenConsole.exe
; ============================================================

#define AppName      "Warp"
#define AppVersion   "2025.05-kmchoi"
#define AppPublisher "kmchoi"
#define WarpDir      "{localappdata}\Programs\Warp"
#define OfficialURL  "https://app.warp.dev/download/windows?arch=x86_64"

; 선택 파일 존재 여부를 컴파일 타임에 확인
#define HAS_CONPTY          FileExists(SourcePath + "conpty.dll")
#define HAS_DXCOMPILER      FileExists(SourcePath + "dxcompiler.dll")
#define HAS_DXIL            FileExists(SourcePath + "dxil.dll")
#define HAS_MSVCP           FileExists(SourcePath + "msvcp140.dll")
#define HAS_VCRT            FileExists(SourcePath + "vcruntime140.dll")
#define HAS_VCRT1           FileExists(SourcePath + "vcruntime140_1.dll")
#define HAS_OPENCONSOLE     FileExists(SourcePath + "x64\OpenConsole.exe")

[Setup]
AppId={{B7E3A2F1-4C8D-4E9A-B0D1-2F3C4D5E6F7A}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={#WarpDir}
CreateUninstallRegKey=no
Uninstallable=no
DisableDirPage=yes
DisableProgramGroupPage=yes
DisableReadyPage=no
DisableFinishedPage=no
OutputBaseFilename=warp-kmchoi-setup
OutputDir=Output
Compression=lzma2/ultra64
SolidCompression=yes
PrivilegesRequired=lowest
WizardStyle=modern
WizardResizable=no
ShowLanguageDialog=no
SetupIconFile=

[Languages]
Name: "korean"; MessagesFile: "compiler:Languages\Korean.isl"

[CustomMessages]
korean.ModeNewInstall=신규 설치 모드
korean.ModePatch=패치 모드
korean.DescNewInstall=Warp가 설치되어 있지 않습니다.%n공식 Warp를 다운로드하여 설치한 후 커스텀 패치를 적용합니다.
korean.DescPatch=기존 Warp 설치본이 감지됐습니다.%n현재 warp.exe를 백업하고 커스텀 패치를 적용합니다.
korean.StepDownload=공식 Warp 다운로드 중...
korean.StepInstallOfficial=공식 Warp 설치 중...
korean.StepBackup=기존 warp.exe 백업 중...
korean.StepPatch=커스텀 패치 적용 중...
korean.StepDone=완료
korean.ErrDownload=공식 Warp 다운로드에 실패했습니다.%n%n인터넷 연결을 확인하거나,%nwarp.dev에서 Warp를 직접 설치 후 재실행하세요.
korean.ErrInstallOfficial=공식 Warp 설치에 실패했습니다. (exit: %1)
korean.ErrTimeout=설치 후 Warp를 찾을 수 없습니다.%n설치가 완료될 때까지 기다렸으나 타임아웃이 발생했습니다.
korean.ReadyNewInstall=다음 작업을 수행합니다:%n%n  1. 공식 Warp 다운로드 및 설치%n  2. kmchoi 커스텀 패치 적용
korean.ReadyPatch=다음 작업을 수행합니다:%n%n  1. 기존 warp.exe 타임스탬프 백업%n  2. kmchoi 커스텀 패치 적용
korean.FinishNewInstall=설치가 완료됐습니다!%n%n시작 메뉴에서 Warp를 실행하세요.
korean.FinishPatch=패치가 완료됐습니다!%n%nWarp를 다시 실행하면 커스텀 버전이 적용됩니다.

[Files]
; ── 필수 ─────────────────────────────────────────────────────────────
Source: "warp.exe"; DestDir: "{tmp}"; Flags: dontcopy deleteafterinstall

; ── 선택 (컴파일 타임에 없으면 포함하지 않음) ──────────────────────
#if HAS_CONPTY
Source: "conpty.dll"; DestDir: "{tmp}"; Flags: dontcopy deleteafterinstall
#endif
#if HAS_DXCOMPILER
Source: "dxcompiler.dll"; DestDir: "{tmp}"; Flags: dontcopy deleteafterinstall
#endif
#if HAS_DXIL
Source: "dxil.dll"; DestDir: "{tmp}"; Flags: dontcopy deleteafterinstall
#endif
#if HAS_MSVCP
Source: "msvcp140.dll"; DestDir: "{tmp}"; Flags: dontcopy deleteafterinstall
#endif
#if HAS_VCRT
Source: "vcruntime140.dll"; DestDir: "{tmp}"; Flags: dontcopy deleteafterinstall
#endif
#if HAS_VCRT1
Source: "vcruntime140_1.dll"; DestDir: "{tmp}"; Flags: dontcopy deleteafterinstall
#endif
#if HAS_OPENCONSOLE
Source: "x64\OpenConsole.exe"; DestDir: "{tmp}\x64"; Flags: dontcopy deleteafterinstall
#endif

[Code]
{ ================================================================
  상수
  ================================================================ }
const
  OFFICIAL_URL      = '{#OfficialURL}';
  INSTALL_DIR       = '{#WarpDir}';
  BACKUP_KEEP_COUNT = 3;
  INSTALL_TIMEOUT   = 120; { 초 }

{ ================================================================
  전역 변수
  ================================================================ }
var
  IsNewInstall: Boolean;

{ ================================================================
  유틸리티
  ================================================================ }
function WarpInstallDir(): String;
begin
  Result := ExpandConstant(INSTALL_DIR);
end;

function WarpExe(): String;
begin
  Result := WarpInstallDir() + '\warp.exe';
end;

function WarpIsInstalled(): Boolean;
begin
  Result := FileExists(WarpExe());
end;

procedure SetStatus(Msg: String);
begin
  WizardForm.StatusLabel.Caption := Msg;
  WizardForm.StatusLabel.Refresh();
end;

{ ================================================================
  Warp 프로세스 강제 종료
  ================================================================ }
procedure TerminateWarp();
var
  ResultCode: Integer;
begin
  Exec(ExpandConstant('{sys}\taskkill.exe'),
       '/F /IM warp.exe /IM stable.exe',
       '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
  Sleep(800);
end;

{ ================================================================
  warp.exe 타임스탬프 백업 + 오래된 백업 정리
  ================================================================ }
function BackupWarpExe(): Boolean;
var
  Ts, BakPath: String;
begin
  Ts := GetDateTimeString('yyyymmdd_hhnnss', '', '');
  BakPath := WarpInstallDir() + '\warp.exe.backup_' + Ts;
  Result := FileCopy(WarpExe(), BakPath, False);
end;

procedure PruneOldBackups();
var
  FindRec: TFindRec;
  Backups: TStringList;
  I: Integer;
begin
  Backups := TStringList.Create();
  try
    if FindFirst(WarpInstallDir() + '\warp.exe.backup_*', FindRec) then
    begin
      repeat
        Backups.Add(WarpInstallDir() + '\' + FindRec.Name);
      until not FindNext(FindRec);
      FindClose(FindRec);
    end;

    Backups.Sort();

    { 오래된 것부터 삭제 (최신 BACKUP_KEEP_COUNT 개 유지) }
    I := 0;
    while I < Backups.Count - BACKUP_KEEP_COUNT do
    begin
      DeleteFile(Backups[I]);
      I := I + 1;
    end;
  finally
    Backups.Free();
  end;
end;

{ ================================================================
  PowerShell을 통한 파일 다운로드
  ================================================================ }
function DownloadFile(URL, Dest: String): Boolean;
var
  PSArgs: String;
  ResultCode: Integer;
begin
  PSArgs := '-NonInteractive -NoProfile -Command "' +
            '$ProgressPreference = ''SilentlyContinue''; ' +
            'Invoke-WebRequest -Uri ''' + URL + ''' ' +
            '-OutFile ''' + Dest + ''' -UseBasicParsing"';
  Result := Exec('powershell.exe', PSArgs, '', SW_HIDE,
                 ewWaitUntilTerminated, ResultCode)
            and (ResultCode = 0);
end;

{ ================================================================
  공식 Warp 신규 설치
  ================================================================ }
function InstallOfficialWarp(): Boolean;
var
  InstallerPath: String;
  ResultCode, Waited: Integer;
begin
  Result := False;
  InstallerPath := ExpandConstant('{tmp}') + '\warp-official-setup.exe';

  SetStatus(CustomMessage('StepDownload'));
  if not DownloadFile(OFFICIAL_URL, InstallerPath) then
  begin
    MsgBox(CustomMessage('ErrDownload'), mbError, MB_OK);
    Exit;
  end;

  SetStatus(CustomMessage('StepInstallOfficial'));
  if not Exec(InstallerPath,
              '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /CURRENTUSER',
              '', SW_HIDE, ewWaitUntilTerminated, ResultCode) then
  begin
    MsgBox(FmtMessage(CustomMessage('ErrInstallOfficial'), [IntToStr(ResultCode)]),
           mbError, MB_OK);
    Exit;
  end;

  { 설치 완료 대기 }
  Waited := 0;
  while (not WarpIsInstalled()) and (Waited < INSTALL_TIMEOUT) do
  begin
    Sleep(2000);
    Waited := Waited + 2;
  end;

  if not WarpIsInstalled() then
  begin
    MsgBox(CustomMessage('ErrTimeout'), mbError, MB_OK);
    Exit;
  end;

  Result := True;
end;

{ ================================================================
  커스텀 패치 적용
  ================================================================ }
procedure ApplyPatch();
var
  InstDir, TmpDir: String;

  procedure CopyBundle(FileName: String);
  var Src, DstDir, Dst: String;
  begin
    Src    := TmpDir + '\' + FileName;
    DstDir := ExtractFileDir(InstDir + '\' + FileName);
    Dst    := InstDir + '\' + FileName;
    if FileExists(Src) then
    begin
      ForceDirectories(DstDir);
      FileCopy(Src, Dst, False);
    end;
  end;

begin
  InstDir := WarpInstallDir();
  TmpDir  := ExpandConstant('{tmp}');
  SetStatus(CustomMessage('StepPatch'));

  { 필수 }
  ExtractTemporaryFile('warp.exe');
  FileCopy(TmpDir + '\warp.exe', InstDir + '\warp.exe', False);

  { 선택 — 인스톨러에 포함된 경우에만 추출 }
#if HAS_CONPTY
  ExtractTemporaryFile('conpty.dll');       CopyBundle('conpty.dll');
#endif
#if HAS_DXCOMPILER
  ExtractTemporaryFile('dxcompiler.dll');   CopyBundle('dxcompiler.dll');
#endif
#if HAS_DXIL
  ExtractTemporaryFile('dxil.dll');         CopyBundle('dxil.dll');
#endif
#if HAS_MSVCP
  ExtractTemporaryFile('msvcp140.dll');     CopyBundle('msvcp140.dll');
#endif
#if HAS_VCRT
  ExtractTemporaryFile('vcruntime140.dll'); CopyBundle('vcruntime140.dll');
#endif
#if HAS_VCRT1
  ExtractTemporaryFile('vcruntime140_1.dll'); CopyBundle('vcruntime140_1.dll');
#endif
#if HAS_OPENCONSOLE
  ExtractTemporaryFile('x64\OpenConsole.exe'); CopyBundle('x64\OpenConsole.exe');
#endif
end;

{ ================================================================
  Inno Setup 이벤트 훅
  ================================================================ }
function InitializeSetup(): Boolean;
begin
  IsNewInstall := not WarpIsInstalled();
  Result := True;
end;

function ShouldSkipPage(PageID: Integer): Boolean;
begin
  Result := (PageID = wpSelectDir)          or
            (PageID = wpSelectProgramGroup) or
            (PageID = wpSelectTasks);
end;

function UpdateReadyMemo(Space, NewLine, MemoUserInfoInfo, MemoDirInfo,
  MemoTypeInfo, MemoComponentsInfo, MemoGroupInfo,
  MemoTasksInfo: String): String;
begin
  if IsNewInstall then
    Result := CustomMessage('ReadyNewInstall')
  else
    Result := CustomMessage('ReadyPatch');
end;

function GetFinishedHeadingMsg(): String;
begin
  if IsNewInstall then
    Result := CustomMessage('FinishNewInstall')
  else
    Result := CustomMessage('FinishPatch');
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssInstall then
  begin
    TerminateWarp();

    if IsNewInstall then
    begin
      if not InstallOfficialWarp() then
        Abort();
    end else
    begin
      SetStatus(CustomMessage('StepBackup'));
      BackupWarpExe();
      PruneOldBackups();
    end;

    ApplyPatch();
    SetStatus(CustomMessage('StepDone'));
  end;
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  if CurPageID = wpWelcome then
  begin
    if IsNewInstall then
    begin
      WizardForm.WelcomeLabel1.Caption := CustomMessage('ModeNewInstall');
      WizardForm.WelcomeLabel2.Caption := CustomMessage('DescNewInstall');
    end else
    begin
      WizardForm.WelcomeLabel1.Caption := CustomMessage('ModePatch');
      WizardForm.WelcomeLabel2.Caption := CustomMessage('DescPatch');
    end;
  end;
end;
