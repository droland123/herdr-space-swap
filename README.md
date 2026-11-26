# Space Swap

A [Herdr](https://herdr.dev) mod: move the focused space one place left or right with a key.

Herdr's app can move a space, but only with `space.move {id, index}` — a runtime id and an
absolute position — so no `keys.json` binding can reach it. This mod reads the focused space
and its neighbour, calls `space.move`, and closes itself.


| Key | Does |
|---|---|
| `alt-shift-pageup` | Move the focused space one place earlier |
| `alt-shift-pagedown` | Move the focused space one place later |
| `alt-shift-left` | Swap the focused pane with the pane to its left |
| `alt-shift-down` | Swap the focused pane with the pane below |
| `alt-shift-up` | Swap the focused pane with the pane above |
| `alt-shift-right` | Swap the focused pane with the pane to its right |

Moving stops at the edge of the space's machine block, the same rule `space.move` uses: spaces
on another machine are not crossed. Two mods, one per direction, because a key cannot pass an
argument to a mod command; each opens as a throwaway overlay, moves, and closes.

## Add it

```sh
git clone https://github.com/droland123/herdr-space-swap.git
cd herdr-space-swap && sh install.sh
```

Or by hand: copy `mods/space-swap-prev` and `mods/space-swap-next` into
`~/.config/herdr-app/mods/`, then merge `keys.json` into your own.
