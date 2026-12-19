#!/bin/bash
# Murmur is just a Mac port of Voxa by Ben c Studio (bennettc1213), live-coded with AI.
# Original: https://github.com/bennettc1213/voxa  ·  Video: https://www.youtube.com/watch?v=_vME_ky2FFA
# Builds a universal (Apple Silicon + Intel) Murmur.app and zips it to dist/Murmur-mac.zip for a GitHub Release.
# Does not install anything. Ad-hoc signed only (not notarized).
set -euo pipefail
cd "$(dirname "$0")"
APP="build/release/Murmur.app"
rm -rf build/release dist && mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources" dist build/release/obj
for arch in arm64 x86_64; do
  swiftc -O -target "$arch-apple-macos13.0" Sources/main.swift -o "build/release/obj/Murmur-$arch"
done
lipo -create build/release/obj/Murmur-arm64 build/release/obj/Murmur-x86_64 -output "$APP/Contents/MacOS/Murmur"
cp Info.plist "$APP/Contents/Info.plist"
codesign --force --deep -s - "$APP"
ditto -c -k --keepParent "$APP" dist/Murmur-mac.zip
lipo -archs "$APP/Contents/MacOS/Murmur"
codesign -dv "$APP" 2>&1 | grep -E "Identifier|Signature"
ls -lh dist/Murmur-mac.zip
