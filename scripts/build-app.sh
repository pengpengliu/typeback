#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
APP_NAME="Typeback"
APP_DIR="$ROOT_DIR/dist/$APP_NAME.app"
CONTENTS_DIR="$APP_DIR/Contents"
MACOS_DIR="$CONTENTS_DIR/MacOS"
RESOURCES_DIR="$CONTENTS_DIR/Resources"

# ARCHS="arm64 x86_64" builds a universal binary; defaults to the host arch.
BUILD_ARGS=(-c release)
for arch in ${ARCHS:-}; do
    BUILD_ARGS+=(--arch "$arch")
done

cd "$ROOT_DIR"

swift build "${BUILD_ARGS[@]}" --product "$APP_NAME"
BIN_DIR="$(swift build "${BUILD_ARGS[@]}" --show-bin-path)"

rm -rf "$APP_DIR"
mkdir -p "$MACOS_DIR" "$RESOURCES_DIR"

ditto "$BIN_DIR/$APP_NAME" "$MACOS_DIR/$APP_NAME"
ditto "$ROOT_DIR/Resources/Info.plist" "$CONTENTS_DIR/Info.plist"
ditto "$ROOT_DIR/Resources/AppIcon.icns" "$RESOURCES_DIR/AppIcon.icns"

# Compile the Icon Composer icon (Liquid Glass, macOS 26+) into Assets.car.
# Needs Xcode 26+ running on macOS 26; older systems fall back to AppIcon.icns.
# Set REQUIRE_ICON_COMPOSER=1 to fail instead of skipping (CI does this).
ICON_SRC="$ROOT_DIR/Resources/Typeback.icon"
ICON_OUT="$ROOT_DIR/.build/icon"
rm -rf "$ICON_OUT"
mkdir -p "$ICON_OUT"
if xcrun actool "$ICON_SRC" \
    --compile "$ICON_OUT" \
    --output-format human-readable-text --notices --warnings \
    --output-partial-info-plist "$ICON_OUT/partial.plist" \
    --app-icon Typeback --include-all-app-icons \
    --enable-on-demand-resources NO \
    --development-region en \
    --target-device mac --platform macosx \
    --minimum-deployment-target 13.0 && [ -f "$ICON_OUT/Assets.car" ]; then
    ditto "$ICON_OUT/Assets.car" "$RESOURCES_DIR/Assets.car"
else
    if [ "${REQUIRE_ICON_COMPOSER:-0}" = "1" ]; then
        echo "error: could not compile Resources/Typeback.icon (needs Xcode 26+ on macOS 26)" >&2
        exit 1
    fi
    echo "warning: skipping Typeback.icon (needs Xcode 26+ on macOS 26); using AppIcon.icns only" >&2
fi

if command -v codesign >/dev/null 2>&1; then
    codesign --force --sign - "$APP_DIR" >/dev/null
fi

echo "Built $APP_DIR"
