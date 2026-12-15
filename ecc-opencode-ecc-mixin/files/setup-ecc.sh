#!/usr/bin/env bash
# setup-ecc.sh — installs Everything Claude Code (ECC) into $HOME/.config/opencode.
# Respects $HOME; never writes to /root.
set -euo pipefail

ECC_DIR="$HOME/ECC"

# Clone ECC from GitHub (public, no credentials needed).
if [ -d "$ECC_DIR" ]; then
  echo "ECC already present at $ECC_DIR, skipping clone"
else
  git clone https://github.com/affaan-m/ECC.git "$ECC_DIR"
fi

cd "$ECC_DIR"

npm install
npm run build:opencode
./install.sh --profile full --target opencode --enable-hooks

echo "ECC installed (profile full, hooks enabled) into $HOME/.config/opencode"
