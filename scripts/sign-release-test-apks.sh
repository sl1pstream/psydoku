#!/usr/bin/env bash
set -euo pipefail

# Signs Psydoku releaseTest APKs and names them:
#   app-...-releaseTest-signed-<versionName>.apk
#
# Usage:
#   ./scripts/sign-release-test-apks.sh [apk_dir]
#
# Defaults:
#   apk_dir: app/build/outputs/apk/psydoku/releaseTest
#   keystore: ~/.android/debug.keystore (KS, KS_PASS)
#   apksigner: $ANDROID_SDK_ROOT/build-tools/37.0.0/apksigner (APKSIGNER)

APK_DIR="${1:-app/build/outputs/apk/psydoku/releaseTest}"
KS="${KS:-$HOME/.android/debug.keystore}"
KS_PASS="${KS_PASS:-pass:android}"
SDK="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-$HOME/Android/Sdk}}"
APKSIGNER_BIN="${APKSIGNER:-$SDK/build-tools/37.0.0/apksigner}"

if [[ ! -d "$APK_DIR" ]]; then
  echo "APK dir not found: $APK_DIR" >&2
  exit 1
fi
if [[ ! -x "$APKSIGNER_BIN" ]]; then
  echo "apksigner not found/executable: $APKSIGNER_BIN" >&2
  exit 1
fi
if [[ ! -f "$KS" ]]; then
  echo "Keystore not found: $KS" >&2
  exit 1
fi

VERSION=""
META="$APK_DIR/output-metadata.json"
if [[ -f "$META" ]]; then
  VERSION="$(python3 - <<'PY' "$META"
import json,sys
meta=json.load(open(sys.argv[1]))
# All elements share the same versionName for this variant.
print(meta["elements"][0]["versionName"])
PY
)"
fi

if [[ -z "$VERSION" ]]; then
  echo "Could not determine versionName (missing $META?)" >&2
  exit 1
fi

shopt -s nullglob
unsigned=( "$APK_DIR"/*-unsigned.apk )
if (( ${#unsigned[@]} == 0 )); then
  echo "No *-unsigned.apk files found in $APK_DIR" >&2
  exit 1
fi

for f in "${unsigned[@]}"; do
  base="$(basename "$f")"
  # app-psydoku-arm64-v8a-releaseTest-unsigned.apk -> app-psydoku-arm64-v8a-releaseTest-signed-<version>.apk
  out="$APK_DIR/${base%-unsigned.apk}-signed-${VERSION}.apk"
  "$APKSIGNER_BIN" sign --ks "$KS" --ks-pass "$KS_PASS" --out "$out" "$f"
  rm -f "$f" "$f.idsig" "$out.idsig"
  echo "signed: $(basename "$out")"
done
