#!/usr/bin/env bash
# CyRIS portable setup.
#
# Generates a machine-local CONFIG from CONFIG.template, auto-detecting where
# this checkout lives, so teammates never have to hand-edit absolute paths.
# Optional overrides come from a local .env (see .env.example).
#
#   cp .env.example .env      # optional — edit CYRIS_BASE_IMAGE_DIR etc.
#   ./setup.sh
set -euo pipefail

CYRIS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Load optional overrides from .env (KEY=VALUE lines).
if [[ -f "$CYRIS_DIR/.env" ]]; then
  set -a; . "$CYRIS_DIR/.env"; set +a
fi

# cyris_path defaults to this checkout; cyber_range_dir defaults to a subdir of
# it. Both must be absolute with a trailing slash (CyRIS requirement).
CYRIS_PATH="${CYRIS_PATH:-$CYRIS_DIR}"
CYRIS_PATH="${CYRIS_PATH%/}/"
CYBER_RANGE_DIR="${CYBER_RANGE_DIR:-${CYRIS_PATH}cyber_range}"
CYBER_RANGE_DIR="${CYBER_RANGE_DIR%/}/"
GW_MODE="${GW_MODE:-off}"

TEMPLATE="$CYRIS_DIR/CONFIG.template"
OUT="$CYRIS_DIR/CONFIG"
[[ -f "$TEMPLATE" ]] || { echo "ERROR: $TEMPLATE not found" >&2; exit 1; }

sed -e "s|@CYRIS_PATH@|${CYRIS_PATH}|g" \
    -e "s|@CYBER_RANGE_DIR@|${CYBER_RANGE_DIR}|g" \
    -e "s|@GW_MODE@|${GW_MODE}|g" \
    "$TEMPLATE" > "$OUT"

# Runtime dirs CyRIS writes into.
mkdir -p "$CYBER_RANGE_DIR" "$CYRIS_DIR/settings" "$CYRIS_DIR/logs"

echo "Wrote $OUT"
echo "  cyris_path      = $CYRIS_PATH"
echo "  cyber_range_dir = $CYBER_RANGE_DIR"
echo "  gw_mode         = $GW_MODE"

# Base-image sanity check (the base VM is distributed separately — see SETUP.md).
IMG_DIR="${CYRIS_BASE_IMAGE_DIR:-}"
if [[ -z "$IMG_DIR" ]]; then
  echo "  NOTE: CYRIS_BASE_IMAGE_DIR unset — obtain the base VM and set it in .env (see SETUP.md)."
elif [[ -f "$IMG_DIR/basevm.xml" && -f "$IMG_DIR/basevm" ]]; then
  echo "  base image      = $IMG_DIR (basevm + basevm.xml found)"
else
  echo "  WARNING: base VM not found under $IMG_DIR (need basevm + basevm.xml) — see SETUP.md." >&2
fi

echo "Done. Next: create the venv (see SETUP.md), then './run_cyris.sh examples/basic.yml CONFIG'."
