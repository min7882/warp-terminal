#Requires -Version 5.1
<#
.SYNOPSIS
    kmchoi 커스텀 Warp 설치/패치 스크립트

.DESCRIPTION
    스크립트와 같은 폴더에 warp.exe(필수)를 두고 실행하면 됩니다.

    - Warp 미설치 환경: 공식 Warp 설치 후 커스텀 패치 자동 적용
    - Warp 설치된 환경: 기존 바이너리 백업 후 커스텀 패치 적용

.NOTES
    배포 패키지 구성 (warp.exe 필수, 나머지 선택):
        warp-kmchoi-install.ps1
        warp.exe                  ← 커스텀 바이너리 (필수)
        conpty.dll                ← 런타임 파일 (선택)
        dxcompiler.dll
        dxil.dll
        msvcp140.dll
        vcruntime140.dll
        vcruntime140_1.dll
        x64\OpenConsole.exe

.EXAMPLE
    # 일반 실행
    .\warp-kmchoi-install.ps1

    # 공식 설치 파일을 직접 지정
    .\warp-kmchoi-install.ps1 -OfficialInstaller "C:\Downloads\warp-setup.exe"

    # 설치 후 바로 Warp 실행
    .\warp-kmchoi-install.ps1 -Launch
#>

[CmdletBinding()]
param(
    # 공식 Warp 설치 파일 경로 (미지정 시 자동 다운로드)
    [string]$OfficialInstaller = "",

    # 패치 완료 후 Warp 자동 실행
    [switch]$Launch
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ─── 설정 ────────────────────────────────────────────────────────────────────
$WARP_INSTALL_DIR  = "$env:LOCALAPPDATA\Programs\Warp"
$WARP_EXE          = "$WARP_INSTALL_DIR\warp.exe"
$BACKUP_KEEP_COUNT = 3    # 보관할 최대 백업 개수
$INSTALL_TIMEOUT   = 120  # 설치 완료 대기 최대 시간(초)

# 공식 설치 파일 다운로드 URL (Inno Setup, CURRENTUSER 스코프)
$OFFICIAL_DL_URL = "https://app.warp.dev/download/windows?arch=x86_64"
# ─────────────────────────────────────────────────────────────────────────────

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

# UTF-8 출력 설정
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)

# ─── 출력 헬퍼 ───────────────────────────────────────────────────────────────
function Write-Header {
    Write-Host ""
    Write-Host "  ╔══════════════════════════════════════════╗" -ForegroundColor DarkCyan
    Write-Host "  ║   Warp kmchoi 커스텀 설치/패치 스크립트  ║" -ForegroundColor Cyan
    Write-Host "  ╚══════════════════════════════════════════╝" -ForegroundColor DarkCyan
    Write-Host ""
}

function Write-Step  { param([string]$Msg) Write-Host "  ▶ $Msg" -ForegroundColor Cyan }
function Write-Ok    { param([string]$Msg) Write-Host "    ✓ $Msg" -ForegroundColor Green }
function Write-Warn  { param([string]$Msg) Write-Host "    ! $Msg" -ForegroundColor Yellow }
function Write-Fail  {
    param([string]$Msg)
    Write-Host ""
    Write-Host "  ✗ 오류: $Msg" -ForegroundColor Red
    Write-Host ""
    Read-Host "  Enter 키를 눌러 종료"
    exit 1
}
function Write-Divider { Write-Host "  ──────────────────────────────────────────" -ForegroundColor DarkGray }

# ─── Warp 프로세스 종료 ───────────────────────────────────────────────────────
function Stop-WarpProcess {
    $procs = Get-Process -Name "warp", "stable" -ErrorAction SilentlyContinue
    if (-not $procs) { return }

    Write-Step "실행 중인 Warp 종료 중..."
    $procs | Stop-Process -Force
    Start-Sleep -Milliseconds 800

    $still = Get-Process -Name "warp", "stable" -ErrorAction SilentlyContinue
    if ($still) {
        Write-Fail "Warp 프로세스 종료 실패. 작업 관리자에서 수동으로 종료 후 재시도하세요."
    }
    Write-Ok "Warp 종료 완료"
}

