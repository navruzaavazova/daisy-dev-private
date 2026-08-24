#!/usr/bin/env bash
#
# build_ipa.sh — релизная сборка IPA (локально или в CI).
# Кладём в scripts/build_ipa.sh, chmod +x scripts/build_ipa.sh
#
set -euo pipefail

usage() {
  cat <<'EOF'
build_ipa.sh — релизная сборка IPA для App Store Connect.

  --flavor <name>          flavor сборки
  --build-name <1.4.0>     CFBundleShortVersionString
  --build-number <87>      CFBundleVersion
  --env <file>             dart-define-from-file (по умолчанию secrets.json)
  --export-method <m>      app-store-connect | app-store | ad-hoc | development
  --export-options <plist> ios/ExportOptions.plist (manual signing) — взаимоисключающе с --export-method
  --no-clean               пропустить flutter clean
  --pods-update            pod install --repo-update
  --obfuscate              --obfuscate --split-debug-info
  --validate               altool --validate-app, без заливки
  --upload                 altool --upload-app (подразумевает --validate)
  --ci                     режим CI: без clean, без Transporter/Finder, вывод в GITHUB_OUTPUT

Примеры:
  ./scripts/build_ipa.sh --build-name 1.4.0 --build-number 87
  ./scripts/build_ipa.sh --flavor prod --env .env.prod --pods-update
  ./scripts/build_ipa.sh --ci --upload --export-options ios/ExportOptions.plist
EOF
}

# ---------- параметры по умолчанию ----------
FLUTTER="${FLUTTER_BIN:-flutter}"          # для fvm: FLUTTER_BIN="fvm flutter" ./scripts/build_ipa.sh
EXPORT_METHOD=""                           # определяется ниже, после проверки Flutter
EXPORT_OPTIONS=""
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
CI_MODE=0

log()  { printf "\033[1;34m▸ %s\033[0m\n" "$*"; }
warn() { printf "\033[1;33m! %s\033[0m\n" "$*" >&2; }
fail() {
  printf "\033[1;31m✗ %s\033[0m\n" "$*" >&2
  [[ $CI_MODE -eq 1 ]] && echo "::error::$*"
  exit 1
}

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
    --upload)          UPLOAD=1; VALIDATE=1; shift ;;
    --ci)              CI_MODE=1; CLEAN=0; shift ;;   # раннер и так чистый — clean только жжёт минуты
    -h|--help)         usage; exit 0 ;;
    *)                 fail "Неизвестный аргумент: $1" ;;
  esac
done

if [[ -n "$EXPORT_OPTIONS" && -n "$EXPORT_METHOD" ]]; then
  fail "--export-options и --export-method взаимоисключающи: plist уже содержит method."
fi

# ---------- проверки окружения ----------
[[ "$(uname -s)" == "Darwin" ]] || fail "Сборка IPA возможна только на macOS."
command -v xcodebuild >/dev/null || fail "Не найден xcodebuild. Проверь xcode-select -p."
$FLUTTER --version >/dev/null 2>&1 || fail "Не найден Flutter ($FLUTTER)."

if [[ -z "$EXPORT_OPTIONS" && -z "$EXPORT_METHOD" ]]; then
  if $FLUTTER build ipa -h 2>&1 | grep -q "app-store-connect"; then
    EXPORT_METHOD="app-store-connect"
  else
    EXPORT_METHOD="app-store"     # Flutter < 3.24
  fi
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
[[ -f pubspec.yaml ]] || fail "pubspec.yaml не найден в $ROOT."

# Сборка без ключей — рабочее приложение с мёртвым пейволом: SDK не поднимается,
# presentPaywall возвращает notPresented, а понять это можно только по TestFlight.
# Лучше упасть здесь.
[[ -f "$ENV_FILE" ]] || fail "Не найден файл окружения '$ENV_FILE' — без него сборка уедет без REVENUECAT_IOS_API_KEY. Укажи --env <файл>."
grep -q "REVENUECAT_IOS_API_KEY" "$ENV_FILE" || fail "В '$ENV_FILE' нет REVENUECAT_IOS_API_KEY — пейвол в сборке не откроется."

[[ -n "$EXPORT_OPTIONS" && ! -f "$EXPORT_OPTIONS" ]] && fail "Не найден '$EXPORT_OPTIONS'."

