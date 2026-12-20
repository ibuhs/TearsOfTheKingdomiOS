#!/bin/bash
# tools/build.sh <folder with your game, its 1.4.3 update and any DLC> <prod.keys> [iphone|ipad|mac]
# The result is local/TearsOfTheKingdom.ipa (unsigned), or for mac the command that starts the test version.
# The cheats of docs/CHEATS.md are put in, all off. NO_CHEATS=1 leaves their list out.
set -euo pipefail
[ $# -ge 2 ] || { sed -n '2,4p' "$0"; exit 1; }
abs() { (cd "$(dirname "$1")" && echo "$PWD/$(basename "$1")"); }
game=$(abs "$1"); keys=$(abs "$2"); target=${3:-iphone}; mods=()
cd "$(dirname "$0")/.."; root=$PWD
if [ -z "${NO_CHEATS:-}" ]; then mods=(--mods "$root/mods"); fi
[ -f nx18/.zelda-patched ] || { echo "run tools/setup.sh first"; exit 1; }
mkdir -p local
common=("$game" -k "$keys" --title-id 0100F2C0115B6000 -p v720896 --work-dir "$root/local/build" --progress lines ${mods[@]+"${mods[@]}"})
cd nx18; export PATH="$PWD/.venv/bin:$PATH"
case $target in
  iphone|ipad) python scripts/build_ipa_from_nsp.py "${common[@]}" --platform ios --device "$target" -o "$root/local/TearsOfTheKingdom.ipa" ;;
  mac) python scripts/build_ipa_from_nsp.py "${common[@]}" --platform mac; echo "Start it with the command above" ;;
  *) echo "unknown target: $target"; exit 1 ;;
esac
