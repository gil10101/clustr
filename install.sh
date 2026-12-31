#!/bin/sh
set -eu

DMG_URL="${CLUSTR_DMG_URL:-https://github.com/gil10101/clustr/releases/latest/download/Clustr.dmg}"
FOLDER="${CLUSTR_INSTALL_DIR:-/Applications}"
APP="$FOLDER/Clustr.app"

fail() {
  echo "$1" >&2
  exit 1
}

main() {
  [ "$(uname -s)" = Darwin ] || fail "Clustr runs on a Mac."
  [ "$(sysctl -n hw.optional.arm64 2>/dev/null || echo 0)" = 1 ] || fail "Clustr needs a Mac with Apple silicon."
  [ "$(sw_vers -productVersion | cut -d. -f1)" -ge 13 ] || fail "Clustr needs macOS 13 or later."
  [ -w "$FOLDER" ] || fail "You can't write to $FOLDER. Download Clustr.dmg and drag the app there instead."
  ! pgrep -f "^$APP/Contents/MacOS/Clustr" >/dev/null || fail "Clustr is open. Quit it, then run this again."

  work=$(mktemp -d)
  new="$FOLDER/.Clustr-$$.app"
  trap 'hdiutil detach -quiet "$work/disk" 2>/dev/null || true; rm -rf "$work" "$new"' EXIT
  trap 'exit 1' HUP INT TERM

  echo "Downloading Clustr"
  curl -fL --progress-bar -o "$work/Clustr.dmg" "$DMG_URL" || fail "The download failed. Try again."
  hdiutil attach -quiet -nobrowse -readonly -mountpoint "$work/disk" "$work/Clustr.dmg" || fail "The download is damaged. Try again."
  ditto "$work/disk/Clustr.app" "$new"
  codesign --verify --deep --strict "$new" 2>/dev/null || fail "The download is damaged. Try again."

  if [ -e "$APP" ]; then
    mv "$APP" "$work/old.app" || fail "macOS did not let Terminal replace Clustr. Delete the old one, then run this again."
  fi
  if ! mv "$new" "$APP"; then
    [ ! -e "$work/old.app" ] || mv "$work/old.app" "$APP"
    fail "Clustr could not be put in $FOLDER."
  fi
  echo "Clustr is in $FOLDER. Open it from there."
}

main
