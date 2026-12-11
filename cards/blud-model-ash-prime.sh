#!/usr/bin/env bash
#
# Renders cards/blud-model-ash-prime.png from the card text below.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/_card.sh"

card_render blud-model-ash-prime <<'EOF'
@ ash prime
# vectolith-labs/ash-prime

~ author	Vectolith Labs
~ base	Qwen3-8B
~ format	GGUF
~ task	reasoning, instructions
~ quants	vectolith-labs/ash-prime-GGUF
~ runtime	blud.cpp

> blud_infer ash-prime-Q4_K_M.gguf "explain the architecture"
EOF
