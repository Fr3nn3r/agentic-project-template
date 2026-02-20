#!/usr/bin/env bash
# Start the backend (uvicorn) dev server.
# Usage: ./scripts/dev/start-backend.sh [port]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$(dirname "$SCRIPT_DIR")")"

PORT="${1:-8000}"

echo "=== Backend Server ==="
echo "Port: $PORT"
echo "URL:  http://localhost:$PORT"
echo "Press Ctrl+C to stop."
echo ""

cd "$REPO_DIR"

# Activate venv if available
if [ -f ".venv/bin/activate" ]; then
    source .venv/bin/activate
fi

PYTHONPATH=src uvicorn myapp.api.main:app \
    --reload \
    --host 0.0.0.0 \
    --port "$PORT"
