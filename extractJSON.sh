#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

if ! command -v uv >/dev/null 2>&1; then
    printf '%s\n' \
        "Error: uv is not installed or is not on PATH." \
        "Install uv from https://docs.astral.sh/uv/getting-started/installation/ and try again." >&2
    exit 1
fi

if [[ ! -d "$SCRIPT_DIR/mods" ]]; then
    printf '%s\n' \
        "Error: The mods folder does not exist." \
        "Create a mods folder beside this script and put the mod .jar files in it." >&2
    exit 1
fi

shopt -s nullglob
mod_jars=("$SCRIPT_DIR/mods/"*.jar)
if (( ${#mod_jars[@]} == 0 )); then
    printf '%s\n' \
        "Error: No mod .jar files were found in the mods folder." \
        "Put the mod .jar files directly inside the mods folder and try again." >&2
    exit 1
fi

echo "Extracting mod strings..."
uv run --locked mods-string-extractor extract \
    --mods "$SCRIPT_DIR/mods" \
    --output "$SCRIPT_DIR/extracted"
echo "Extraction complete. Results are in: $SCRIPT_DIR/extracted"