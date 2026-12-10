#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-$SCRIPT_DIR/../../vectolith-labs.github.io}"

mkdir -p "$TARGET_DIR"
cp "$SCRIPT_DIR/../cards/llama.cpp-feature-cache-reuse.png" "$TARGET_DIR/f0.png"
printf "Synced Vectolith Labs media to %s\n" "$TARGET_DIR"
