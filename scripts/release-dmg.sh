#!/bin/bash
# Builds a Developer ID signed, notarized and stapled Dial8.dmg.
#
# Usage: scripts/release-dmg.sh [output.dmg]
#
# Environment:
#   SIGN_ID         codesigning identity (default: the first "Developer ID Application" in the keychain)
#   NOTARY_PROFILE  notarytool keychain profile (default: AC_PASSWORD); create it once with
#                   xcrun notarytool store-credentials "AC_PASSWORD" --apple-id <id> --team-id <team>
#
# Sparkle's nested helpers (Autoupdate, Updater.app, the XPC services) are re-signed inside-out
# with the hardened runtime and a secure timestamp; Xcode's embed step leaves them ad-hoc signed,
# which the notary service rejects.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BUILD="$ROOT/build/release"
OUT="${1:-$BUILD/Dial8.dmg}"
NOTARY_PROFILE="${NOTARY_PROFILE:-AC_PASSWORD}"
ENTITLEMENTS="$ROOT/scripts/Dial8.dist.entitlements"

if [ -z "${SIGN_ID:-}" ]; then
  SIGN_ID="$(security find-identity -v -p codesigning | sed -n 's/.*"\(Developer ID Application: .*\)"/\1/p' | head -1)"
fi
[ -n "$SIGN_ID" ] || { echo "error: no Developer ID Application identity found; set SIGN_ID" >&2; exit 1; }
TEAM_ID="$(sed -n 's/.*(\([A-Z0-9]*\))$/\1/p' <<<"$SIGN_ID")"
[ -n "$TEAM_ID" ] || { echo "error: could not read the team ID from '$SIGN_ID'" >&2; exit 1; }
echo "==> Signing as: $SIGN_ID"

sign() { codesign --force --options runtime --timestamp --sign "$SIGN_ID" "$@"; }

echo "==> Building Release"
rm -rf "$BUILD"
mkdir -p "$BUILD"
xcodebuild -project "$ROOT/dial8.xcodeproj" -scheme "dial8 MacOS" -configuration Release \
  -derivedDataPath "$BUILD/dd" \
  CODE_SIGN_IDENTITY="$SIGN_ID" CODE_SIGN_STYLE=Manual DEVELOPMENT_TEAM="$TEAM_ID" \
  PROVISIONING_PROFILE_SPECIFIER="" CODE_SIGN_ENTITLEMENTS="$ENTITLEMENTS" \
  OTHER_CODE_SIGN_FLAGS="--timestamp" build >"$BUILD/xcodebuild.log" 2>&1 \
  || { tail -30 "$BUILD/xcodebuild.log"; echo "error: build failed, full log: $BUILD/xcodebuild.log" >&2; exit 1; }

STAGE="$BUILD/stage"
APP="$STAGE/Dial8.app"
mkdir -p "$STAGE"
ditto "$BUILD/dd/Build/Products/Release/Dial8.app" "$APP"

echo "==> Re-signing Sparkle helpers"
SPARKLE="$APP/Contents/Frameworks/Sparkle.framework"
if [ -d "$SPARKLE" ]; then
  B="$SPARKLE/Versions/B"
  for helper in "$B/XPCServices/Downloader.xpc" "$B/XPCServices/Installer.xpc" "$B/Autoupdate" "$B/Updater.app"; do
    [ -e "$helper" ] || { echo "error: expected Sparkle helper missing: $helper" >&2; exit 1; }
    sign --preserve-metadata=entitlements,identifier "$helper"
  done
  sign "$SPARKLE"
fi

echo "==> Re-signing app"
sign --entitlements "$ENTITLEMENTS" "$APP"
codesign --verify --deep --strict "$APP"

echo "==> Creating DMG"
ln -s /Applications "$STAGE/Applications"
mkdir -p "$(dirname "$OUT")"
rm -f "$OUT"
hdiutil create -volname "Dial8" -srcfolder "$STAGE" -format UDZO "$OUT" -quiet
codesign --sign "$SIGN_ID" --timestamp "$OUT"

echo "==> Notarizing (profile $NOTARY_PROFILE)"
SUBMIT="$(xcrun notarytool submit "$OUT" --keychain-profile "$NOTARY_PROFILE" --wait 2>&1)" || true
echo "$SUBMIT" | grep -E "id:|status:" | tail -2
if ! grep -q "status: Accepted" <<<"$SUBMIT"; then
  ID="$(sed -n 's/^ *id: //p' <<<"$SUBMIT" | head -1)"
  [ -n "$ID" ] && xcrun notarytool log "$ID" --keychain-profile "$NOTARY_PROFILE" || echo "$SUBMIT"
  echo "error: notarization was not accepted" >&2
  exit 1
fi

echo "==> Stapling"
xcrun stapler staple "$OUT"
spctl -a -t open --context context:primary-signature -v "$OUT"
echo "==> Done: $OUT"
