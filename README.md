# Keyboard config: Corne and Sofle

ZMK firmware for two wireless split keyboards, the Eyelash Corne and the Eyelash Sofle. Both have nice!view
displays and no dongle. Both use [timeless homerow mods](https://github.com/urob/zmk-config#timeless-homerow-mods).

- [Repo setup](#repo-setup)
- [Build](#build)
- [Flash](#flash)
- [Usage guide](#usage-guide)
- [Changing things](#changing-things)
- [Troubleshooting](#troubleshooting)

## Repo setup

Each keyboard is self-contained. The two folders share no files, so a change to one never affects the other.

```
corne/
  README.md                      keymap drawing and layers
  keymap.svg                     the drawing, made by utils/draw.sh
  config/eyelash_corne.keymap    layers, combos, encoder
  config/eyelash_corne.conf      sleep, debounce, RGB, Bluetooth power
  config/homerow_mods.dtsi       homerow mod timings
  config/west.yml                pinned ZMK and module versions
  boards/shields/eyelash_corne/  pins, matrix, per-half settings
  stock-firmware/                vendor builds from June 2026
sofle/                           same layout, eyelash_sofle
build.sh                         builds either keyboard
utils/draw.sh                    draws the layers of both keyboards
utils/keymap-drawer.yaml         labels and style of the drawings
.github/workflows/               one build per keyboard
```

```sh
git clone git@github.com:CarstenOtl/keyboard-config.git ~/code/keyboardCFG
```

To see the history of one keyboard: `git log -- corne` or `git log -- sofle`.

## Build

### On GitHub

Push a change. Only the keyboard you touched is built. Open the **Actions** tab, pick the finished run and
download `corne-firmware` or `sofle-firmware`. To build without a change, use **Run workflow**.

### Locally

Needs only Docker. The first build of each keyboard downloads ZMK and its dependencies; later builds reuse them.

```sh
./build.sh corne          # left, right and settings reset
./build.sh sofle left     # one half only
```

The files land in `firmware/`, for example `firmware/corne_left.uf2`. To start from scratch, delete `.workspace/`.

## Flash

Flash each half separately over USB, with its power switch on. The order doesn't matter.

1. Plug in one half.
2. Press its reset button twice within half a second. It mounts as a USB drive.
3. Copy the matching file onto it. The half restarts by itself, and the drive disappears.

```sh
lsblk -o NAME,LABEL,MOUNTPOINT                          # find the drive
cp firmware/corne_left.uf2 /media/$USER/<DRIVE>/
```

| Keyboard | Left half | Right half |
| --- | --- | --- |
| Corne | `corne_left.uf2` | `corne_right.uf2` |
| Sofle | `sofle_left.uf2` | `sofle_right.uf2` |

A keymap change only needs the **left** half flashed. Flash both after changing `.conf`, `boards/` or `west.yml`.

You can also enter flashing mode from the keyboard, for the half the key is on:

| Keyboard | Left half | Right half |
| --- | --- | --- |
| Corne and Sofle | hold Fn + left Shift | hold Fn + `,` or `H` |

### Settings reset

This clears Bluetooth pairings, the link between the halves and any keymap saved from DYA Studio.

1. Flash `<keyboard>_reset.uf2` to both halves.
2. Flash the normal firmware to both halves.
3. Remove the keyboard from your computer's Bluetooth list and pair it again.

### Back to the vendor firmware

Flash the files in `corne/stock-firmware/` or `sofle/stock-firmware/` the same way.

## Usage guide

The left half is the main one: it talks to the computer, and the right half talks to it. Connect USB to the left
half to type over a cable. USB on the right half only charges and flashes.

### Homerow mods

Tap for the letter, hold for the modifier.

| `D` | `F` | `J` | `K` |
| --- | --- | --- | --- |
| Shift | Ctrl | Ctrl | Shift |

- Use the modifier on the opposite hand from the key: `F` + `C` is same-handed, `J` + `C` is copy.
- For a same-hand shortcut, hold the modifier for about 0.3 s before pressing the key.
- A modifier pressed within 150 ms of another key counts as a letter. For capitals while typing fast, the normal
  Shift key is more reliable.

### Layers

Both keyboards use the same four layers: QWERTY, NUMBER, SYMBOL and Fn. Each keyboard's README has the drawings and
what every layer does:

- [Corne keymap](corne/README.md)
- [Sofle keymap](sofle/README.md), which also covers its extra keys

### Bluetooth and USB

Each profile remembers one computer. Select a free profile, then pair from the computer.

| Action | Keys |
| --- | --- |
| Select a profile | NUMBER + `S` `D` `F` `G`, or on the Sofle SYMBOL + `1` to `5` |
| Clear the current profile | NUMBER or SYMBOL + the Esc key left of `A` |
| Clear all profiles | not assigned |
| Send to USB | SYMBOL + `Z` |
| Send to Bluetooth | SYMBOL + `X` |

### Encoder and joystick

Turning the encoder changes the volume. Pressing it is Space, or mute on NUMBER and Fn.

The joystick gives arrow keys, and Enter when pressed. On the other layers it moves the mouse, and pressing it is a
left click.

### Power

- **Sleep:** automatic after one hour. Any key wakes it.
- **Soft off:** press `Q` `S` `Z` together and hold for 2 seconds. Only the reset button wakes it.
- **Charging:** the power switch must be on. The green LED is lit while charging and goes out when full. If it
  flashes, the switch is off or the battery isn't connected.

## Changing things

| I want to change | Edit |
| --- | --- |
| A key or layer | `<keyboard>/config/eyelash_<keyboard>.keymap` |
| Homerow mod timing | `<keyboard>/config/homerow_mods.dtsi` |
| Sleep, debounce, RGB | `<keyboard>/config/eyelash_<keyboard>.conf` |
| ZMK version | the `revision` lines in `<keyboard>/config/west.yml` |

Key codes are in the [ZMK docs](https://zmk.dev/docs/keymaps/list-of-keycodes).

After changing a key or layer, run `./utils/draw.sh` to update the drawings in each keyboard's README. It needs
[uv](https://docs.astral.sh/uv/) and uses [keymap-drawer](https://github.com/caksoylar/keymap-drawer). Labels are set
in `utils/keymap-drawer.yaml`.

Homerow mod tuning:

| Problem | Change |
| --- | --- |
| Letters appear late | raise `require-prior-idle-ms` |
| Modifier with the other hand comes out as letters | lower `require-prior-idle-ms` |
| Modifiers trigger by accident on one hand | raise `tapping-term-ms` |
| Same-hand shortcuts take too long | lower `tapping-term-ms` |

[DYA Studio](https://studio.dya.cormoran.works/) can edit the keymap live, but it saves to the keyboard and not to
this repo. Those saved edits override the keymap you flash. It connects
over USB only when the output is set to USB, see [Bluetooth and USB](#bluetooth-and-usb).

## Troubleshooting

- **A flashed keymap doesn't show up:** edits saved in DYA Studio are overriding it. Do a [settings reset](#settings-reset).
- **The halves don't connect:** check both power switches, then do a settings reset.
- **Bluetooth is connected but nothing types:** you may be on another profile, or output is set to USB.
- **The display stays blank after flashing:** check that you flashed the right keyboard and half.

## Sources

Based on the vendor repos [zmk-new_corne](https://github.com/a741725193/zmk-new_corne) (`4e29f41`) and
[zmk-sofle](https://github.com/a741725193/zmk-sofle) (`ffcc998`).
