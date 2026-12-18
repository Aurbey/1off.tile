#!/bin/sh
set -eu

if [ "$#" -ne 0 ]; then
    printf '%s\n' 'Usage: scripts/install-local.sh (builds and updates /Applications/NoiseOFF.tangle.app)' >&2
    exit 2
fi

cd "$(dirname "$0")/.."
project="$(pwd -P)"
derived="$project/.build/phase1"
packages="$project/.build/SourcePackages"
destination=/Applications/NoiseOFF.tangle.app
bundle_id=pro.1off.noiseoff.tangle
: "${DEVELOPER_DIR:=/Applications/Xcode.app/Contents/Developer}"
export DEVELOPER_DIR

validate_app() {
    test -d "$1" && test ! -L "$1" &&
    test "$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$1/Contents/Info.plist")" = "$bundle_id" &&
    test -x "$1/Contents/MacOS/NoiseOFF.tangle" &&
    /usr/bin/codesign --verify --deep --strict -R "=identifier \"$bundle_id\"" "$1"
}

# Hold the same lock from before Xcode touches the shared cache through rollback.
lock=/Applications/.noiseoff-tangle-install.lock
if ! mkdir "$lock"; then
    printf '%s\n' 'Cannot acquire the build and installation lock in /Applications.' >&2
    exit 1
fi
stage=
ready=0
success=0
cleanup() {
    result=$?
    trap - 0
    if [ "$success" -eq 0 ] && [ -n "$stage" ]; then
        # A same-volume rename consumes the candidate, even if a signal arrives
        # just after mv and before the next shell command.
        if [ "$ready" -eq 1 ] && [ ! -e "$stage/NoiseOFF.tangle.app" ]; then
            /usr/bin/xcrun swift "$stage/lifecycle.swift" quit "$bundle_id" "$destination" && \
                mv "$destination" "$stage/rejected.app" || {
                printf 'Unable to roll back automatically; previous files retained: %s\n' "$stage" >&2
                rmdir "$lock"; exit 1
            }
        fi
        if [ -d "$stage/previous.app" ]; then
            mv "$stage/previous.app" "$destination" || {
                printf 'Previous app retained at %s/previous.app\n' "$stage" >&2
                rmdir "$lock"; exit 1
            }
            /usr/bin/open -a "$destination" || true
        fi
    fi
    if [ -n "$stage" ]; then rm -rf "$stage"; fi
    rmdir "$lock"
    exit "$result"
}
trap cleanup 0
trap 'exit 1' HUP INT TERM

# Failed builds never quit or replace the installed app.
xcodebuild -project Rectangle.xcodeproj -scheme Rectangle -configuration Release \
    -destination 'generic/platform=macOS' -derivedDataPath "$derived" \
    -clonedSourcePackagesDirPath "$packages" -disableAutomaticPackageResolution build
built="$derived/Build/Products/Release/NoiseOFF.tangle.app"
test -d "$built" && test ! -L "$built"
stage="$(mktemp -d /Applications/.noiseoff-stage.XXXXXXXX)"
candidate="$stage/NoiseOFF.tangle.app"
/usr/bin/ditto --noextattr --norsrc "$built" "$candidate"
validate_app "$candidate" || { echo 'The staged application failed identity or signature verification.' >&2; exit 1; }
cmp "$project/LICENSE" "$candidate/Contents/Resources/LICENSE" || {
    echo 'The staged application is missing the exact repository license.' >&2
    exit 1
}

if [ -e "$destination" ] || [ -L "$destination" ]; then
    validate_app "$destination" || { echo 'Refusing to replace an unexpected or invalid application.' >&2; exit 1; }
fi

cat > "$stage/lifecycle.swift" <<'SWIFT'
import AppKit

let mode = CommandLine.arguments[1]
let identifier = CommandLine.arguments[2]
let destination = URL(fileURLWithPath: CommandLine.arguments[3]).standardizedFileURL.path
func instances() -> [NSRunningApplication] {
    NSRunningApplication.runningApplications(withBundleIdentifier: identifier)
}
func stop(_ message: String) -> Never {
    FileHandle.standardError.write(Data((message + "\n").utf8))
    exit(1)
}
func poll(until condition: () -> Bool) -> Bool {
    let deadline = Date().addingTimeInterval(12)
    repeat {
        if condition() { return true }
        RunLoop.current.run(until: Date().addingTimeInterval(0.15))
    } while Date() < deadline
    return false
}
if mode == "quit" {
    let apps = instances()
    guard apps.count <= 1 else { stop("More than one NoiseOFF.tangle instance is running.") }
    if let app = apps.first {
        guard app.bundleURL?.lastPathComponent == "NoiseOFF.tangle.app",
              app.terminate(), poll(until: { instances().isEmpty }) else {
            stop("NoiseOFF.tangle did not quit cleanly; no force quit was attempted.")
        }
    }
} else {
    guard poll(until: {
        let apps = instances()
        return apps.count == 1 && apps.first?.bundleURL?.standardizedFileURL.path == destination
    }) else {
        stop("The running instance could not be verified at the installation path.")
    }
    print("Running: \(destination)")
}
SWIFT

/usr/bin/xcrun swift "$stage/lifecycle.swift" quit "$bundle_id" "$destination"
ready=1
if [ -d "$destination" ]; then
    mv "$destination" "$stage/previous.app"
fi
mv "$candidate" "$destination"
validate_app "$destination"
/usr/bin/open -a "$destination"
/usr/bin/xcrun swift "$stage/lifecycle.swift" verify "$bundle_id" "$destination"
success=1
