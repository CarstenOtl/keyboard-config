#!/usr/bin/env bash
# Draw the layers of both keyboards into <keyboard>/keymap.svg. Needs uv (https://docs.astral.sh/uv/).
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

keymap() { uvx --from keymap-drawer==0.23.0 keymap -c utils/keymap-drawer.yaml "$@"; }

for kb in corne sofle; do
    keymap parse -z "$kb/config/eyelash_$kb.keymap" |
        keymap draw -d "$kb/boards/shields/eyelash_$kb/eyelash_$kb-layouts.dtsi" \
            -s QWERTY NUMBER SYMBOL Fn --keys-only -o "$kb/keymap.svg" -
    echo "$kb/keymap.svg"
done
