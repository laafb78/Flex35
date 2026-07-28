#!/usr/bin/env bash
# format_and_analyze.sh
# Runs flutter format, pub get, analyze, and tests.
# Usage: bash scripts/format_and_analyze.sh

set -euo pipefail

echo "==> flutter pub get"
flutter pub get

echo "==> flutter format"
flutter format --set-exit-if-changed .

echo "==> flutter analyze"
flutter analyze

echo "==> flutter test"
flutter test --coverage