# ---------- проверка подписи (падение здесь дешевле, чем через 20 минут на exportArchive) ----------
# Гоняем не только в CI: локально ровно эта проверка ловит истёкший distribution-сертификат
# до того, как Xcode честно соберёт архив и умрёт на экспорте.
if [[ -n "$EXPORT_OPTIONS" || $CI_MODE -eq 1 ]]; then
  log "Проверка code signing"

  # 1) distribution-сертификат: нужен с приватным ключом и живым сроком.
  #    find-identity -v показывает только валидные, поэтому истёкший выглядит как отсутствующий —
  #    разбираем эти два случая отдельно, иначе диагноз уводит не туда.
  if ! security find-identity -v -p codesigning | grep -qE "Apple Distribution|iPhone Distribution"; then
    EXPIRED_UNTIL="$(security find-certificate -a -c "Apple Distribution" -p 2>/dev/null \
                     | openssl x509 -noout -enddate 2>/dev/null | cut -d= -f2 || true)"
    if [[ -n "$EXPIRED_UNTIL" ]]; then
      fail "Distribution-сертификат в keychain есть, но истёк ($EXPIRED_UNTIL). Перевыпусти: Xcode → Settings → Accounts → Manage Certificates → + → Apple Distribution."
    fi
    if [[ $CI_MODE -eq 1 ]]; then
      fail "В keychain нет distribution-сертификата. Проверь шаг import-codesign-certs."
    fi
    fail "В keychain нет distribution-сертификата. Создай его: Xcode → Settings → Accounts → Manage Certificates → + → Apple Distribution."
  fi

  # 2) профиль, который требует plist: должен быть установлен, жив и быть App Store, а не development.
  if [[ -n "$EXPORT_OPTIONS" ]]; then
    WANT="$(/usr/libexec/PlistBuddy -c 'Print :provisioningProfiles' "$EXPORT_OPTIONS" 2>/dev/null \
            | sed -n 's/^ *[^ =]* = //p' | head -n1)"
    [[ -n "$WANT" ]] || fail "В '$EXPORT_OPTIONS' нет ключа provisioningProfiles."

    # Xcode 16+ переехал на UserData; на машинах со старым Xcode профили лежат по-старому
    PROFILE_DIRS=(
      "$HOME/Library/Developer/Xcode/UserData/Provisioning Profiles"
      "$HOME/Library/MobileDevice/Provisioning Profiles"
    )
    TMP_PROFILE="$(mktemp -t profile)"
    NOW_TS=$(date +%s)
    FOUND=0
    AVAILABLE=""

    for DIR in "${PROFILE_DIRS[@]}"; do
      [[ -d "$DIR" ]] || continue
      for P in "$DIR"/*.mobileprovision; do
        [[ -e "$P" ]] || continue
        security cms -D -i "$P" > "$TMP_PROFILE" 2>/dev/null || continue

        PNAME="$(/usr/libexec/PlistBuddy -c 'Print :Name' "$TMP_PROFILE" 2>/dev/null || echo '')"
        EXP="$(/usr/libexec/PlistBuddy -c 'Print :ExpirationDate' "$TMP_PROFILE" 2>/dev/null || echo '')"
        EXP_TS=$(date -j -f "%a %b %d %T %Z %Y" "$EXP" +%s 2>/dev/null || echo 0)

        (( EXP_TS > 0 && EXP_TS < NOW_TS )) && continue
        # ProvisionedDevices есть только у development/ad-hoc — для App Store такой не годится
        /usr/libexec/PlistBuddy -c 'Print :ProvisionedDevices' "$TMP_PROFILE" >/dev/null 2>&1 && continue

        [[ "$AVAILABLE" == *"• $PNAME"$'\n'* ]] || AVAILABLE+="    • $PNAME"$'\n'

        if [[ "$PNAME" == "$WANT" ]]; then
          FOUND=1
          if (( EXP_TS > 0 )); then
            DAYS=$(( (EXP_TS - NOW_TS) / 86400 ))
            (( DAYS < 21 )) && warn "Профиль '$PNAME' истекает через $DAYS дн. — пора перевыпускать."
          fi
        fi
      done
    done
    rm -f "$TMP_PROFILE"

    if [[ $FOUND -eq 0 ]]; then
      printf "\033[1;31m✗ Профиль '%s' (из %s) не установлен, истёк или не App Store.\033[0m\n" "$WANT" "$EXPORT_OPTIONS" >&2
      printf "  Живые App Store профили на этой машине:\n%s" "${AVAILABLE:-    (ни одного)$(echo)}" >&2
      fail "Поправь имя в plist, либо собирай через automatic signing: --export-method app-store"
    fi
  fi
fi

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
ARGS=(build ipa --release)
if [[ -n "$EXPORT_OPTIONS" ]]; then
  ARGS+=(--export-options-plist "$EXPORT_OPTIONS")
else
  ARGS+=(--export-method "$EXPORT_METHOD")
fi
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

IPA_SIZE="$(du -h "$IPA" | cut -f1)"
log "Готово: $IPA ($IPA_SIZE)"

if [[ $CI_MODE -eq 1 && -n "${GITHUB_OUTPUT:-}" ]]; then
  echo "ipa_path=$IPA"   >> "$GITHUB_OUTPUT"
  echo "ipa_size=$IPA_SIZE" >> "$GITHUB_OUTPUT"
fi
if [[ $CI_MODE -eq 1 && -n "${GITHUB_STEP_SUMMARY:-}" ]]; then
  {
    echo "### iOS build"
    echo ""
    echo "| | |"
    echo "|---|---|"
    echo "| Версия | ${BUILD_NAME:-—} (${BUILD_NUMBER:-—}) |"
    echo "| IPA | \`$(basename "$IPA")\` — $IPA_SIZE |"
    echo "| Обфускация | $([[ $OBFUSCATE -eq 1 ]] && echo да || echo нет) |"
  } >> "$GITHUB_STEP_SUMMARY"
fi

# ---------- validate / upload ----------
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
    [[ $CI_MODE -eq 1 && -n "${GITHUB_STEP_SUMMARY:-}" ]] && \
      echo "| TestFlight | загружен, ждёт обработки |" >> "$GITHUB_STEP_SUMMARY"
    exit 0
  fi
fi

# ---------- отдать в Transporter (только локально) ----------
if [[ $CI_MODE -eq 0 ]]; then
  if [[ -d "/Applications/Transporter.app" ]]; then
    log "Открываю Transporter — перетащи туда IPA."
    open -a Transporter
  fi
  open -R "$IPA"
fi
