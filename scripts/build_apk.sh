#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_ROOT"

echo "==> Cleaning Flutter build artifacts"
flutter clean

echo "==> Installing Flutter dependencies"
flutter pub get

echo "==> Generating localization files"
flutter gen-l10n

echo "==> Building release APK"
flutter build apk --release --obfuscate --split-debug-info=build/debug-info/android

echo "==> APK build complete"
