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

After the baseline builds, use product name `NoiseOFF.tangle` and bundle identifier `pro.1off.noiseoff.tangle` for the fork's Debug and Release configurations. Check the test host, signing, entitlements and login-item registration. Keep preferences separate and use a distinct URL scheme if URL commands are retained. Before launching, verify that the build cannot query or apply Rectangle's update feed and has a valid local signature.

Build into a separate derived-data directory such as `.build/tangle`. To test window management, temporarily quit other window managers and grant Accessibility only to the fork in System Settings. Verify launch, preferences, shortcuts, halves, thirds, quarters, drag snapping and preference persistence after restart. A successful build alone does not verify these behaviors. Do not modify the installed Rectangle or Rectangle Pro settings.
