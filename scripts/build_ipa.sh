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
  --geofence-demo          DEMO-сборка, не для App Store: --dart-define=GEOFENCE_DEMO=true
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
GEOFENCE_DEMO=0
# Литерал из FeatureFlags.geofenceDemoMarker (modules/common_base): есть в AOT-снапшоте
# только при GEOFENCE_DEMO=true.
GEOFENCE_DEMO_MARKER="DAISY_GEOFENCE_DEMO_BUILD"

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
    --geofence-demo)   GEOFENCE_DEMO=1; shift ;;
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

# Демо-флаг включается только явным --geofence-demo. Из файла окружения (в CI это секрет
# DART_DEFINES_B64) он приходить не должен: иначе обычная сборка молча станет демо.
if grep -q "GEOFENCE_DEMO" "$ENV_FILE"; then
  fail "В '$ENV_FILE' встречается GEOFENCE_DEMO — убери его: демо-сборка включается только аргументом --geofence-demo."
fi

[[ -n "$EXPORT_OPTIONS" && ! -f "$EXPORT_OPTIONS" ]] && fail "Не найден '$EXPORT_OPTIONS'."

# ---------- проверка подписи (падение здесь дешевле, чем через 20 минут на exportArchive) ----------
# Гоняем не только в CI: локально ровно эта проверка ловит истёкший сертификат и профиль,
# который не подходит под manual signing, до того как Xcode честно соберёт архив и умрёт на экспорте.
if [[ -n "$EXPORT_OPTIONS" || $CI_MODE -eq 1 ]]; then
  log "Проверка code signing"

  # Один разбор профиля вместо пяти вызовов PlistBuddy: имя, срок, managed, тип, сертификаты.
  # Дату считаем здесь, а не через date -j: PlistBuddy печатает зону как «+05», и %Z её не берёт.
  # Формат вывода: name \t expires_ts \t managed \t has_devices \t sha1,sha1
  _profile_info() {
    python3 -c '
import datetime, hashlib, plistlib, subprocess, sys
raw = subprocess.run(["security", "cms", "-D", "-i", sys.argv[1]], capture_output=True).stdout
d = plistlib.loads(raw)
exp = d.get("ExpirationDate")
ts = int(exp.replace(tzinfo=datetime.timezone.utc).timestamp()) if exp else 0
hashes = [hashlib.sha1(c).hexdigest().upper() for c in d.get("DeveloperCertificates", [])]
print("\t".join([
    d.get("Name", ""),
    str(ts),
    "true" if d.get("IsXcodeManaged") else "false",
    "true" if "ProvisionedDevices" in d else "false",
    ",".join(hashes),
]))
' "$1" 2>/dev/null || true
  }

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

  # 2) профиль из plist: установлен, жив, App Store, НЕ Xcode-managed и знает наш сертификат
  if [[ -n "$EXPORT_OPTIONS" ]]; then
    WANT="$(/usr/libexec/PlistBuddy -c 'Print :provisioningProfiles' "$EXPORT_OPTIONS" 2>/dev/null \
            | sed -n 's/^ *[^ =]* = //p' | head -n1)"
    [[ -n "$WANT" ]] || fail "В '$EXPORT_OPTIONS' нет ключа provisioningProfiles."

    # Xcode 16+ переехал на UserData; на машинах со старым Xcode профили лежат по-старому
    PROFILE_DIRS=(
      "$HOME/Library/Developer/Xcode/UserData/Provisioning Profiles"
      "$HOME/Library/MobileDevice/Provisioning Profiles"
    )
    NOW_TS=$(date +%s)
    # хэши сертификатов, которыми реально можем подписать
    IDENT_HASHES="$(security find-identity -v -p codesigning | awk '{print $2}' | grep -E '^[0-9A-F]{40}$' || true)"
    FOUND=0
    AVAILABLE=""

    for DIR in "${PROFILE_DIRS[@]}"; do
      [[ -d "$DIR" ]] || continue
      for P in "$DIR"/*.mobileprovision; do
        [[ -e "$P" ]] || continue

        IFS=$'\t' read -r PNAME EXP_TS MANAGED HAS_DEVICES PCERTS <<< "$(_profile_info "$P")"
        [[ -n "${PNAME:-}" ]] || continue

        (( EXP_TS > 0 && EXP_TS < NOW_TS )) && continue   # истёк
        [[ "$HAS_DEVICES" == "true" ]] && continue        # development/ad-hoc, не App Store

        if [[ "$PNAME" != "$WANT" ]]; then
          # в подсказку кладём только то, что реально годится для manual signing
          [[ "$MANAGED" == "true" ]] && continue
          [[ "$AVAILABLE" == *"• $PNAME"$'\n'* ]] || AVAILABLE+="    • $PNAME"$'\n'
          continue
        fi

        FOUND=1

        # Xcode-managed профиль в manual signing xcodebuild не примет — совпадение имени не спасёт
        [[ "$MANAGED" == "true" ]] && fail "Профиль '$PNAME' — Xcode-managed, а plist требует signingStyle=manual. Заведи свой профиль на developer.apple.com (Profiles → + → App Store Connect) либо собирай без plist: --export-method app-store"

        # профиль вшивает конкретные сертификаты: после перевыпуска сертификата старый профиль мёртв
        MATCH=0
        for H in ${PCERTS//,/ }; do
          grep -qx "$H" <<< "$IDENT_HASHES" && { MATCH=1; break; }
        done
        (( MATCH == 1 )) || fail "Профиль '$PNAME' не содержит ни одного сертификата из твоего keychain — он выпущен под старый сертификат. Перевыпусти профиль на developer.apple.com, выбрав актуальный Apple Distribution."

        if (( EXP_TS > 0 )); then
          DAYS=$(( (EXP_TS - NOW_TS) / 86400 ))
          (( DAYS < 21 )) && warn "Профиль '$PNAME' истекает через $DAYS дн. — пора перевыпускать."
        fi
      done
    done

    if [[ $FOUND -eq 0 ]]; then
      printf "\033[1;31m✗ Профиль '%s' (из %s) не установлен, истёк или не App Store.\033[0m\n" "$WANT" "$EXPORT_OPTIONS" >&2
      printf "  Профили, годные для manual signing:\n%s" "${AVAILABLE:-    (ни одного)$'\n'}" >&2
      fail "Поправь имя в plist, либо собирай через automatic signing: --export-method app-store"
    fi
  fi
fi

# ---------- проверка ключа App Store Connect (до сборки, а не после) ----------
# altool ищет .p8 сам, но ругается только на аплоаде — то есть через 20 минут после
# начала сборки. Здесь ещё ничего не собрано, падение стоит секунду.
if [[ $VALIDATE -eq 1 || $UPLOAD -eq 1 ]]; then
  log "Проверка ключа App Store Connect"

  [[ -n "${ASC_KEY_ID:-}"    ]] || fail "Не задан ASC_KEY_ID — Key ID ключа App Store Connect API."
  [[ -n "${ASC_ISSUER_ID:-}" ]] || fail "Не задан ASC_ISSUER_ID — Issuer ID со страницы Users and Access → Integrations."

  # Key ID у Apple — ровно 10 символов [A-Z0-9]; так ловим плейсхолдер, скопированный из примера
  [[ "$ASC_KEY_ID" =~ ^[A-Z0-9]{10}$ ]] \
    || fail "ASC_KEY_ID='$ASC_KEY_ID' не похож на Key ID: ждём 10 символов A-Z0-9. Похоже, подставлен плейсхолдер вместо настоящего ключа."
  [[ "$ASC_ISSUER_ID" =~ ^[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$ ]] \
    || fail "ASC_ISSUER_ID='$ASC_ISSUER_ID' не похож на Issuer ID: ждём UUID."

  # ровно те каталоги, в которых altool ищет ключ, и в том же порядке
  KEY_DIRS=(
    "$PWD/private_keys"
    "$HOME/private_keys"
    "$HOME/.private_keys"
    "$HOME/.appstoreconnect/private_keys"
  )
  ASC_KEY_FILE=""
  for D in "${KEY_DIRS[@]}"; do
    if [[ -f "$D/AuthKey_${ASC_KEY_ID}.p8" ]]; then ASC_KEY_FILE="$D/AuthKey_${ASC_KEY_ID}.p8"; break; fi
  done

  if [[ -z "$ASC_KEY_FILE" ]]; then
    printf "\033[1;31m✗ Не найден AuthKey_%s.p8. altool ищет его только здесь:\033[0m\n" "$ASC_KEY_ID" >&2
    printf "    %s\n" "${KEY_DIRS[@]}" >&2
    # покажем, какие ключи реально есть — обычно опечатка именно в ASC_KEY_ID
    HAVE="$(ls "${KEY_DIRS[@]}" 2>/dev/null | grep -E '^AuthKey_.*\.p8$' | sort -u || true)"
    [[ -n "$HAVE" ]] && printf "  Установленные ключи:\n%s\n" "$(sed 's/^/    • /' <<< "$HAVE")" >&2
    if [[ $CI_MODE -eq 1 ]]; then
      fail "Проверь секреты ASC_KEY_ID и ASC_KEY_P8 — шаг «Install App Store Connect API key» кладёт файл по имени из ASC_KEY_ID."
    fi
    fail "Положи ключ: mkdir -p ~/.appstoreconnect/private_keys && cp AuthKey_${ASC_KEY_ID}.p8 ~/.appstoreconnect/private_keys/"
  fi

  log "Ключ ASC: $ASC_KEY_FILE"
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
[[ $GEOFENCE_DEMO -eq 1 ]] && ARGS+=(--dart-define=GEOFENCE_DEMO=true)
if [[ $OBFUSCATE -eq 1 ]]; then
  SYMBOLS="build/symbols/ios-$(date +%Y%m%d-%H%M%S)"
  mkdir -p "$SYMBOLS"
  ARGS+=(--obfuscate --split-debug-info="$SYMBOLS")
fi

log "flutter ${ARGS[*]}"
$FLUTTER "${ARGS[@]}"

# ---------- маркер GEOFENCE_DEMO в бинаре ----------
# Проверяем собранный бинарь, а не аргументы: в обе стороны и до любой заливки.
# Демо-сборка без маркера и обычная сборка с маркером — одинаково стоп.
# Не «strings | grep -q»: при pipefail ранний выход grep даёт ложный отказ.
ARCHIVE="$(ls -td build/ios/archive/*.xcarchive 2>/dev/null | head -n1 || true)"
APP_BIN="$ARCHIVE/Products/Applications/Runner.app/Frameworks/App.framework/App"
[[ -n "$ARCHIVE" && -f "$APP_BIN" ]] || fail "App.framework не найден — не могу проверить маркер GEOFENCE_DEMO."
HAS_MARKER=0
LC_ALL=C grep -a -q "$GEOFENCE_DEMO_MARKER" "$APP_BIN" && HAS_MARKER=1
[[ $HAS_MARKER -eq $GEOFENCE_DEMO ]] \
  || fail "Маркер GEOFENCE_DEMO в бинаре ($HAS_MARKER) не совпадает с режимом сборки ($GEOFENCE_DEMO)."
log "Маркер GEOFENCE_DEMO: $([[ $HAS_MARKER -eq 1 ]] && echo "есть (DEMO-сборка)" || echo "нет")"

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
    echo "| Geofence demo | $([[ $GEOFENCE_DEMO -eq 1 ]] && echo да || echo нет) |"
  } >> "$GITHUB_STEP_SUMMARY"
fi

# ---------- validate / upload ----------
if [[ $VALIDATE -eq 1 || $UPLOAD -eq 1 ]]; then
  # ASC_KEY_ID / ASC_ISSUER_ID и наличие .p8 проверены до сборки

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
