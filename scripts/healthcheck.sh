#!/usr/bin/env bash
set -euo pipefail
PORT="${PORT:-3000}"
curl -fsS --max-time 5 "http://127.0.0.1:${PORT}/" | grep -i "PairDrop" >/dev/null
