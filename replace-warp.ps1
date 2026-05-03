param(
    [switch]$Build,
    [switch]$Run,
    [switch]$Restore
)

# replace-warp.ps1
# 개인화한 Warp 바이너리로 설치본 교체
# 실행 전 Warp를 완전히 종료해야 합니다.

$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[Console]::InputEncoding = $Utf8NoBom
[Console]::OutputEncoding = $Utf8NoBom
$OutputEncoding = $Utf8NoBom

$REPO_ROOT = "C:\kmchoi\develop\Project\warp-terminal"
$TARGET_RELEASE = "$REPO_ROOT\target\release"
$WINDOWS_ASSETS = "$REPO_ROOT\app\assets\windows\x64"
$WARP_DIR  = "C:\Users\goodt\AppData\Local\Programs\Warp"
$WARP_EXE  = "$WARP_DIR\warp.exe"
$WARP_BAK  = "$WARP_DIR\warp.exe.bak"
$BUILD_OUT = "$TARGET_RELEASE\stable.exe"

function Stop-If-Warp-Running {
    $running = Get-Process -Name "warp", "stable" -ErrorAction SilentlyContinue
    if ($running) {
        Write-Host "Warp 프로세스 강제 종료 중.." -ForegroundColor Yellow
        $running | Format-Table Name, Id, Path
        $running | Stop-Process -Force
        Start-Sleep -Milliseconds 500
        $still = Get-Process -Name "warp", "stable" -ErrorAction SilentlyContinue
        if ($still) {
            Write-Error "프로세스 종료 실패. 수동으로 종료 후 다시 실행하세요."
            exit 1
        }
        Write-Host "  종료 완료." -ForegroundColor Green
    }
}

function Copy-Checked {
    param(
        [Parameter(Mandatory=$true)][string]$Source,
        [Parameter(Mandatory=$true)][string]$Destination
    )

    if (-Not (Test-Path -LiteralPath $Source)) {
        Write-Error "복사 원본이 없습니다: $Source"
        exit 1
    }

    $parent = Split-Path -Parent $Destination
    if (-Not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    Copy-Item -LiteralPath $Source -Destination $Destination -Force

    $sourceHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $Source).Hash
    $destHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $Destination).Hash
    if ($sourceHash -ne $destHash) {
        Write-Error "복사 검증 실패: $Destination"
        Write-Error "source=$sourceHash"
        Write-Error "dest=$destHash"
        exit 1
    }
}

function Show-Installed-Binary {
    $item = Get-Item -LiteralPath $WARP_EXE
    $hash = (Get-FileHash -Algorithm SHA256 -LiteralPath $WARP_EXE).Hash
    Write-Host "설치본 확인:" -ForegroundColor Cyan
    Write-Host "  Path: $($item.FullName)"
    Write-Host "  Size: $($item.Length)"
    Write-Host "  Time: $($item.LastWriteTime)"
    Write-Host "  SHA256: $hash"
}

if ($Restore) {
    Stop-If-Warp-Running
    if (-Not (Test-Path -LiteralPath $WARP_BAK)) {
        Write-Error "복구할 백업 파일이 없습니다: $WARP_BAK"
        exit 1
    }

    Write-Host "백업 바이너리로 복구 중.." -ForegroundColor Cyan
    Copy-Checked -Source $WARP_BAK -Destination $WARP_EXE
    Show-Installed-Binary
    Write-Host "복구 완료." -ForegroundColor Green
    exit 0
}

if ($Build) {
    Write-Host "stable release 빌드 중.." -ForegroundColor Cyan
    Push-Location $REPO_ROOT
    try {
        cargo build --release --bin stable
        if ($LASTEXITCODE -ne 0) {
            Write-Error "cargo build 실패: exit code $LASTEXITCODE"
            exit $LASTEXITCODE
        }
    } finally {
        Pop-Location
    }
}

# 1. 빌드 결과물 존재 확인
if (-Not (Test-Path -LiteralPath $BUILD_OUT)) {
    Write-Error "빌드 결과물이 없습니다: $BUILD_OUT"
    Write-Error "먼저 'cargo build --release --bin stable' 를 실행하세요."
    exit 1
}

# 2. Warp 프로세스 실행 여부 확인
Stop-If-Warp-Running

# 3. 기존 바이너리 백업 (최초 1회)
if (-Not (Test-Path -LiteralPath $WARP_BAK)) {
    Write-Host "기존 warp.exe 백업 중.." -ForegroundColor Cyan
    Copy-Checked -Source $WARP_EXE -Destination $WARP_BAK
    Write-Host "  백업 완료: $WARP_BAK" -ForegroundColor Green
} else {
    Write-Host "기존 백업 파일 있음, 백업 생략: $WARP_BAK" -ForegroundColor Yellow
}

# 4. 바이너리 교체
Write-Host "개인화 바이너리 교체 중.." -ForegroundColor Cyan
Copy-Checked -Source $BUILD_OUT -Destination $WARP_EXE
Write-Host "  교체 완료: $WARP_EXE" -ForegroundColor Green

# 5. Windows 런타임 파일 동기화
Write-Host "Windows 런타임 파일 동기화 중.." -ForegroundColor Cyan
$runtimeFiles = @(
    @{ Source = "$TARGET_RELEASE\conpty.dll"; Destination = "$WARP_DIR\conpty.dll" },
    @{ Source = "$TARGET_RELEASE\dxcompiler.dll"; Destination = "$WARP_DIR\dxcompiler.dll" },
    @{ Source = "$TARGET_RELEASE\dxil.dll"; Destination = "$WARP_DIR\dxil.dll" },
    @{ Source = "$TARGET_RELEASE\x64\OpenConsole.exe"; Destination = "$WARP_DIR\x64\OpenConsole.exe" },
    @{ Source = "$WINDOWS_ASSETS\msvcp140.dll"; Destination = "$WARP_DIR\msvcp140.dll" },
    @{ Source = "$WINDOWS_ASSETS\vcruntime140.dll"; Destination = "$WARP_DIR\vcruntime140.dll" },
    @{ Source = "$WINDOWS_ASSETS\vcruntime140_1.dll"; Destination = "$WARP_DIR\vcruntime140_1.dll" }
)

foreach ($file in $runtimeFiles) {
    Copy-Checked -Source $file.Source -Destination $file.Destination
    Write-Host "  동기화 완료: $($file.Destination)" -ForegroundColor Green
}

Show-Installed-Binary

if ($Run) {
    Write-Host "Warp 실행 중.." -ForegroundColor Cyan
    Start-Process -FilePath $WARP_EXE -WorkingDirectory $WARP_DIR -WindowStyle Hidden
}

Write-Host ""
Write-Host "완료! 시작 메뉴에서 'Warp' 를 검색해 실행하세요." -ForegroundColor Green
