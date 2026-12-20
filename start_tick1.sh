#!/usr/bin/env bash
set -u

cd "$(dirname "$0")"

export PYTHONUNBUFFERED=1
export INITIAL_SYMBOLS="${INITIAL_SYMBOLS:-HYPE,SOL}"

python3 -u web_keepalive.py &
WEB_PID=$!

trap 'kill "$WEB_PID" 2>/dev/null || true' EXIT

while true; do
    echo "Starting DeepX trading bot..."
    python3 -u bot_tick1.py
    code=$?
    echo "Bot exited with code ${code}. Restarting in 3 seconds..."
    sleep 3
done
