#!/bin/sh
# Install Space Swap: copy both mods and merge the space keys into keys.json.
set -eu
CFG="$HOME/.config/herdr-app"
HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
mkdir -p "$CFG/mods"
cp -R "$HERE/mods/space-swap-prev" "$HERE/mods/space-swap-next" "$CFG/mods/"

python3 - "$CFG/keys.json" "$HERE/keys.json" <<'PY'
import json, os, sys
target, new = sys.argv[1], json.load(open(sys.argv[2]))
d = json.load(open(target)) if os.path.exists(target) else {}
g = d.setdefault("global", {})
for k, v in new["global"].items():
    if k in g and g[k] != v:
        print(f"keeping your binding for {k}: {g[k]}")
    else:
        g[k] = v
json.dump(d, open(target, "w"), indent=2)
open(target, "a").write("\n")
PY

herdr-app check "$CFG/mods/space-swap-prev"
herdr-app check "$CFG/mods/space-swap-next"
echo "done: if the keys do nothing, focus the Herdr window once"
