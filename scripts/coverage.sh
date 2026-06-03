#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_ROOT"

echo "==> Running Flutter tests with coverage"
flutter test --coverage

echo "==> Coverage file: coverage/lcov.info"

if [[ -f coverage/lcov.info ]]; then
  coverage_percent="$(
    awk '
      /^LF:/ { total += substr($0, 4) }
      /^LH:/ { covered += substr($0, 4) }
      END {
        if (total == 0) {
          printf "0.00"
        } else {
          printf "%.2f", covered / total * 100
        }
      }
    ' coverage/lcov.info
  )"
  echo "==> Line coverage: ${coverage_percent}%"
fi

if command -v genhtml >/dev/null 2>&1; then
  echo "==> Generating HTML coverage report"
  genhtml coverage/lcov.info --output-directory coverage/html
  echo "==> HTML coverage report: coverage/html/index.html"
else
  echo "==> genhtml not found; skipping HTML coverage report"
fi
