#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "INFO  demo: starting"
echo "INFO  demo: checking src/"
test -f src/main.v
echo "INFO  demo: checking tb/"
test -f tb/test_main.v

if [[ -f .env ]]; then
  # shellcheck disable=SC1091
  set -a
  # naive load KEY=VAL lines
  while IFS= read -r line || [[ -n "$line" ]]; do
    [[ -z "$line" || "$line" =~ ^# ]] && continue
    export "$line"
  done < .env
  set +a
  echo "INFO  demo: loaded .env (TOOLS=${TOOLS:-unset})"
else
  echo "WARN  demo: no .env (copy .env.example)"
fi

if [[ -d external/shared-ip ]] && [[ -f external/shared-ip/README.md ]]; then
  echo "INFO  demo: submodule shared-ip present"
else
  echo "WARN  demo: submodule not initialized (optional)"
fi

echo "INFO  demo: PASS"
exit 0
