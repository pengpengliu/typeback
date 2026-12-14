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

if command -v codesign >/dev/null 2>&1; then
    codesign --force --sign - "$APP_DIR" >/dev/null
fi

echo "Built $APP_DIR"
