#!/usr/bin/env bash
# Build AccommoEase with the values from .env
#
#   ./scripts/build.sh                  # release APK
#   ./scripts/build.sh appbundle        # release AAB for Google Play
#   ./scripts/build.sh apk --debug      # debug APK
#   ./scripts/build.sh all --skip-checks
set -euo pipefail

cd "$(dirname "$0")/.."

target="apk"
mode="release"
skip_checks=false
clean=false

for arg in "$@"; do
  case "$arg" in
    apk|appbundle|ios|ipa|web|windows|macos|linux|all) target="$arg" ;;
    --debug) mode="debug" ;;
    --skip-checks) skip_checks=true ;;
    --clean) clean=true ;;
    -h|--help) sed -n '2,8p' "$0"; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 1 ;;
  esac
done

step() { printf '\n\033[36m==> %s\033[0m\n' "$*"; "$@"; }

if [[ ! -f .env ]]; then
  echo "ไม่พบไฟล์ .env  ให้คัดลอกจาก .env.example แล้วใส่ค่าให้ครบก่อน" >&2
  exit 1
fi
command -v flutter >/dev/null || { echo "ไม่พบคำสั่ง flutter ใน PATH" >&2; exit 1; }

targets=("$target")
[[ "$target" == "all" ]] && targets=(apk appbundle)

$clean && step flutter clean
step flutter pub get
step flutter gen-l10n

if ! $skip_checks; then
  step flutter analyze --no-fatal-infos --no-fatal-warnings
  step flutter test
fi

for t in "${targets[@]}"; do
  args=(build "$t" "--$mode" --dart-define-from-file=.env)
  if [[ "$mode" == "release" && "$t" != "web" ]]; then
    args+=(--obfuscate --split-debug-info=build/symbols)
  fi
  step flutter "${args[@]}"
done

printf '\n\033[32mBuild เสร็จแล้ว (%s)\033[0m\n' "$mode"
[[ "$mode" == "release" ]] && echo "เก็บโฟลเดอร์ build/symbols ไว้ใช้แปลง stack trace ตอนแอป crash"
