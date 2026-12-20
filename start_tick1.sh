#!/usr/bin/env bash
set -u

cd "$(dirname "$0")"

export PYTHONUNBUFFERED=1
export INITIAL_SYMBOLS="${INITIAL_SYMBOLS:-HYPE,SOL}"

if [ -f requirements.txt ] && grep -qvE '^[[:space:]]*(#|$)' requirements.txt; then
    python3 -m pip install --no-input -r requirements.txt || exit 1
fi

while true; do
    echo "[$(date '+%H:%M:%S')] Starting bot_tick1.py..."
    python3 -u bot_tick1.py
    code=$?
    echo "[$(date '+%H:%M:%S')] Bot exited with code ${code}. Restarting in 3s..."
    sleep 3
done
