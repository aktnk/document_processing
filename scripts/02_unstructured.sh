#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="/workspace"
MD_DIR="$BASE_DIR/docs/markdown"
OUT_DIR="$BASE_DIR/docs/elements"
LOG_DIR="$BASE_DIR/docs/logs"

mkdir -p "$OUT_DIR" "$LOG_DIR"

echo "[unstructured] start"
echo "  input : $MD_DIR"
echo "  output: $OUT_DIR"

uv run --frozen unstructured partition \
  --input "$MD_DIR" \
  --output-format json \
  --output-dir "$OUT_DIR" \
  > "$LOG_DIR/unstructured.log" 2&>1

echo "[unstructured] done"
echo "log: $LOG_DIR/unstructured.log"

