#!/bin/bash
# Regenerate the hashed uv lock files that ddistro_component installs from, one per PyTorch channel.
# Usage: scripts/lock.sh [path/to/uv]   (uv 0.13.15, the version DwemerDistro Core pins)
set -euo pipefail

cd "$(dirname "$0")/.."
uv="${1:-uv}"
for channel in cu130 cu128 cpu; do
    "$uv" pip compile --quiet --python-version 3.11 --python-platform x86_64-manylinux_2_28 --torch-backend "$channel" --generate-hashes --no-header --no-annotate requirements.txt -o "locks/$channel.txt"
done
