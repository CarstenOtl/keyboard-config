# Corne keymap

The layers of the Eyelash Corne.
Building, flashing and everything the two keyboards share is in the [main README](../README.md).

![Corne layers](keymap.svg)

Small text at the bottom of a key is what it does when held, except on mouse keys, where it is part of the name.
▽ falls through to the layer below, and red marks the key that holds the layer.

The drawing is made from [`config/eyelash_corne.keymap`](config/eyelash_corne.keymap). Run `./utils/draw.sh` in the
repo root to update it.

## Layers

| Layer | Hold | Contents |
| --- | --- | --- |
| NUMBER | left middle thumb | numbers, arrows on `H` `J` `K` `L`, Home/End, Page Up/Down, Bluetooth, RGB |
| SYMBOL | right middle thumb | symbols, brackets, mouse buttons |
| Fn | Backspace or Space thumb | F1 to F12, mouse buttons, reset, flashing mode |

Media keys are on Fn: `X` previous, `C` play/pause, `V` next, `B` mute.
