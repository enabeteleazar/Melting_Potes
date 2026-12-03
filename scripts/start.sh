#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

PIDFILE=".server.pid"

if [ ! -f "dist/index.html" ]; then
    echo "Erreur : compilation absente."
    echo "Lance d'abord pnpm build."
    exit 1
fi

if [ -f "$PIDFILE" ]; then
    PID=$(cat "$PIDFILE")

    if kill -0 "$PID" 2>/dev/null; then
        echo "Melting Potes est déjà démarré (PID: $PID)"
        exit 0
    fi

    rm -f "$PIDFILE"
fi

nohup ./node_modules/.bin/vite preview \
    --host 0.0.0.0 \
    --port 5184 \
    --strictPort \
    > server.log 2>&1 < /dev/null &

PID=$!
echo "$PID" > "$PIDFILE"

echo "Melting Potes démarré."
echo "PID : $PID"
echo "Adresse : http://192.168.1.22:5184"
