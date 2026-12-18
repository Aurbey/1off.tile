# Build on macOS

Use Xcode 27 with the macOS SDK. The verified local toolchain was Xcode 27.3. You do not need simulator runtimes, an additional toolchain or Xcode's optional language model. Set `DEVELOPER_DIR` only for the current shell.

## Optional pristine upstream baseline

Run from the fork root. Build Rectangle from its unmodified tag in a separate checkout, not from the fork's product branch. The baseline uses Rectangle's original dependencies, including Sparkle. Do not launch the baseline.

```sh
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
product_root="$PWD"
pristine="$(mktemp -d)"
git worktree add --detach "$pristine/rectangle" v2.0.6
git -C "$pristine/rectangle" diff --exit-code v2.0.6 -- Rectangle.xcodeproj Rectangle RectangleTests
xcodebuild -project "$pristine/rectangle/Rectangle.xcodeproj" -scheme Rectangle \
  -configuration Debug -derivedDataPath "$product_root/.build/baseline" \
  CODE_SIGNING_ALLOWED=NO build
```

Expected output: `.build/baseline/Build/Products/Debug/Rectangle.app`.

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

This is a local ad-hoc signed build, not a distribution artifact. Xcode compiles the layered `Rectangle/NoiseOFFAppIcon.icon` and generates the legacy icon. Product version and build come from the target settings; the Rectangle base version, source commit and compatibility build are maintained in `Rectangle/Info.plist`. The bundle ID and settings domain are `pro.1off.noiseoff.tangle`; the URL scheme is `noiseoff-tangle`. The fork uses the pinned MASShortcut dependency. It does not link Sparkle or use the Rectangle update channel. The checked-in MIT license and author notices apply unchanged.

## Functional checks

Quit other window managers before testing and open only the verified fork bundle. Grant scoped Accessibility access to NoiseOFF.tangle in System Settings if available. Do not disable macOS protections or grant blanket protection override to test it. If a global tiling conflict prompt appears, dismiss it without changing system settings.

Check the app icon in Icon Composer and Finder, the template icon in the menu bar, and the five Settings tabs in both appearances. Confirm About shows the bundle version and provenance. On a disposable window, test a shortcut, halves, thirds, quarters and snapping by dragging. Reopen the app to verify that a temporary setting survives launch, then revert it. Record the observed results separately from build and signature checks.

## Release validation

Use the same build command with `-configuration Release` and
`-derivedDataPath "$PWD/.build/final-release"`. Verify
`.build/final-release/Build/Products/Release/NoiseOFF.tangle.app`
with `codesign --verify --deep --strict`. A local ad-hoc signature is
suitable for this Mac's testing, not for distribution or notarization.

Run XCTest with the shared scheme (Product > Test), or use the `test`
action with `-configuration Test` and a separate local derived-data
directory. The test host uses its own bundle identifier and preference
domain, including for Cocoa bindings that use standard defaults. It does
not start the window manager or request Accessibility at launch. Debug and
Release keep the production bundle identifier and URL scheme.

To verify local packaging, pass the signed Release app and a new output
path to `scripts/package-dmg.sh`. The script stages only the app and
checks the disk image. CI builds and tests these outputs without publishing
a release or uploading the DMG.

## Local installation for development

Run `scripts/install-local.sh` as the logged-in user with write access to
`/Applications`. It builds Release using the existing package and build caches,
checks the staged bundle identity and signature, then requests a normal quit
before updating `/Applications/NoiseOFF.tangle.app`. A failed build never touches
the installed app. The script verifies the path of the launched instance and
attempts rollback on an installation failure. App preferences are not changed by
the installer. macOS may ask you to confirm scoped access after an update.
