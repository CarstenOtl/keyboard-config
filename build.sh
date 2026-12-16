#!/usr/bin/env bash
# Build firmware for one keyboard: ./build.sh <corne|sofle> [left|right|reset|all]
# Runs inside the ZMK Docker image. Output goes to firmware/<keyboard>_<part>.uf2
set -euo pipefail

IMAGE=zmkfirmware/zmk-build-arm:stable
BOARD=nice_nano//zmk
root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

usage() { echo "usage: ./build.sh <corne|sofle> [left|right|reset|all]" >&2; exit 1; }
kb=${1:-}; part=${2:-all}
case $kb in corne|sofle) ;; *) usage ;; esac
case $part in left|right|reset) parts=$part ;; all) parts="left right reset" ;; *) usage ;; esac

if [ -z "${IN_ZMK_IMAGE:-}" ]; then
    exec docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -e IN_ZMK_IMAGE=1 \
        -v "$root:/repo" -w /repo "$IMAGE" ./build.sh "$kb" "$part"
fi

# Dependencies live in .workspace/<keyboard>, refreshed only when west.yml changes.
ws=$root/.workspace/$kb
mkdir -p "$ws/config" "$root/firmware"
cd "$ws"
if ! cmp -s "$root/$kb/config/west.yml" .fetched; then
    cp "$root/$kb/config/west.yml" config/west.yml
    [ -d .west ] || west init -l config
    for try in 1 2 3; do
        west update --fetch-opt=--filter=tree:0 && break
        [ "$try" -lt 3 ] || exit 1
        sleep 5
    done
    cp config/west.yml .fetched
fi
west zephyr-export

for p in $parts; do
    snippet=(); extra=()
    case $p in
        left)  shield="eyelash_${kb}_left nice_view"
               snippet=(-S studio-rpc-usb-uart)
               extra=(-DCONFIG_ZMK_STUDIO=y -DCONFIG_ZMK_STUDIO_LOCKING=n) ;;
        right) shield="eyelash_${kb}_right nice_view" ;;
        reset) shield=settings_reset ;;
    esac
    west build -p -s zmk/app -d "build/$p" -b "$BOARD" "${snippet[@]}" -- \
        -DZMK_CONFIG="$root/$kb/config" -DZMK_EXTRA_MODULES="$root/$kb" \
        -DSHIELD="$shield" "${extra[@]}"
    cp "build/$p/zephyr/zmk.uf2" "$root/firmware/${kb}_$p.uf2"
done
ls -l "$root/firmware/${kb}"_*.uf2
