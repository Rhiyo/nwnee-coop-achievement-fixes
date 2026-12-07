#!/usr/bin/env bash
# Compile the hook scripts into CoopAchievementFixes/override/.
#
# Needs nwn_script_comp from neverwinter.nim
# (https://github.com/niv/neverwinter.nim/releases) and an NWN:EE install.
#
#   NWN_SCRIPT_COMP=/path/to/nwn_script_comp NWN_ROOT=/path/to/game ./build.sh
#
# The scripts are compiled against the base game only (no campaign module),
# because they replace base-game scripts globally.
set -euo pipefail
cd "$(dirname "$0")"

COMP="${NWN_SCRIPT_COMP:-nwn_script_comp}"
OUT=CoopAchievementFixes/override
ROOT_ARGS=()
[ -n "${NWN_ROOT:-}" ] && ROOT_ARGS=(--root "$NWN_ROOT")

mkdir -p "$OUT"
# An empty user directory keeps the user's own override/development
# folders out of the build.
EMPTY_UD="$(mktemp -d)"
trap 'rm -rf "$EMPTY_UD"' EXIT

"$COMP" "${ROOT_ARGS[@]}" --userdirectory "$EMPTY_UD" --dirs src \
    -d "$OUT" -c src/nw_d2_intl.nss src/nw_d2_intn.nss

ls -l "$OUT"
