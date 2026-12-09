#!/usr/bin/env bash
set -euo pipefail
apk="${1:?APK path required}"
pkg=com.onecleania.onecleania
adb wait-for-device
adb shell svc wifi disable
adb shell svc data disable
adb install -r "$apk"
adb logcat -c
adb shell am start -W -n "$pkg/.MainActivity"
for i in $(seq 1 30); do
  if adb shell pidof "$pkg" | grep -Eq '[0-9]'; then
    adb shell uiautomator dump /sdcard/oneclean-smoke.xml >/dev/null 2>&1 || true
    adb pull /sdcard/oneclean-smoke.xml /tmp/oneclean-smoke.xml >/dev/null 2>&1 || true
    if test -s /tmp/oneclean-smoke.xml && grep -q 'Seleccionar fotografía' /tmp/oneclean-smoke.xml; then
      break
    fi
  fi
  sleep 2
done
test -s /tmp/oneclean-smoke.xml
grep -q 'Seleccionar fotografía' /tmp/oneclean-smoke.xml
adb shell pidof "$pkg" | grep -Eq '[0-9]'
adb logcat -d -b crash > /tmp/oneclean-crash.txt
if grep -q "Process: $pkg" /tmp/oneclean-crash.txt; then
  cat /tmp/oneclean-crash.txt
  exit 1
fi
echo "Offline install and home screen smoke test passed."
