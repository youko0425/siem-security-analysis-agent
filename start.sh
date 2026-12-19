#!/usr/bin/env bash
# One-click launcher for the complete local 智慧守網精靈 SIEM stack.
# Run from Git Bash / WSL: ./start.sh
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"
PYTHON_BIN="${PYTHON_BIN:-python}"
PORT="${SIEM_PORT:-8000}"

say() { printf '\n[SIEM] %s\n' "$*"; }
die() { printf '\n[SIEM] ERROR: %s\n' "$*" >&2; exit 1; }
command -v "$PYTHON_BIN" >/dev/null 2>&1 || die "找不到 Python：$PYTHON_BIN"

say "啟動智慧守網精靈 SIEM"
exec "$PYTHON_BIN" start.py --port "$PORT" "$@"
