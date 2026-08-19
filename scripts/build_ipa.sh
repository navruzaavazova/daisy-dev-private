#!/usr/bin/env bash
#
# build_ipa.sh — релизная сборка IPA для заливки через Transporter / App Store Connect.
# Кладём в scripts/build_ipa.sh, chmod +x scripts/build_ipa.sh
#
# Примеры:
#   ./scripts/build_ipa.sh
#   ./scripts/build_ipa.sh --build-name 1.4.0 --build-number 87
#   ./scripts/build_ipa.sh --flavor prod --env .env.prod --pods-update
#   ./scripts/build_ipa.sh --validate        # прогнать проверку ASC, но не грузить
#   ./scripts/build_ipa.sh --upload          # залить через altool, минуя Transporter
#
set -euo pipefail

# ---------- параметры по умолчанию ----------
FLUTTER="${FLUTTER_BIN:-flutter}"          # для fvm: FLUTTER_BIN="fvm flutter" ./scripts/build_ipa.sh
if $FLUTTER build ipa -h 2>&1 | grep -q "app-store-connect"; then
  EXPORT_METHOD="${EXPORT_METHOD:-app-store-connect}"
else
  EXPORT_METHOD="${EXPORT_METHOD:-app-store}"
fi # Flutter < 3.24 -> app-store
EXPORT_OPTIONS=""                          # путь к ios/ExportOptions.plist (manual signing)
FLAVOR=""
BUILD_NAME=""
BUILD_NUMBER=""
# Дефолт — secrets.json: без него в бинарь не попадает REVENUECAT_IOS_API_KEY,
# и пейвол молча не показывается (SDK остаётся несконфигурированным).
ENV_FILE="${ENV_FILE:-secrets.json}"
CLEAN=1
PODS_UPDATE=0
OBFUSCATE=0
VALIDATE=0
UPLOAD=0

log()  { printf "\033[1;34m▸ %s\033[0m\n" "$*"; }
fail() { printf "\033[1;31m✗ %s\033[0m\n" "$*" >&2; exit 1; }

# ---------- разбор аргументов ----------
while [[ $# -gt 0 ]]; do
  case "$1" in
    --flavor)          FLAVOR="$2"; shift 2 ;;
    --build-name)      BUILD_NAME="$2"; shift 2 ;;
    --build-number)    BUILD_NUMBER="$2"; shift 2 ;;
    --env)             ENV_FILE="$2"; shift 2 ;;
    --export-method)   EXPORT_METHOD="$2"; shift 2 ;;
    --export-options)  EXPORT_OPTIONS="$2"; shift 2 ;;
    --no-clean)        CLEAN=0; shift ;;
    --pods-update)     PODS_UPDATE=1; shift ;;
    --obfuscate)       OBFUSCATE=1; shift ;;
    --validate)        VALIDATE=1; shift ;;
    --upload)          UPLOAD=1; shift ;;
    -h|--help)         sed -n '3,12p' "$0"; exit 0 ;;
    *)                 fail "Неизвестный аргумент: $1" ;;
  esac
done

# ---------- проверки окружения ----------
[[ "$(uname -s)" == "Darwin" ]] || fail "Сборка IPA возможна только на macOS."
command -v xcodebuild >/dev/null || fail "Не найден xcodebuild. Проверь xcode-select -p."
$FLUTTER --version >/dev/null 2>&1 || fail "Не найден Flutter ($FLUTTER)."

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
[[ -f pubspec.yaml ]] || fail "pubspec.yaml не найден в $ROOT."

# Сборка без ключей — рабочее приложение с мёртвым пейволом: SDK не поднимается,
# presentPaywall возвращает notPresented, а понять это можно только по TestFlight.
# Лучше упасть здесь.
[[ -f "$ENV_FILE" ]] || fail "Не найден файл окружения '$ENV_FILE' — без него сборка уедет без REVENUECAT_IOS_API_KEY. Укажи --env <файл>."
grep -q "REVENUECAT_IOS_API_KEY" "$ENV_FILE" || fail "В '$ENV_FILE' нет REVENUECAT_IOS_API_KEY — пейвол в сборке не откроется."

# ---------- подготовка ----------
if [[ $CLEAN -eq 1 ]]; then
  log "flutter clean"
  $FLUTTER clean
fi

log "flutter pub get"
$FLUTTER pub get

log "pod install"
pushd ios >/dev/null
if [[ $PODS_UPDATE -eq 1 ]]; then
  pod install --repo-update
else
  pod install
fi
popd >/dev/null

# ---------- сборка ----------
ARGS=(build ipa --release --export-method "$EXPORT_METHOD")
[[ -n "$EXPORT_OPTIONS" ]] && ARGS=(build ipa --release --export-options-plist "$EXPORT_OPTIONS")
[[ -n "$FLAVOR"       ]] && ARGS+=(--flavor "$FLAVOR")
[[ -n "$BUILD_NAME"   ]] && ARGS+=(--build-name "$BUILD_NAME")
[[ -n "$BUILD_NUMBER" ]] && ARGS+=(--build-number "$BUILD_NUMBER")
[[ -n "$ENV_FILE"     ]] && ARGS+=(--dart-define-from-file "$ENV_FILE")
if [[ $OBFUSCATE -eq 1 ]]; then
  SYMBOLS="build/symbols/ios-$(date +%Y%m%d-%H%M%S)"
  mkdir -p "$SYMBOLS"
  ARGS+=(--obfuscate --split-debug-info="$SYMBOLS")
fi

log "flutter ${ARGS[*]}"
$FLUTTER "${ARGS[@]}"

IPA="$(ls -t build/ios/ipa/*.ipa 2>/dev/null | head -n1)" || true
[[ -n "${IPA:-}" ]] || fail "IPA не найден в build/ios/ipa — смотри лог экспорта выше."

log "Готово: $IPA ($(du -h "$IPA" | cut -f1))"

# ---------- validate / upload (опционально) ----------
if [[ $VALIDATE -eq 1 || $UPLOAD -eq 1 ]]; then
  : "${ASC_KEY_ID:?Нужен ASC_KEY_ID (ключ App Store Connect API)}"
  : "${ASC_ISSUER_ID:?Нужен ASC_ISSUER_ID}"
  # .p8 должен лежать в ~/.appstoreconnect/private_keys/AuthKey_${ASC_KEY_ID}.p8

  log "altool --validate-app"
  xcrun altool --validate-app -f "$IPA" -t ios \
    --apiKey "$ASC_KEY_ID" --apiIssuer "$ASC_ISSUER_ID"

  if [[ $UPLOAD -eq 1 ]]; then
    log "altool --upload-app"
    xcrun altool --upload-app -f "$IPA" -t ios \
      --apiKey "$ASC_KEY_ID" --apiIssuer "$ASC_ISSUER_ID"
    log "Билд ушёл в App Store Connect, обработка ~5–30 мин."
    exit 0
  fi
fi

# ---------- отдать в Transporter ----------
if [[ -d "/Applications/Transporter.app" ]]; then
  log "Открываю Transporter — перетащи туда IPA."
  open -a Transporter
fi
open -R "$IPA"
