<#
.SYNOPSIS
  Build AccommoEase with the values from .env

.EXAMPLE
  ./scripts/build.ps1                 # release APK
  ./scripts/build.ps1 appbundle       # release AAB for Google Play
  ./scripts/build.ps1 apk -DebugBuild      # debug APK
  ./scripts/build.ps1 all -SkipChecks # APK + AAB, skip analyze/test
#>
param(
  [ValidateSet('apk', 'appbundle', 'ios', 'ipa', 'web', 'windows', 'all')]
  [string]$Target = 'apk',
  [switch]$DebugBuild,
  [switch]$SkipChecks,
  [switch]$Clean
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

function Invoke-Step([string]$title, [scriptblock]$action) {
  Write-Host "`n==> $title" -ForegroundColor Cyan
  & $action
  if ($LASTEXITCODE -ne 0) {
    Write-Host "FAILED: $title" -ForegroundColor Red
    exit $LASTEXITCODE
  }
}

if (-not (Test-Path '.env')) {
  Write-Host 'ไม่พบไฟล์ .env  ให้คัดลอกจาก .env.example แล้วใส่ค่าให้ครบก่อน' -ForegroundColor Red
  exit 1
}
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
  Write-Host 'ไม่พบคำสั่ง flutter ใน PATH' -ForegroundColor Red
  exit 1
}

$mode = if ($DebugBuild) { 'debug' } else { 'release' }
$targets = if ($Target -eq 'all') { @('apk', 'appbundle') } else { @($Target) }

if ($Clean) { Invoke-Step 'flutter clean' { flutter clean } }
Invoke-Step 'flutter pub get' { flutter pub get }
Invoke-Step 'flutter gen-l10n' { flutter gen-l10n }

if (-not $SkipChecks) {
  Invoke-Step 'flutter analyze' { flutter analyze --no-fatal-infos --no-fatal-warnings }
  Invoke-Step 'flutter test' { flutter test }
}

foreach ($t in $targets) {
  $buildArgs = @('build', $t, "--$mode", '--dart-define-from-file=.env')
  if ($mode -eq 'release' -and $t -ne 'web') {
    $buildArgs += @('--obfuscate', '--split-debug-info=build/symbols')
  }
  Invoke-Step "flutter $($buildArgs -join ' ')" { flutter @buildArgs }
}

Write-Host "`nBuild เสร็จแล้ว ($mode)" -ForegroundColor Green
switch ($targets) {
  'apk'       { Write-Host '  APK : build/app/outputs/flutter-apk/' }
  'appbundle' { Write-Host '  AAB : build/app/outputs/bundle/' }
  'web'       { Write-Host '  Web : build/web/' }
  'windows'   { Write-Host '  Exe : build/windows/x64/runner/' }
}
if ($mode -eq 'release') {
  Write-Host '  เก็บโฟลเดอร์ build/symbols ไว้ใช้แปลง stack trace ตอนแอป crash' -ForegroundColor Yellow
}
