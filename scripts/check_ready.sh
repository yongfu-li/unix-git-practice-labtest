#!/usr/bin/env bash
# Pre-push style checks (local). Exit non-zero if not ready.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

fail=0
ok() { echo "OK  $*"; }
bad() { echo "!!  $*"; fail=1; }

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  if [[ -n "$(git status --porcelain)" ]]; then
    bad "working tree not clean — commit or stash"
  else
    ok "working tree clean"
  fi
  if git ls-files | grep -E '^(build/|logs/)|\.log$' >/dev/null; then
    bad "build/ or logs tracked — fix .gitignore / unstage"
  else
    ok "no build/logs tracked"
  fi
else
  bad "not a git repo"
fi

if [[ -f .gitignore ]] && grep -q 'build/' .gitignore && grep -q 'logs/' .gitignore; then
  ok ".gitignore covers build/ and logs/"
else
  bad ".gitignore incomplete"
fi

if bash scripts/run_demo.sh >/dev/null; then
  ok "run_demo.sh exits 0"
else
  bad "run_demo.sh failed"
fi

if [[ "$fail" -eq 0 ]]; then
  echo "Ready to push."
  exit 0
fi
echo "Not ready."
exit 1
