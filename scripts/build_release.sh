#!/usr/bin/env bash
# Production builds with Dart obfuscation. Debug symbols go to build/symbols/
# (git-ignored): back them up privately, they're needed to read crash stack traces.
set -euo pipefail
cd "$(dirname "$0")/.."

SYMBOLS="build/symbols/$(grep '^version:' pubspec.yaml | awk '{print $2}')"
FLAGS=(--release --obfuscate --split-debug-info="$SYMBOLS")

case "${1:-all}" in
  android) flutter build appbundle "${FLAGS[@]}" ;;
  ios)     flutter build ipa "${FLAGS[@]}" ;;
  all)     flutter build appbundle "${FLAGS[@]}"; flutter build ipa "${FLAGS[@]}" ;;
  *) echo "usage: $0 [android|ios|all]"; exit 1 ;;
esac
echo "Symbols saved to $SYMBOLS"
