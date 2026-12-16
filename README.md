# ZMK config: Corne and Sofle

Firmware for two wireless split keyboards (Eyelash Corne and Eyelash Sofle, nice!view displays, no dongle).

| Change | File |
| --- | --- |
| Keymaps | `config/eyelash_corne.keymap`, `config/eyelash_sofle.keymap` |
| Homerow mod timings (shared) | `config/homerow_mods.dtsi` |
| Sleep, debounce, RGB | `config/eyelash_corne.conf`, `config/eyelash_sofle.conf` |
| Pins and matrix | `boards/shields/` |

Homerow mods, pinky to index: GUI, Alt, Shift, Ctrl, mirrored on the right. They follow
[urob's timeless homerow mods](https://github.com/urob/zmk-config#timeless-homerow-mods).

## Build and flash

1. Push. GitHub Actions builds everything; download `firmware` from the finished run.
2. Plug in one half by USB and press reset twice quickly. It mounts as a USB drive.
3. Copy that half's `.uf2` onto it. Repeat for the other half.

Keymap edits saved from DYA Studio live on the keyboard and override the keymap in this repo.
If a flashed keymap doesn't show up, flash `settings_reset` to both halves, then the firmware again.
This also clears Bluetooth pairings.

`stock-firmware/` holds the vendor's June 2026 builds, for going back.

## Sources

Merged from [zmk-new_corne](https://github.com/a741725193/zmk-new_corne) (`4e29f41`) and
[zmk-sofle](https://github.com/a741725193/zmk-sofle) (`ffcc998`). Dependencies are pinned in `config/west.yml`.
