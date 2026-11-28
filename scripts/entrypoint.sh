#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -gt 0 ]; then
  exec "$@"
fi

ARGS=()
if [ "${RATE_LIMIT:-false}" = "true" ] || [ "${RATE_LIMIT:-0}" = "1" ]; then
  ARGS+=(--rate-limit)
fi

exec /usr/local/bin/node /opt/pairdrop/server/index.js "${ARGS[@]}"
