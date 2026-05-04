#Requires -Version 5.1
<#
.SYNOPSIS
    warp-kmchoi-setup.exe 인스톨러 빌드 스크립트
.DESCRIPTION
    1. target/release 에서 warp.exe 및 런타임 파일 복사
    2. Inno Setup으로 단일 설치 EXE 컴파일
    3. Output\warp-kmchoi-setup.exe 생성
.EXAMPLE
    .\build-installer.ps1
#>

[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)

$RepoRoot    = Split-Path -Parent $PSScriptRoot
$ReleaseDir  = "$RepoRoot\target\release"
$InstallerDir = $PSScriptRoot
$IssFile     = "$InstallerDir\warp-kmchoi-setup.iss"
$OutputExe   = "$InstallerDir\Output\warp-kmchoi-setup.exe"

# Inno Setup 컴파일러 경로 탐색
$IsccPaths = @(
    "C:\Program Files (x86)\Inno Setup 6\ISCC.exe",
    "C:\Program Files\Inno Setup 6\ISCC.exe",
    (Get-Command iscc -ErrorAction SilentlyContinue)?.Source
) | Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1

function Write-Step { param($msg) Write-Host "  ▶ $msg" -ForegroundColor Cyan }
function Write-Ok   { param($msg) Write-Host "    ✓ $msg" -ForegroundColor Green }
function Write-Fail { param($msg) Write-Host "  ✗ $msg" -ForegroundColor Red; exit 1 }

Write-Host ""
Write-Host "  warp-kmchoi-setup.exe 빌드" -ForegroundColor White
Write-Host "  ─────────────────────────────────" -ForegroundColor DarkGray
Write-Host ""

# ── 1. 빌드 결과물 확인 ──────────────────────────────────────────────
Write-Step "빌드 결과물 확인..."
if (-not (Test-Path "$ReleaseDir\stable.exe")) {
    Write-Fail "stable.exe 없음. 먼저 'cargo build --release --bin stable' 실행 필요`n  경로: $ReleaseDir\stable.exe"
}
Write-Ok "stable.exe 확인"

# ── 2. installer 폴더로 파일 복사 ────────────────────────────────────
Write-Step "런타임 파일 복사..."

$CopyMap = @{
    "$ReleaseDir\stable.exe"            = "$InstallerDir\warp.exe"
    "$ReleaseDir\conpty.dll"            = "$InstallerDir\conpty.dll"
    "$ReleaseDir\dxcompiler.dll"        = "$InstallerDir\dxcompiler.dll"
    "$ReleaseDir\dxil.dll"              = "$InstallerDir\dxil.dll"
    "$ReleaseDir\x64\OpenConsole.exe"   = "$InstallerDir\x64\OpenConsole.exe"
}

# Windows assets (VC++ 런타임)
$WindowsAssets = "$RepoRoot\app\assets\windows\x64"
$VcrtFiles = @("msvcp140.dll","vcruntime140.dll","vcruntime140_1.dll")
foreach ($f in $VcrtFiles) {
    $CopyMap["$WindowsAssets\$f"] = "$InstallerDir\$f"
}

foreach ($src in $CopyMap.Keys) {
    $dst = $CopyMap[$src]
    if (Test-Path $src) {
        $dstDir = Split-Path -Parent $dst
        if (-not (Test-Path $dstDir)) { New-Item -ItemType Directory -Path $dstDir -Force | Out-Null }
        Copy-Item -LiteralPath $src -Destination $dst -Force
        Write-Ok (Split-Path -Leaf $src)
    } else {
        Write-Host "    - 스킵 (없음): $(Split-Path -Leaf $src)" -ForegroundColor DarkGray
    }
}

# ── 3. Inno Setup 컴파일 ─────────────────────────────────────────────
Write-Step "Inno Setup 컴파일러 확인..."
if (-not $IsccPaths) {
    Write-Fail "Inno Setup을 찾을 수 없습니다.`n  설치: https://jrsoftware.org/isdl.php"
}
Write-Ok "ISCC: $IsccPaths"

Write-Step "인스톨러 컴파일 중..."
& $IsccPaths $IssFile
if ($LASTEXITCODE -ne 0) {
    Write-Fail "Inno Setup 컴파일 실패 (exit: $LASTEXITCODE)"
}

# ── 4. 결과 확인 ─────────────────────────────────────────────────────
if (-not (Test-Path $OutputExe)) {
    Write-Fail "출력 파일이 생성되지 않았습니다: $OutputExe"
}

$info = Get-Item $OutputExe
Write-Host ""
Write-Host "  ─────────────────────────────────" -ForegroundColor DarkGray
Write-Host "  완료: $($info.FullName)" -ForegroundColor Green
Write-Host "  크기: $([math]::Round($info.Length / 1MB, 1)) MB" -ForegroundColor DarkGray
Write-Host ""
