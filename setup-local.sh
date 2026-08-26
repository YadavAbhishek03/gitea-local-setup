#!/usr/bin/env bash

set -e
set -u
set -o pipefail

PROJECT_DIR="$(pwd)"
GITEA_BINARY="$PROJECT_DIR/gitea"
GITEA_PORT=3000
GITEA_URL="http://localhost:3000"

echo "========================================"
echo "      Gitea Local Setup"
echo "========================================"

echo
echo "[CHECK] Verifying project directory..."

if [[ ! -f "$PROJECT_DIR/go.mod" || ! -f "$PROJECT_DIR/Makefile" ]]; then
    echo "[ERROR] This script must be run from the Gitea project root."
    exit 1
fi

echo "[OK] Correct Gitea project directory detected."

check_command() {
    local command_name="$1"

    if ! command -v "$command_name" >/dev/null 2>&1; then
        echo "[ERROR] Required tool '$command_name' is not installed or not in PATH."
        exit 1
    fi

    echo "[OK] $command_name is installed."
}

echo
echo "[CHECK] Verifying required tools..."

check_command "git"
check_command "go"
check_command "node"
check_command "pnpm"
check_command "npm"
check_command "make"
check_command "ss"

echo
echo "[INFO] Dependency versions:"
echo "  Git:    $(git --version)"
echo "  Go:     $(go version)"
echo "  Node:   $(node --version)"
echo "  pnpm:   $(pnpm --version)"
echo "  npm:    $(npm --version)"
echo "  Make:   $(make --version | head -n 1)"

check_port() {
    local port="$1"

    if ss -ltn | awk '{print $4}' | grep -qE ":${port}$"; then
        echo "[ERROR] Port $port is already in use."
        echo "[INFO] Please stop the process using port $port and run the script again."
        exit 1
    fi

    echo "[OK] Port $port is available."
}

echo
echo "[CHECK] Checking port $GITEA_PORT..."
check_port "$GITEA_PORT"

echo
echo "[BUILD] Building Gitea from source..."

if ! make build; then
    echo "[ERROR] Gitea build failed."
    exit 1
fi

echo "[OK] Gitea build completed successfully."

echo
echo "[CHECK] Verifying Gitea binary..."

if [[ ! -f "$GITEA_BINARY" ]]; then
    echo "[ERROR] Gitea binary was not created."
    exit 1
fi

if [[ ! -x "$GITEA_BINARY" ]]; then
    echo "[ERROR] Gitea binary exists but is not executable."
    exit 1
fi

echo "[OK] Gitea binary created and is executable."

echo
echo "[START] Starting Gitea web server..."
echo "[INFO] Local URL: $GITEA_URL"

if ! "$GITEA_BINARY" web; then
    echo "[ERROR] Failed to start Gitea web server."
    exit 1
fi
