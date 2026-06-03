#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_ROOT"

echo "==> Checking Dart formatting"
dart format --set-exit-if-changed .

echo "==> Running Flutter analyzer"
flutter analyze

echo "==> Running Flutter tests"
flutter test

echo "==> Check complete"
