#!/usr/bin/env bash
set -euo pipefail
cd /workspace/repo
SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
for p in W1-A W1-B W1-C W2-A W2-B W2-C; do
  git apply --3way "$SCRIPT_DIR/golden_patches/${p}.patch"
  git add -A
  git -c user.name=Oracle -c user.email=oracle@sophialabs.ca commit -m "apply ${p}"
done
