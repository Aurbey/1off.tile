# Build on macOS

Follow Rectangle's [developer instructions](https://github.com/rxhanson/Rectangle/blob/v2.0.6/README.md#running-the-app-in-xcode-for-developers). The project uses Swift Package Manager for Sparkle and the upstream MASShortcut fork. Install a full Xcode with a compatible macOS SDK; Command Line Tools alone cannot run this build. Complete Xcode's first-launch setup before building.

## Build the unchanged Rectangle baseline

Run from the repository root. Set `DEVELOPER_DIR` only for this shell; adjust its value if Xcode was installed elsewhere.

```sh
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
xcodebuild -version
xcrun --sdk macosx --show-sdk-version
git diff --exit-code v2.0.6 -- Rectangle.xcodeproj Rectangle RectangleTests
xcodebuild -project Rectangle.xcodeproj -scheme Rectangle -configuration Debug \
  -derivedDataPath "$PWD/.build/baseline" CODE_SIGNING_ALLOWED=NO build
```

The expected output is `.build/baseline/Build/Products/Debug/Rectangle.app`. This is a compile check, not a launch test. Do not launch the baseline as the fork.

## Build and verify the fork

From the repository root, reuse the package cache under `.build/SourcePackages`. The app uses the `Rectangle` scheme and module internally, but its product name is `NoiseOFF.tangle`.

```sh
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
xcodebuild -project Rectangle.xcodeproj -scheme Rectangle -configuration Debug \
  -destination 'platform=macOS,arch=arm64' -derivedDataPath "$PWD/.build/product" \
  -clonedSourcePackagesDirPath "$PWD/.build/SourcePackages" -skipPackageUpdates build
app="$PWD/.build/product/Build/Products/Debug/NoiseOFF.tangle.app"
codesign --verify --deep --strict "$app"
/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$app/Contents/Info.plist"
```

This is a local ad-hoc signed build, not a distribution artifact. The bundle ID and settings domain are `pro.1off.noiseoff.tangle`; the URL scheme is `noiseoff-tangle`. The original Rectangle update channel and Sparkle integration are not present in the fork build. The checked-in MIT license and author notices apply unchanged.

## Functional checks

Quit other window managers before testing and open only the verified fork bundle. Grant scoped Accessibility access to NoiseOFF.tangle in System Settings if available. Do not disable macOS protections or grant blanket protection override to test it. If a global tiling conflict prompt appears, dismiss it without changing system settings.

On a disposable window, test a shortcut, halves, thirds, quarters and snapping by dragging. Reopen the app to verify that a temporary setting survives launch, then revert it. Record the observed results separately from build and signature checks.

## Release validation

Use the same build command with `-configuration Release` and
`-derivedDataPath "$PWD/.build/final-release"`. Verify
`.build/final-release/Build/Products/Release/NoiseOFF.tangle.app`
with `codesign --verify --deep --strict`. A local ad-hoc signature is
suitable for this Mac's testing, not for distribution or notarization.

Run the shared scheme's XCTest target with the same project and package
cache, a separate local derived-data directory, and the `test` action.
The tests write temporary preference values; do not run them alongside
manual preference or window-placement measurements.
