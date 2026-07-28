#!/usr/bin/env bash
# build_all.sh
# Runs build_runner to generate code, format/analyze/tests, and builds
# Android AAB/APK, web, and Windows (when the runner supports it).
# Usage: bash scripts/build_all.sh

set -euo pipefail

echo "==> flutter pub get"
flutter pub get

echo "==> dart run build_runner build --delete-conflicting-outputs"
dart run build_runner build --delete-conflicting-outputs

echo "==> format, analyze & test"
bash "$(dirname "$0")/format_and_analyze.sh"

echo "==> flutter build appbundle (Android AAB)"
flutter build appbundle --release

echo "==> flutter build apk (Android APK)"
flutter build apk --release

echo "==> flutter build web"
flutter build web --release

if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" || "$(uname -s)" == "MINGW"* ]]; then
  echo "==> flutter build windows"
  flutter build windows --release
else
  echo "==> Skipping Windows build (not running on Windows)"
fi

echo "==> All builds completed successfully."
