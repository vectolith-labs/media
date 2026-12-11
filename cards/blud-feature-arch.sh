#!/usr/bin/env bash
#
# Renders cards/blud-feature-arch.png from the card text below.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/_card.sh"

card_render blud-feature-arch <<'EOF'
@ architecture
# vectolith-labs/blud.cpp

| One dispatch layer over per-ISA kernels.
| Scalar path stays as the reference.

~ x86-64	AVX2, AVX-512
~ arm64	NEON
~ fallback	scalar
~ dtypes	F32, F16, Q8_0, K-quants
~ build	cmake -DCMAKE_BUILD_TYPE=Release
EOF
