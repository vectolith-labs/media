#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-$SCRIPT_DIR/../../vectolith-labs.github.io}"
CARD="${2:-}"

if [ -n "$CARD" ]; then
    cp "$SCRIPT_DIR/../cards/$CARD.png" "$TARGET_DIR/$CARD.png"
    printf "Synced %s to %s\n" "$CARD.png" "$TARGET_DIR"
    exit 0
fi

mkdir -p "$TARGET_DIR"
shopt -s nullglob
found=0
for f in "$SCRIPT_DIR"/../cards/*.png; do
    cp "$f" "$TARGET_DIR/$(basename "$f")"
    printf "Synced %s\n" "$(basename "$f")"
    found=1
done
[ "$found" -eq 1 ] || printf "No rendered cards found; run a card script first\n"
