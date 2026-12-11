#!/usr/bin/env bash
#
# Renders cards/blud-feature-sampling.png from the card text below.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/_card.sh"

card_render blud-feature-sampling <<'EOF'
@ sampling
# vectolith-labs/blud.cpp

~ --max-tokens	128
~ --temperature	0.7
~ --top-k	40
~ --top-p	0.95
~ --repeat-penalty	1.0
~ --seed	-
~ --stop	TEXT, repeatable
~ --threads	N, default all

> blud_infer model.gguf --temperature 0.2 --top-p 0.9 --stop "</answer>" "prompt"
EOF