# ─── 파일 복사 + SHA256 검증 ─────────────────────────────────────────────────
function Copy-Verified {
    param([string]$Src, [string]$Dst)

    $parent = Split-Path -Parent $Dst
    if (-not (Test-Path $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    Copy-Item -LiteralPath $Src -Destination $Dst -Force

    $srcHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $Src).Hash
    $dstHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $Dst).Hash
    if ($srcHash -ne $dstHash) {
        Write-Fail "파일 복사 검증 실패: $(Split-Path -Leaf $Dst)"
    }
}

# ─── 오래된 백업 정리 ─────────────────────────────────────────────────────────
function Remove-OldBackups {
    $backups = Get-ChildItem -Path $WARP_INSTALL_DIR -Filter "warp.exe.backup_*" -ErrorAction SilentlyContinue |
               Sort-Object Name -Descending

    if ($backups.Count -gt $BACKUP_KEEP_COUNT) {
        $toRemove = $backups | Select-Object -Skip $BACKUP_KEEP_COUNT
        $toRemove | Remove-Item -Force
        Write-Ok "오래된 백업 $($toRemove.Count)개 삭제 (최근 $BACKUP_KEEP_COUNT 개 유지)"
    }
}

# ─── 패치 파일 목록 정의 ─────────────────────────────────────────────────────
function Get-PatchFiles {
    # warp.exe는 필수, 나머지는 스크립트 폴더에 있을 때만 복사
    $required = @("warp.exe")
    $optional = @(
        "conpty.dll",
        "dxcompiler.dll",
        "dxil.dll",
        "msvcp140.dll",
        "vcruntime140.dll",
        "vcruntime140_1.dll",
        "x64\OpenConsole.exe"
    )

    $files = [System.Collections.Generic.List[hashtable]]::new()

    foreach ($f in $required) {
        $src = Join-Path $ScriptDir $f
        if (-not (Test-Path $src)) {
            Write-Fail "필수 패치 파일 누락: $f`n  위치: $src"
        }
        $files.Add(@{ Src = $src; Dst = Join-Path $WARP_INSTALL_DIR $f; Name = $f })
    }

    foreach ($f in $optional) {
        $src = Join-Path $ScriptDir $f
        if (Test-Path $src) {
            $files.Add(@{ Src = $src; Dst = Join-Path $WARP_INSTALL_DIR $f; Name = $f })
        }
    }

    return $files
}

# ─── 패치 적용 ───────────────────────────────────────────────────────────────
function Apply-Patch {
    Write-Step "패치 파일 확인 중..."
    $files = Get-PatchFiles
    Write-Ok "패치 파일 $($files.Count)개 확인"

    Stop-WarpProcess

    # 기존 warp.exe 백업
    if (Test-Path $WARP_EXE) {
        $ts  = Get-Date -Format "yyyyMMdd_HHmmss"
        $bak = "$WARP_INSTALL_DIR\warp.exe.backup_$ts"
        Write-Step "기존 warp.exe 백업 중..."
        Copy-Verified $WARP_EXE $bak
        Write-Ok "백업 완료: warp.exe.backup_$ts"
        Remove-OldBackups
    }

    # 파일 복사
    Write-Step "패치 파일 적용 중..."
    foreach ($f in $files) {
        Copy-Verified $f.Src $f.Dst
        Write-Ok $f.Name
    }
}

