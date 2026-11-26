# Space Swap

Two mods for the Herdr desktop app that move the focused space one place with a key.
Herdr can move a space only by absolute position (`space.move {id, index}`), which no key
binding can supply, so each direction is its own mod.


## What you see

Nothing: both mods have `"place": "none"` and live only as the overlay their key opens.
Press the key and the Spaces sidebar order changes; the overlay closes in the same frame,
so the only visible effect is the moved space. At the first or last space of a machine
block nothing moves.

## How it behaves

- `alt-shift-pageup` moves the focused space one place earlier, `alt-shift-pagedown` one
  place later.
- The move stays inside the space's machine block, the rule `space.move` enforces; a space
  on another machine is never crossed.
- No space open, or a space already at the edge: the overlay opens and closes with no
  command sent.
- Nothing polls, nothing runs while the keys are idle.

## Built from

- `mods/space-swap-prev/` and `mods/space-swap-next/`, each `mod.json` + `main.js`.
- `main.js`: a `View` whose `init` reads `spaces()` and `focused` space order, then
  `run("space.move", { id, index })` with `index = neighbour + 1`. `render` calls
  `closeOverlay(props().overlay)`. `checking()` skips the move under `herdr-app check`.
- `keys.json` binds both keys to `mod.open:<mod>`.
- No `exec`, no `hc`, no network, no files read or written.

## Watch out

- A key cannot pass an argument to a mod command, which is why there are two mods.
- The overlay is the mechanism, not decoration: `mod.open` is the only way a key reaches a
  mod with `"place": "none"`.
- `space.move`’s `index` is 1-based and global; the mod passes the neighbour’s position + 1
  and lets the app clamp to the machine block.
- If the key does nothing, another app or the desktop took the chord. Check `herdr-app
  status` and the keys dialog (`ctrl-?`).

## Done when

- `herdr-app check mods/space-swap-prev` and `…-next` exit 0.
- With three spaces open, `alt-shift-pagedown` on the second puts it third and leaves focus
  on it; `alt-shift-pageup` twice returns it to first.
- At the first space, `alt-shift-pageup` changes nothing and shows no dialog.
