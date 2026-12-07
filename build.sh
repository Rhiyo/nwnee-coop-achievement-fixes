#!/usr/bin/env bash
# Build the mod.
#
#   development fix -> CoopAchievementFixes/development/   (the Workshop item)
#   override hooks  -> fallback/override/                  (optional fallback)
#
# Needs nwn_script_comp from neverwinter.nim
# (https://github.com/niv/neverwinter.nim/releases) and an NWN:EE install:
#
#   NWN_SCRIPT_COMP=/path/to/nwn_script_comp NWN_ROOT="/path/to/Neverwinter Nights" ./build.sh
set -euo pipefail
cd "$(dirname "$0")"

COMP="${NWN_SCRIPT_COMP:-nwn_script_comp}"
: "${NWN_ROOT:?set NWN_ROOT to the game install folder}"
NWM="$NWN_ROOT/data/nwm"

# An empty user directory keeps the builder's own override/development
# folders out of the build.
EMPTY_UD="$(mktemp -d)"
trap 'rm -rf "$EMPTY_UD"' EXIT
comp() { "$COMP" --root "$NWN_ROOT" --userdirectory "$EMPTY_UD" --quiet "$@"; }

DEV=CoopAchievementFixes/development
mkdir -p "$DEV" fallback/override

# Each patched campaign script is compiled against its own campaign module,
# so it picks up that module's includes. hx_inc_meph.nss is an include (the
# patched copy sits next to the ten Mephistopheles scripts that use it).
build_module() { # <source dir> <campaign module file>
    local src="src/development/$1"
    local files=()
    for f in "$src"/*.nss; do
        [ "$(basename "$f")" = hx_inc_meph.nss ] || files+=("$f")
    done
    comp --erfs "$NWM/$2" --dirs "$src" -d "$DEV" -c "${files[@]}"
}
build_module Prelude       Prelude.nwm
build_module Chapter4      Chapter4.nwm
build_module XP1-Chapter_2 "XP1-Chapter 2.nwm"
build_module XP2_Chapter3  XP2_Chapter3.nwm

# Fallback hooks replace base-game scripts, so they're compiled against the
# base game only.
comp --dirs fallback/src -d fallback/override -c fallback/src/nw_d2_intl.nss fallback/src/nw_d2_intn.nss

ls -l "$DEV" fallback/override
