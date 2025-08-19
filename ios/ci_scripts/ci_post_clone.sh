#!/bin/zsh
set -euxo pipefail

cd "$CI_PRIMARY_REPOSITORY_PATH"

# Flutter (как у тебя уже сделано)
git clone --depth 1 -b stable https://github.com/flutter/flutter.git flutter
export FLUTTER_ROOT="$PWD/flutter"
export PATH="$FLUTTER_ROOT/bin:$PATH"

flutter --version
flutter precache --ios
flutter pub get

# FlutterFire CLI (for upload-crashlytics-symbols)
dart pub global activate flutterfire_cli
export PATH="$PATH:$HOME/.pub-cache/bin"
flutterfire --version || true

# (опц.) кодоген
dart run build_runner build --delete-conflicting-outputs || true

cd ios
pod install --repo-update