# ─── 공식 Warp 신규 설치 ─────────────────────────────────────────────────────
function Install-OfficialWarp {
    $installerPath = ""

    # 1) 파라미터로 지정된 경우
    if ($OfficialInstaller -ne "" -and (Test-Path $OfficialInstaller)) {
        $installerPath = $OfficialInstaller
        Write-Ok "지정된 설치 파일 사용: $installerPath"

    # 2) 스크립트 폴더에 warp-official-installer.exe 가 있는 경우
    } elseif (Test-Path (Join-Path $ScriptDir "warp-official-installer.exe")) {
        $installerPath = Join-Path $ScriptDir "warp-official-installer.exe"
        Write-Ok "로컬 설치 파일 사용: $installerPath"

    # 3) winget 으로 설치 시도
    } elseif (Get-Command winget -ErrorAction SilentlyContinue) {
        Write-Step "winget으로 Warp 설치 중..."
        winget install --id Warp.Warp --silent --accept-package-agreements --accept-source-agreements
        if ($LASTEXITCODE -eq 0) {
            Write-Ok "winget 설치 완료"
            return
        }
        Write-Warn "winget 설치 실패 (exit: $LASTEXITCODE), 직접 다운로드로 전환"
    }

    # 4) 직접 다운로드
    if ($installerPath -eq "") {
        Write-Step "공식 설치 파일 다운로드 중..."
        Write-Warn "URL: $OFFICIAL_DL_URL"
        $installerPath = "$env:TEMP\warp-official-installer.exe"
        try {
            $ProgressPreference = "SilentlyContinue"
            Invoke-WebRequest -Uri $OFFICIAL_DL_URL -OutFile $installerPath -UseBasicParsing
            $ProgressPreference = "Continue"
            Write-Ok "다운로드 완료"
        } catch {
            Write-Fail "다운로드 실패: $_`n`n  수동 해결 방법:`n  1) https://www.warp.dev/download 에서 설치 파일 다운로드`n  2) 스크립트와 같은 폴더에 'warp-official-installer.exe' 로 저장`n  3) 스크립트 재실행"
        }
    }

    # Inno Setup 자동 설치 (CURRENTUSER 스코프, 다이얼로그 없음)
    Write-Step "공식 Warp 설치 중 (자동 모드)..."
    $proc = Start-Process -FilePath $installerPath `
                          -ArgumentList "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /CURRENTUSER" `
                          -PassThru -Wait
    if ($proc.ExitCode -ne 0 -and $proc.ExitCode -ne 1223) {
        Write-Fail "공식 설치 실패 (exit code: $($proc.ExitCode))"
    }

    # 설치 완료 대기
    Write-Step "설치 완료 대기 중..."
    $elapsed = 0
    while (-not (Test-Path $WARP_EXE) -and $elapsed -lt $INSTALL_TIMEOUT) {
        Start-Sleep -Seconds 2
        $elapsed += 2
        Write-Host "." -NoNewline
    }
    Write-Host ""

    if (-not (Test-Path $WARP_EXE)) {
        Write-Fail "설치 후 warp.exe를 찾을 수 없습니다. ($WARP_EXE)"
    }
    Write-Ok "공식 Warp 설치 완료"
}

# ─── 설치 정보 출력 ──────────────────────────────────────────────────────────
function Show-InstalledInfo {
    if (-not (Test-Path $WARP_EXE)) { return }
    $item = Get-Item -LiteralPath $WARP_EXE
    $hash = (Get-FileHash -Algorithm SHA256 -LiteralPath $WARP_EXE).Hash
    Write-Host ""
    Write-Host "  설치된 warp.exe 정보:" -ForegroundColor DarkGray
    Write-Host "    크기  : $([math]::Round($item.Length / 1MB, 1)) MB" -ForegroundColor DarkGray
    Write-Host "    수정일: $($item.LastWriteTime)" -ForegroundColor DarkGray
    Write-Host "    SHA256: $($hash.Substring(0,16))..." -ForegroundColor DarkGray
}

# ─── 메인 ────────────────────────────────────────────────────────────────────
Write-Header

$isInstalled = Test-Path $WARP_EXE

if ($isInstalled) {
    Write-Host "  [패치 모드]  기존 Warp 설치본이 감지됐습니다." -ForegroundColor Yellow
    Write-Host "               기존 warp.exe를 백업하고 커스텀 패치를 적용합니다." -ForegroundColor DarkGray
} else {
    Write-Host "  [신규 설치]  Warp가 설치되어 있지 않습니다." -ForegroundColor Cyan
    Write-Host "               공식 Warp를 설치한 후 커스텀 패치를 적용합니다." -ForegroundColor DarkGray
}

Write-Divider
Write-Host ""

if (-not $isInstalled) {
    Install-OfficialWarp
    Write-Host ""
    Write-Divider
    Write-Host ""
}

Apply-Patch

Show-InstalledInfo

Write-Host ""
Write-Divider
if ($Launch) {
    Write-Host ""
    Write-Step "Warp 실행 중..."
    Start-Process -FilePath $WARP_EXE -WorkingDirectory $WARP_INSTALL_DIR
    Write-Ok "실행 완료"
}
Write-Host ""
Write-Host "  완료! 시작 메뉴에서 Warp를 검색해 실행하세요." -ForegroundColor Green
Write-Host ""
Read-Host "  Enter 키를 눌러 종료"
