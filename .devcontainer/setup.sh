#!/usr/bin/env bash
set -euo pipefail

if ! command -v curl >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y curl
fi

if ! command -v elan >/dev/null 2>&1; then
  curl --proto '=https' --tlsv1.2 -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
    | sh -s -- -y --default-toolchain none
fi

export PATH="$HOME/.elan/bin:$PATH"
WORKSPACE="${CODESPACE_VSCODE_FOLDER:-$(git rev-parse --show-toplevel)}"
cd "$WORKSPACE/v22/lean"

lean --version
lake --version
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
