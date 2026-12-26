#!/bin/sh
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
"$SCRIPT_DIR/extractJSON.sh" "$@"
EXIT_CODE=$?

printf '\n'
if [ "$EXIT_CODE" -eq 0 ]; then
    printf 'Press Return to close this window...'
else
    printf 'Extraction failed. Press Return to close this window...'
fi
read -r _
exit "$EXIT_CODE"