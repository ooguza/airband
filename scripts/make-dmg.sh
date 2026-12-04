#!/usr/bin/env bash
# Packages dist/Airband.app into dist/Airband.dmg with an Applications link,
# and signs the disk image when SIGN_IDENTITY is a real identity.
set -euo pipefail

cd "$(dirname "$0")/.."

APP_NAME="Airband"
APP="dist/${APP_NAME}.app"
DMG="dist/${APP_NAME}.dmg"

SIGN_IDENTITY="${SIGN_IDENTITY:--}"

if [[ ! -d "$APP" ]]; then
    echo "error: ${APP} not found; run scripts/build-app.sh first" >&2
    exit 1
fi

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
ditto "$APP" "${STAGE}/${APP_NAME}.app"
ln -s /Applications "${STAGE}/Applications"

rm -f "$DMG"
hdiutil create -volname "$APP_NAME" -srcfolder "$STAGE" -ov -format UDZO "$DMG"

if [[ -n "${SIGN_IDENTITY:-}" && "$SIGN_IDENTITY" != "-" ]]; then
    codesign --force --sign "$SIGN_IDENTITY" --timestamp "$DMG"
    codesign --verify --verbose=2 "$DMG"
fi

echo "==> Built ${DMG}"
