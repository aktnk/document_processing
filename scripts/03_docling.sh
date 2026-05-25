#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="/workspace"
IN_DIR="$BASE_DIR/docs/raw/docling_target"
OUT_DIR="$BASE_DIR/docs/tables"
LOG_DIR="$BASE_DIR/docs/logs"

mkdir -p "$OUT_DIR" "$LOG_DIR"

echo "[docling] start"
echo "  input : $IN_DIR"
echo "  output: $OUT_DIR"

uv run --frozen docling convert \
  "$IN_DIR" \
  --output "$OUT_DIR" \
  > "$LOG_DIR/docling.log" 2&>1

echo "[docling] done"
echo "log: $LOG_DIR/docling.log"

