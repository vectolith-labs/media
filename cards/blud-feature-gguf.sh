#!/usr/bin/env bash
#
# Renders cards/blud-feature-gguf.png from the card text below.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/_card.sh"

card_render blud-feature-gguf <<'EOF'
@ native GGUF
# vectolith-labs/blud.cpp

| Header, metadata and tensor parsing in plain C.
| No Python, no PyTorch, no foreign runtime.

~ arch	Llama, Mistral, Qwen2, Qwen3
~ quants	F16, Q8_0, Q6_K, Q5_K_M, Q4_K_M
~ tools	blud_infer, libblud

> blud_infer model.gguf "hello"
EOF
