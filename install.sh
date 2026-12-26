#!/usr/bin/env bash

# install.sh
set -euo pipefall

TARGET_DIR="${HOME}/.local/share/bash"
TARGET_FILE="${TARGET_DIR}/vbm-functions.sh

mkdir -p "$TARGET_DIR"
cp "$(dirname "$0")/vbm-functions.sh" "$TARGET_FILE"

echo "Installed to $TARGET_FILE"
