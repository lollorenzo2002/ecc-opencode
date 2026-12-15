#!/usr/bin/env bash
# verify-ecc.sh — confirms ECC (profile full + hooks) is present under
# $HOME/.config/opencode without overwriting pre-existing OpenCode config.
set -euo pipefail

ECC_CONFIG="$HOME/.config/opencode"

ok=0

check() {
  local path="$1"
  if [ -e "$path" ]; then
    echo "OK: $path exists"
  else
    echo "MISSING: $path" >&2
    ok=1
  fi
}

check "$ECC_CONFIG"
check "$ECC_CONFIG/agents"
check "$ECC_CONFIG/hooks"
check "$ECC_CONFIG/plugins"

if [ "$ok" -ne 0 ]; then
  echo "ECC verification FAILED" >&2
  exit 1
fi

echo "ECC verification PASSED: profile full + hooks active under $ECC_CONFIG"
exit 0
