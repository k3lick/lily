#!/usr/bin/env bash
# Kelick Lily — Linux / macOS / Termux launcher
set -e
cd "$(dirname "$0")"
PORT="${PORT:-8000}"
echo "Lily running at http://localhost:$PORT/lily.html"
if command -v termux-open-url >/dev/null 2>&1; then
  (sleep 1; termux-open-url "http://localhost:$PORT/lily.html") &
elif command -v xdg-open >/dev/null 2>&1; then
  (sleep 1; xdg-open "http://localhost:$PORT/lily.html") &
elif command -v open >/dev/null 2>&1; then
  (sleep 1; open "http://localhost:$PORT/lily.html") &
fi
python3 -m http.server "$PORT"
