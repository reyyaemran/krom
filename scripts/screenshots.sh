#!/usr/bin/env bash
# Opens the built app in a 390 x 844 simulator and takes each finished screen in light and dark.
set -euo pipefail
APP=build/Build/Products/Debug-iphonesimulator/Krom.app
ID=dev.reyy.krom

# The design is 390 x 844 at 3x. The iPhone 17e and 16e have that size.
PHONE=$(xcrun simctl list devices available | grep -E 'iPhone (17e|16e) \(' | head -1 | grep -oE '[0-9A-F-]{36}' || true)
if [ -z "$PHONE" ]; then
  echo "No 390 x 844 iPhone simulator on this machine:"; xcrun simctl list devices available; exit 1
fi
xcrun simctl boot "$PHONE" || true
xcrun simctl bootstatus "$PHONE" -b
xcrun simctl status_bar "$PHONE" override --time 9:41 --batteryState charged --batteryLevel 100
xcrun simctl install "$PHONE" "$APP"
mkdir -p shots
for theme in light dark; do
  xcrun simctl ui "$PHONE" appearance "$theme"
  for screen in welcome today working profile; do
    xcrun simctl launch --terminate-running-process "$PHONE" "$ID" -kromScreen "$screen" -kromTheme "$theme"
    sleep 4
    xcrun simctl io "$PHONE" screenshot "shots/$screen-$theme.png"
  done
done
