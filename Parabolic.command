#!/bin/bash
# One-click launcher for Parabolic on macOS (Apple Silicon)

# Get the directory where this script resides
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"

# Launch the run script which handles environment setup
"$SCRIPT_DIR/run.sh"
