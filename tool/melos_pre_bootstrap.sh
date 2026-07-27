#!/usr/bin/env bash
#
# Pre-bootstrap hook: pin `timezone` for every workspace package.
#
# Why this exists:
#   device_calendar 4.3.3 (a transitive dep via `actions`) constrains
#   timezone ^0.9.0, while flutter_local_notifications 20.1.0 (via
#   `notification`) needs ^0.10.0. The two only coexist under a dependency
#   override — the root pubspec.yaml already does this for the app build.
#
#   Per-package `pub get` (what `melos bootstrap` runs) does NOT see the root
#   override: a package's melos-generated `pubspec_overrides.yaml` fully
#   REPLACES its pubspec.yaml `dependency_overrides`, and melos has no built-in
#   shared-override mechanism. So we inject the override here, before melos
#   regenerates the overrides files. Melos then merges its local path overrides
#   on top and PRESERVES this (non-managed) entry, so every package resolves.
#
# This is the single source of truth for the override. The generated
# `pubspec_overrides.yaml` files are gitignored, so this never causes churn.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TZ_OVERRIDE="timezone: ^0.10.1"

inject() {
  local pkg_dir="$1"
  [ -f "${pkg_dir}/pubspec.yaml" ] || return 0
  local f="${pkg_dir}/pubspec_overrides.yaml"

  if [ ! -f "$f" ]; then
    printf 'dependency_overrides:\n  %s\n' "$TZ_OVERRIDE" > "$f"
  elif ! grep -qE '^\s*timezone:' "$f"; then
    if grep -qE '^dependency_overrides:' "$f"; then
      printf '  %s\n' "$TZ_OVERRIDE" >> "$f"
    else
      printf 'dependency_overrides:\n  %s\n' "$TZ_OVERRIDE" >> "$f"
    fi
  fi
}

for dir in "$ROOT"/modules/*/ "$ROOT"/modules/common_base/modules/*/; do
  inject "${dir%/}"
done

echo "[melos pre-bootstrap] ensured timezone override across workspace packages"
