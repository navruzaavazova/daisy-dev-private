#!/bin/zsh
set -euxo pipefail

cd "$CI_PRIMARY_REPOSITORY_PATH"

# Flutter SDK (клонируем stable, как у тебя)
git clone --depth 1 -b stable https://github.com/flutter/flutter.git flutter
export FLUTTER_ROOT="$PWD/flutter"
export PATH="$FLUTTER_ROOT/bin:$PATH"

flutter --version
flutter precache --ios
flutter pub get

# FlutterFire CLI (для Crashlytics)
dart pub global activate flutterfire_cli
export PATH="$PATH:$HOME/.pub-cache/bin"
flutterfire --version || true

# (опционально) кодоген
dart run build_runner build --delete-conflicting-outputs || true

# --- ВАЖНО: получаем версию из pubspec.yaml ---
APP_VERSION=$(grep '^version:' pubspec.yaml | sed 's/version: //')
BUILD_NAME=${APP_VERSION%%+*}      # до +
BUILD_NUMBER=${APP_VERSION##*+}    # после +

echo "Build name: $BUILD_NAME"
echo "Build number: $BUILD_NUMBER"

# Собираем iOS c правильными версиями
flutter build ios \
  --release \
  --build-name=$BUILD_NAME \
  --build-number=$BUILD_NUMBER

cd ios
pod install --repo-update
