#!/usr/bin/env bash
# Renders every card script in this directory to a PNG.

set -euo pipefail

here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
status=0

for script in "$here"/blud-*.sh; do
    [ -e "$script" ] || continue
    if ! bash "$script" > /dev/null; then
        printf 'failed: %s\n' "$(basename "$script")" >&2
        status=1
    fi
done

exit "$status"
