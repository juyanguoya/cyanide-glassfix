#!/usr/bin/env bash
# Local build on macOS: clone Cyanide-terminus @ beta-9, apply the glassfix
# patch, build an unsigned IPA. Usage: bash build-local.sh [B|A|both]   (default B)
set -euo pipefail
VARIANT="${1:-B}"
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/cyanide-build"
echo "==> work dir: $WORK  (variant $VARIANT)"
rm -rf "$WORK"; mkdir -p "$WORK"; cd "$WORK"
echo "==> xcodebuild:"; xcodebuild -version || { echo "!! Xcode not found"; exit 2; }
echo "==> cloning Cyanide-terminus @ beta-9"
git clone --branch beta-9 --depth 1 https://github.com/kolbicz/Cyanide-terminus.git src
cd src
case "$VARIANT" in
  A|a)       git apply --verbose "$HERE/patches/variant-a-no-background-loop.patch" ;;
  both|BOTH) git apply --verbose "$HERE/patches/variant-b-skip-applibrary-scan.patch" "$HERE/patches/variant-a-no-background-loop.patch" ;;
  *)         git apply --verbose "$HERE/patches/variant-b-skip-applibrary-scan.patch" ;;
esac
git --no-pager diff --stat
echo "==> building (this takes a while)"
./build.sh
IPA="$(ls -t build/Cyanide-*.ipa | head -1)"
DEST="$HOME/Desktop/$(basename "$IPA")"
cp "$IPA" "$DEST" 2>/dev/null || DEST="$HOME/$(basename "$IPA")" && cp "$IPA" "$DEST"
echo "==================================================="
echo "BUILD OK -> $DEST"
echo "==================================================="
