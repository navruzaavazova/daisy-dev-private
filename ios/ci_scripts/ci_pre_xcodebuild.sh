#!/bin/zsh
set -euxo pipefail
cd "$CI_PRIMARY_REPOSITORY_PATH"

export FLUTTER_ROOT="$PWD/flutter"
export PATH="$FLUTTER_ROOT/bin:$HOME/.pub-cache/bin:$PATH"

flutter --version
flutter pub get
flutter build ios --config-only --release -t lib/main.dart
