#!/usr/bin/env bash
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
case "${1:-check}" in
  format)
    dart format lib test
    ;;
  check)
    dart format --output=none --set-exit-if-changed lib test
    flutter analyze --fatal-infos
    flutter test --reporter expanded
    ;;
  *)
    echo 'Usage: bash tool/quality.sh {format|check}' >&2
    exit 2
    ;;
esac
