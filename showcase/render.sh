#!/bin/sh
# Saves the README pictures from showcase.html. Needs Chromium.
set -eu
cd "$(dirname "$0")"
for look in light dark; do
  "${CHROMIUM:-chromium}" --headless --allow-file-access-from-files --hide-scrollbars --force-device-scale-factor=2 \
    --window-size=1600,1000 --virtual-time-budget=5000 --screenshot="$PWD/outremer-$look.png" "file://$PWD/showcase.html#$look"
done
