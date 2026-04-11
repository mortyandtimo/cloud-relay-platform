#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
APP_DIR="$ROOT_DIR/apps/desktop-console"
OUT_DIR="$ROOT_DIR/outputs/windows-publisher"
FINAL_DIR="$OUT_DIR/final"
PORTABLE_DIR="$OUT_DIR/CloudRelayPublisherPortable"
SETUP_DIR="$OUT_DIR/CloudRelayPublisherSetup"
INSTALLER_SRC="$OUT_DIR/installer-src"
TARGET_EXE="$APP_DIR/src-tauri/target/x86_64-pc-windows-msvc/release/cloud-relay-publisher.exe"
SOURCE_AGENT="$ROOT_DIR/deploy/bin/windows-amd64/client-agent.exe"
BUNDLED_AGENT="$APP_DIR/src-tauri/runtime/client-agent.exe"

mkdir -p "$OUT_DIR" "$FINAL_DIR" "$PORTABLE_DIR/runtime" "$SETUP_DIR/runtime" "$INSTALLER_SRC/payload/runtime"
rm -rf "$PORTABLE_DIR" "$SETUP_DIR"
mkdir -p "$PORTABLE_DIR/runtime" "$PORTABLE_DIR/logs" "$SETUP_DIR/runtime" "$SETUP_DIR/logs" "$INSTALLER_SRC/payload/runtime"

cp "$SOURCE_AGENT" "$BUNDLED_AGENT"
cp "$TARGET_EXE" "$PORTABLE_DIR/CloudRelayPublisher.exe"
cp "$TARGET_EXE" "$SETUP_DIR/CloudRelayPublisher.exe"
cp "$TARGET_EXE" "$INSTALLER_SRC/payload/CloudRelayPublisher.exe"
cp "$SOURCE_AGENT" "$PORTABLE_DIR/runtime/client-agent.exe"
cp "$SOURCE_AGENT" "$SETUP_DIR/runtime/client-agent.exe"
cp "$SOURCE_AGENT" "$INSTALLER_SRC/payload/runtime/client-agent.exe"
cp "$ROOT_DIR/deploy/windows/desktop/desktop-config.json.example" "$SETUP_DIR/desktop-config.json"
cp "$ROOT_DIR/deploy/windows/desktop/README.txt" "$PORTABLE_DIR/README.txt"
cp "$ROOT_DIR/deploy/windows/publisher/README.txt" "$SETUP_DIR/README.txt"
cp "$ROOT_DIR/deploy/windows/publisher/README.txt" "$INSTALLER_SRC/payload/README.txt"

pushd "$OUT_DIR" >/dev/null
rm -f CloudRelayPublisherPortable.zip CloudRelayPublisherPayload.zip CloudRelayPublisherSetup-x64.exe
zip -qr CloudRelayPublisherPortable.zip CloudRelayPublisherPortable
zip -qr CloudRelayPublisherPayload.zip CloudRelayPublisherSetup
popd >/dev/null

go build -o "$OUT_DIR/CloudRelayPublisherSetup-x64.exe" "$INSTALLER_SRC/main.go"

cp "$TARGET_EXE" "$FINAL_DIR/CloudRelayPublisher.exe"
cp "$OUT_DIR/CloudRelayPublisherPortable.zip" "$FINAL_DIR/CloudRelayPublisher-x64-portable.zip"
cp "$OUT_DIR/CloudRelayPublisherSetup-x64.exe" "$FINAL_DIR/CloudRelayPublisherSetup-x64.exe"

echo "$FINAL_DIR"
