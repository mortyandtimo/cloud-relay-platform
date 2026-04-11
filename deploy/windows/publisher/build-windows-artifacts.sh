#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/../../.." && pwd)"
APP_DIR="$ROOT_DIR/apps/desktop-console"
OUT_DIR="$ROOT_DIR/outputs/windows-publisher"
PORTABLE_DIR="$OUT_DIR/CloudRelayPublisherPortable"
BUNDLED_AGENT="$APP_DIR/src-tauri/runtime/client-agent.exe"
SOURCE_AGENT="$ROOT_DIR/deploy/bin/windows-amd64/client-agent.exe"

mkdir -p "$OUT_DIR"
rm -rf "$PORTABLE_DIR"
mkdir -p "$PORTABLE_DIR/runtime"
mkdir -p "$PORTABLE_DIR/logs"

cp "$SOURCE_AGENT" "$BUNDLED_AGENT"

pushd "$APP_DIR" >/dev/null
npm install
npm run build
npm run tauri:build
popd >/dev/null

BUNDLE_DIR="$APP_DIR/src-tauri/target/release/bundle"
if [ -d "$BUNDLE_DIR/msi" ]; then
  find "$BUNDLE_DIR/msi" -maxdepth 1 -type f -name '*.msi' -exec cp {} "$OUT_DIR/" \;
fi
if [ -d "$BUNDLE_DIR/nsis" ]; then
  find "$BUNDLE_DIR/nsis" -maxdepth 1 -type f -name '*.exe' -exec cp {} "$OUT_DIR/" \;
fi

if [ -f "$APP_DIR/src-tauri/target/x86_64-pc-windows-gnu/release/cloud-relay-publisher.exe" ]; then
  cp "$APP_DIR/src-tauri/target/x86_64-pc-windows-gnu/release/cloud-relay-publisher.exe" "$PORTABLE_DIR/CloudRelayPublisher.exe"
fi
cp "$SOURCE_AGENT" "$PORTABLE_DIR/runtime/client-agent.exe"
cp "$ROOT_DIR/deploy/windows/desktop/desktop-config.json.example" "$PORTABLE_DIR/desktop-config.json"
cp "$ROOT_DIR/deploy/windows/desktop/README.txt" "$PORTABLE_DIR/README.txt"

pushd "$OUT_DIR" >/dev/null
rm -f CloudRelayPublisherPortable.zip
zip -qr CloudRelayPublisherPortable.zip CloudRelayPublisherPortable
popd >/dev/null

echo "$OUT_DIR"
