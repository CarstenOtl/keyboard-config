# Sofle keymap

The layers of the Eyelash Sofle. They match the [Corne](../corne/README.md), plus some extra keys.
Building, flashing and everything the two keyboards share is in the [main README](../README.md).

![Sofle layers](keymap.svg)

Small text at the bottom of a key is what it does when held, except on mouse keys, where it is part of the name.
▽ falls through to the layer below, and red marks the key that holds the layer.

The drawing is made from [`config/eyelash_sofle.keymap`](config/eyelash_sofle.keymap). Run `./utils/draw.sh` in the
repo root to update it.

## Layers

| Layer | Hold | Contents |
| --- | --- | --- |
| NUMBER | key left of the Backspace thumb | numbers, arrows on `H` `J` `K` `L`, Home/End, Page Up/Down, Bluetooth, RGB |
| SYMBOL | key right of the Space thumb | symbols, brackets, mouse buttons |
| Fn | Backspace or Space thumb | F1 to F12, mouse buttons, reset, flashing mode |

Media keys are on Fn: `X` previous, `C` play/pause, `V` next, `B` mute.

## Extra keys

The Sofle has a number row and two more keys at the outer end of each bottom row.

| Layer | Number row | Outer bottom row |
| --- | --- | --- |
| QWERTY | Esc, `1` to `0`, Backspace | left: Ctrl, GUI; right: Shift, Delete |
| NUMBER | `` ` ``, F1 to F10 | same as QWERTY |
| SYMBOL | `~`, Bluetooth profiles 1 to 5, F6 to F10 | same as QWERTY |
| Fn | same as QWERTY | same as QWERTY |

LAYER4 is empty, with no key assigned to reach it.
