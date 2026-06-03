#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_ROOT"

echo "==> Cleaning Flutter build artifacts"
flutter clean

echo "==> Reinstalling Flutter dependencies"
flutter pub get

echo "==> Clean complete"
