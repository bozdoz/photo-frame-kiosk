#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export JAVA_HOME="$PROJECT_ROOT/.build-tools/jdk/jdk-17.0.21.1+2/Contents/Home"
export PATH="$JAVA_HOME/bin:$PATH"
export ANDROID_HOME="$PROJECT_ROOT/.build-tools/android-sdk"
export KIOSK_KEYSTORE="$PROJECT_ROOT/.build-tools/signing/christmas.keystore"
export KIOSK_SITE="$PROJECT_ROOT/kiosk/site"

mkdir -p "$KIOSK_SITE" "$PROJECT_ROOT/artifacts"
cp "$PROJECT_ROOT/christmas.html" "$KIOSK_SITE/index.html"
bash "$PROJECT_ROOT/kiosk/upstream/build.sh"
cp "$PROJECT_ROOT/kiosk/upstream/build/homehq.apk" "$PROJECT_ROOT/artifacts/christmas-kiosk.apk"
"$ANDROID_HOME/build-tools/34.0.0/apksigner" verify --verbose \
  "$PROJECT_ROOT/artifacts/christmas-kiosk.apk"
shasum -a 256 "$PROJECT_ROOT/artifacts/christmas-kiosk.apk"
