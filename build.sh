#!/bin/bash
# Murmur is just a Mac port of Voxa by Ben c Studio (bennettc1213), live-coded with AI.
# Original: https://github.com/bennettc1213/voxa  ·  Video: https://www.youtube.com/watch?v=_vME_ky2FFA
# Builds Murmur.app and installs it to ~/Applications. Needs Xcode Command Line Tools (xcode-select --install).
set -euo pipefail
cd "$(dirname "$0")"
APP="build/Murmur.app"
rm -rf build && mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
swiftc -O -target "$(uname -m)-apple-macos13.0" Sources/main.swift -o "$APP/Contents/MacOS/Murmur"
cp Info.plist "$APP/Contents/Info.plist"
# Sign with a stable local identity if one exists so macOS remembers permissions across rebuilds; else ad-hoc.
codesign --force --deep --sign "${MURMUR_SIGN_ID:--}" "$APP"
mkdir -p "$HOME/Applications"
pkill -x Murmur 2>/dev/null || true
rm -rf "$HOME/Applications/Murmur.app"
cp -R "$APP" "$HOME/Applications/"
echo "Installed to ~/Applications/Murmur.app"
open "$HOME/Applications/Murmur.app"
