#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_DIR="${NDLOCR_LITE_SRC:-$ROOT_DIR/tools/ndlocr-lite-src}"
SITE_DIR="${NDLOCR_LITE_SITE:-$ROOT_DIR/tools/ndlocr-lite-site}"
VENV_DIR="${NDLOCR_LITE_VENV:-$ROOT_DIR/tools/ndlocr-lite-venv}"
REPO_URL="${NDLOCR_LITE_REPO_URL:-https://github.com/ndl-lab/ndlocr-lite.git}"

if ! command -v git >/dev/null 2>&1; then
  echo "git is required" >&2
  exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 is required" >&2
  exit 1
fi

mkdir -p "$(dirname "$SRC_DIR")" "$(dirname "$SITE_DIR")" "$(dirname "$VENV_DIR")"

if [ ! -d "$SRC_DIR/.git" ]; then
  git clone --depth 1 "$REPO_URL" "$SRC_DIR"
else
  git -C "$SRC_DIR" pull --ff-only
fi

install_with_system_python() {
  mkdir -p "$SITE_DIR"
  python3 -m pip install --upgrade --target "$SITE_DIR" -r "$SRC_DIR/requirements.txt"
}

install_with_venv() {
  if [ ! -x "$VENV_DIR/bin/python" ]; then
    python3 -m venv "$VENV_DIR"
  fi
  "$VENV_DIR/bin/python" -m pip install --upgrade pip setuptools wheel
  "$VENV_DIR/bin/python" -m pip install -r "$SRC_DIR/requirements.txt"
}

MODE="system-python"
if ! install_with_system_python; then
  if [ "${NDLOCR_LITE_ALLOW_VENV_FALLBACK:-1}" != "1" ]; then
    echo "System python install failed and venv fallback is disabled." >&2
    exit 1
  fi
  install_with_venv
  MODE="venv"
fi

echo "Installed ndlocr-lite source at: $SRC_DIR"
echo "Installed ndlocr-lite mode:      $MODE"
echo "Installed ndlocr-lite site at:   $SITE_DIR"
echo "Installed ndlocr-lite venv at:   $VENV_DIR"
echo "Run with: ./scripts/ndlocr-lite --help"
