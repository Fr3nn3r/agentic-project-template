#!/usr/bin/env bash
# Start the frontend (Vite) dev server.
# Usage: ./scripts/dev/start-ui.sh [frontend_port] [backend_port]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$(dirname "$SCRIPT_DIR")")"

FE_PORT="${1:-5173}"
BE_PORT="${2:-8000}"

echo "=== Frontend Server ==="
echo "Frontend:    http://localhost:$FE_PORT"
echo "Backend API: http://localhost:$BE_PORT"
echo "Press Ctrl+C to stop."
echo ""

cd "$REPO_DIR/ui"

# Install node deps if needed
if [ ! -d "node_modules" ]; then
    echo "Installing node dependencies..."
    npm install
fi

export VITE_PORT="$FE_PORT"
export VITE_API_PORT="$BE_PORT"
npm run dev -- --host 0.0.0.0
