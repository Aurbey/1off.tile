#!/bin/sh
set -eu

if [ "$#" -ne 2 ]; then
    printf '%s\n' 'Usage: package-dmg.sh /path/to/NoiseOFF.tangle.app /path/to/output.dmg' >&2
    exit 2
fi

app="$(cd "$(dirname "$1")" && pwd -P)/$(basename "$1")"
dmg="$(cd "$(dirname "$2")" && pwd -P)/$(basename "$2")"

test "$(basename "$app")" = NoiseOFF.tangle.app
test -d "$app" && test ! -L "$app"
test ! -e "$dmg" && test ! -L "$dmg"
test "$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$app/Contents/Info.plist")" = pro.1off.noiseoff.tangle

tmp="$(printenv TMPDIR || true)"
if [ -z "$tmp" ]; then tmp=/tmp; fi
stage="$(mktemp -d "$tmp/noiseoff-dmg.XXXXXXXX")"
trap 'rm -rf "$stage"' 0
trap 'exit 1' HUP INT TERM

bundle="$stage/NoiseOFF.tangle.app"
ditto "$app" "$bundle"
# Finder metadata can invalidate a strictly checked bundle; leave all other attributes alone.
if xattr -r "$bundle" | grep -q 'com.apple.FinderInfo'; then
    xattr -dr com.apple.FinderInfo "$bundle"
fi
codesign --verify --deep --strict "$bundle"
hdiutil create -quiet -format UDZO -srcfolder "$stage" -volname NoiseOFF.tangle "$dmg"
hdiutil verify -quiet "$dmg"
