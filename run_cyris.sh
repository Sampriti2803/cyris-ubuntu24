#!/bin/bash
# Wrapper script to run cyris with sudo using the virtual environment's Python

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
sudo "$SCRIPT_DIR/.venv/bin/python3" "$SCRIPT_DIR/main/cyris.py" "$@"
