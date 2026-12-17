#!/usr/bin/env bash
set -euo pipefail

DURATION="${1:-20}"
echo "[INFO] Generating CPU load for ${DURATION} seconds..."
echo "[INFO] Open http://localhost:19999 to watch the spike in real time!"

if command -v stress >/dev/null 2>&1; then
    stress --cpu 2 --timeout "${DURATION}s"
else
    timeout "${DURATION}" bash -c 'while :; do :; done' &
    timeout "${DURATION}" bash -c 'while :; do :; done' &
    wait
fi

echo "[SUCCESS] Load test complete."
