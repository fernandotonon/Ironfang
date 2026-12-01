#!/usr/bin/env bash
# Regenerate game assets with QtMeshEditor 3.73 best path and promote into
# assets/exported|rigged|runtime. Characters keep their shipped animations via
# UniRig + retarget (scripts/retarget-old-anims.sh).
#
#   scripts/regen-and-promote.sh                     # all game assets except Broken Cart
#   scripts/regen-and-promote.sh Goblin "Orc Archer" # named only
#   WATCHDOG_SECS=2700 PRESET=balanced scripts/regen-and-promote.sh
#
set -euo pipefail
cd "$(dirname "$0")/.."
export QTMESH_NO_TELEMETRY=1

DEV_Q="$HOME/QtMeshEditor/build_local/bin/QtMeshEditor.app/Contents/MacOS/QtMeshEditor"
Q="${QTMESH:-$([ -x "$DEV_Q" ] && echo "$DEV_Q" || echo qtmesh)}"
export QTMESH="$Q"
CHAR_SH="${CHAR_SH:-$HOME/.claude/skills/qtmesh-character-pipeline/scripts/qtmesh-character.sh}"
SWAP="$HOME/.claude/skills/qtmesh-character-pipeline/scripts/swap_left_right_names.py"
TRIS="${TRIS:-10000}"
TEX="${TEX:-1024}"
SEED="${SEED:-42}"
PRESET="${PRESET:-balanced}"
WATCHDOG_SECS="${WATCHDOG_SECS:-2700}"

# Game assets from scripts/refresh-runtime.sh (Broken Cart already regenerated).
DEFAULT_NAMES=(
  Goblin "Orc Archer" Orc Ogre
  "Clan Fortress" "War Foundry" "Iron Deposit"
  "Large Rocks" "Small Rocks" "Dead Ironwood tree"
  Arrow "Bloodmaw Outpost" Watchtower "Bloodmaw Gate"
  "Prisoner Cage" "Steam Vent" "Ruined Foundry"
  "Bloodmaw Fortress" "Iron Crown"
)

NAMES=("$@")
if [[ ${#NAMES[@]} -eq 0 ]]; then NAMES=("${DEFAULT_NAMES[@]}"); fi

is_unit() {
  case "$1" in Goblin|Orc|"Orc Archer"|Ogre) return 0;; *) return 1;; esac
}

runtime_spec() {
  # name → folder:Type
  case "$1" in
    Goblin) echo "goblin:Goblin";;
    Orc) echo "orc:Orc";;
    "Orc Archer") echo "orc_archer:OrcArcher";;
    Ogre) echo "ogre:Ogre";;
    "Clan Fortress") echo "clan_fortress:ClanFortress";;
    "War Foundry") echo "war_foundry:WarFoundry";;
    "Iron Deposit") echo "iron_deposit:IronDeposit";;
    "Large Rocks") echo "large_rocks:LargeRocks";;
    "Small Rocks") echo "small_rocks:SmallRocks";;
    "Dead Ironwood tree") echo "dead_tree:DeadIronwoodtree";;
    Arrow) echo "arrow:Arrow";;
    "Bloodmaw Outpost") echo "bloodmaw_outpost:BloodmawOutpost";;
    Watchtower) echo "watchtower:Watchtower";;
    "Bloodmaw Gate") echo "gate:BloodmawGate";;
    "Prisoner Cage") echo "prisoner_cage:PrisonerCage";;
    "Steam Vent") echo "steam_vent:SteamVent";;
    "Ruined Foundry") echo "ruined_foundry:RuinedFoundry";;
    "Bloodmaw Fortress") echo "bloodmaw_fortress:BloodmawFortress";;
    "Iron Crown") echo "iron_crown:IronCrown";;
    *) echo "";;
  esac
}

backup_dir() {
  local name="$1" kind="$2" src="$3"
  local dest="assets/qtmesh-projects/backups/${kind}-${name}-$(date +%Y%m%d-%H%M%S)"
  [[ -e "$src" ]] || return 0
  mkdir -p "$(dirname "$dest")"
  cp -R "$src" "$dest"
  echo "  backup → $dest"
}

generate_mesh() {
  local name="$1" img="assets/source-images/$name.png" out_glb="$2" log="$3"
  local work; work=$(mktemp -d)
  local tmp_glb="$work/model.glb"
  [[ -f "$img" ]] || { echo "FAIL $name: no source image"; return 1; }

  echo "== generate $name (TRELLIS.2 $PRESET, matting best, tris=$TRIS)"
  (
    "$Q" generate3d "$img" -o "$tmp_glb" --backend trellis2 --preset "$PRESET" \
      --matting best --target-tris "$TRIS" --texture-size "$TEX" --seed "$SEED" \
      >>"$log" 2>&1
    echo "exit:$?" >>"$log"
  ) &
  local pid=$!
  local deadline=$(( $(date +%s) + WATCHDOG_SECS ))
  while kill -0 "$pid" 2>/dev/null; do
    if [[ $(date +%s) -ge $deadline ]]; then
      echo "WATCHDOG: $name $PRESET exceeded ${WATCHDOG_SECS}s → kill, fallback fast" | tee -a "$log"
      # Kill the whole tree (generate3d → trellis-cli) and WAIT until none remain.
      # Starting fast while balanced trellis-cli is still dying OOMs/reboots Macs.
      local kids
      kids=$(pgrep -P "$pid" 2>/dev/null || true)
      kill "$pid" $kids 2>/dev/null || true
      sleep 2
      kill -9 "$pid" $kids 2>/dev/null || true
      # trellis-cli is often a grandchild — sweep by image path
      pkill -f "trellis-cli .*QtMeshEditor-" 2>/dev/null || true
      pkill -f "generate3d ${img}" 2>/dev/null || true
      wait "$pid" 2>/dev/null || true
      local waited=0
      while pgrep -f 'trellis-cli|QtMeshEditor.*generate3d' >/dev/null 2>&1; do
        if [[ $waited -ge 60 ]]; then
          echo "WATCHDOG: forcing leftover trellis/generate3d kill" | tee -a "$log"
          pkill -9 -f 'trellis-cli' 2>/dev/null || true
          pkill -9 -f 'QtMeshEditor.*generate3d' 2>/dev/null || true
          break
        fi
        sleep 2
        waited=$((waited + 2))
      done
      sleep 3
      rm -f "$tmp_glb"
      "$Q" generate3d "$img" -o "$tmp_glb" --backend trellis2 --preset fast \
        --matting best --target-tris "$TRIS" --texture-size "$TEX" --seed "$SEED" \
        >>"$log" 2>&1 || { rm -rf "$work"; return 1; }
      break
    fi
    sleep 20
  done
  wait "$pid" 2>/dev/null || true

  if [[ ! -s "$tmp_glb" ]]; then
    echo "FAIL generate $name (see $log)"; rm -rf "$work"; return 1
  fi

  mkdir -p "$(dirname "$out_glb")"
  # Clear previous export contents when promoting into exported/
  if [[ "$(dirname "$out_glb")" == assets/exported/* ]]; then
    find "$(dirname "$out_glb")" -mindepth 1 -maxdepth 1 ! -name . -exec rm -rf {} + 2>/dev/null || true
  fi
  cp "$tmp_glb" "$out_glb"
  # Sidecar textures / material next to the temp glb
  local base="${tmp_glb%.glb}"
  shopt -s nullglob
  for f in "$work"/*.{png,material}; do
    cp "$f" "$(dirname "$out_glb")/"
  done
  # Full-res source sidecar → gitignored sources/
  for f in "$work"/*_source.qtm3d; do
    mkdir -p assets/qtmesh-projects/sources
    mv "$f" "assets/qtmesh-projects/sources/${name}_source.qtm3d"
  done
  shopt -u nullglob
  python3 scripts/resize-textures-1024.py "$(dirname "$out_glb")" >>"$log" 2>&1 || true
  rm -rf "$work"
  local tris
  tris=$("$Q" info "$out_glb" --json 2>/dev/null | python3 -c 'import json,sys;print(json.load(sys.stdin).get("triangles","?"))' 2>/dev/null || echo '?')
  echo "OK   mesh $name ($tris tris)"
}

promote_unit() {
  local name="$1"
  local regen="assets/regen/$name"
  local model="$regen/1_model.glb"
  local exported="assets/exported/$name"
  local rigged="assets/rigged/$name/${name}_rigged.glb"
  local log="$regen/log.txt"
  mkdir -p "$regen/previews" "$exported" "assets/rigged/$name"
  : >>"$log"

  backup_dir "$name" exported "$exported"
  # Keep old rigged until retarget succeeds; backup a copy.
  backup_dir "$name" "rigged" "assets/rigged/$name"

  generate_mesh "$name" "$model" "$log" || return 1
  # Also place mesh into exported/ as the new static source
  mkdir -p "$exported"
  find "$exported" -mindepth 1 -maxdepth 1 ! -name . -exec rm -rf {} + 2>/dev/null || true
  cp "$model" "$exported/$name.glb"
  shopt -s nullglob
  for f in "$regen"/*.{png,material}; do cp "$f" "$exported/"; done
  # Textures may sit next to model from generate into regen — collect from model dir
  for f in "$(dirname "$model")"/*.{png,material}; do
    [[ -f "$f" ]] || continue
    [[ "$(basename "$f")" == "$(basename "$model")" ]] && continue
    cp "$f" "$exported/" 2>/dev/null || true
  done
  shopt -u nullglob
  python3 scripts/resize-textures-1024.py "$exported" >>"$log" 2>&1 || true

  echo "== UniRig $name"
  if [[ -x "$CHAR_SH" ]]; then
    "$CHAR_SH" --name "$name" --out "$regen" --tris "$TRIS" --texture "$TEX" --seed "$SEED" \
      --preset "$PRESET" --rig-only --qtmesh "$Q" >>"$log" 2>&1 \
      || { echo "FAIL rig $name (see $log)"; return 1; }
  else
    QTMESH_ONNX_PREFER_GPU=0 "$Q" rig "$model" --algo unirig --skin -o "$regen/2_rig.glb" --json \
      >"$regen/rig.json" 2>>"$log" \
      || { echo "FAIL rig $name"; return 1; }
  fi
  if [[ -f "$SWAP" ]] && ! python3 "$SWAP" "$regen/2_rig.glb" --check >>"$log" 2>&1; then
    echo "  repairing Left/Right joint names"
    python3 "$SWAP" "$regen/2_rig.glb" -o "$regen/2_rig.glb" >>"$log" 2>&1 || true
  fi

  echo "== retarget shipped animations → new rig: $name"
  if ! scripts/retarget-old-anims.sh "$name" >>"$log" 2>&1; then
    echo "FAIL retarget $name (see $log)"; return 1
  fi
  [[ -s "$regen/final.glb" ]] || { echo "FAIL $name: no final.glb"; return 1; }

  cp "$regen/final.glb" "$rigged"
  shopt -s nullglob
  for f in "$exported"/*.png; do cp "$f" "assets/rigged/$name/"; done
  shopt -u nullglob
  echo "  clips:"; "$Q" anim "$rigged" --list | sed 's/^/    /'

  local spec folder type
  spec=$(runtime_spec "$name")
  folder="${spec%%:*}"; type="${spec##*:}"
  echo "== import runtime $name → assets/runtime/$folder"
  python3 scripts/import-runtime.py "$rigged" "assets/runtime/$folder" --name "$type" \
    --one-shot Attack,Hit,Death,Gather 2>&1 | tail -3
  # Resize balsam maps
  if [[ -d "assets/runtime/$folder/maps" ]]; then
    python3 - "$folder" <<'PY'
import os, sys
from PIL import Image
folder = sys.argv[1]
d = f"assets/runtime/{folder}/maps"
for f in os.listdir(d):
    if not f.lower().endswith((".png", ".jpg", ".jpeg")): continue
    p = os.path.join(d, f)
    im = Image.open(p)
    if im.size != (1024, 1024):
        im.resize((1024, 1024), Image.Resampling.LANCZOS).save(p, optimize=True)
        print(f"  resized {f} {im.size} -> 1024")
PY
  fi
  echo "OK   unit $name"
}

promote_static() {
  local name="$1"
  local exported="assets/exported/$name"
  local log="assets/qtmesh-projects/logs/${name// /_}-regen.log"
  mkdir -p "$exported" assets/qtmesh-projects/logs
  backup_dir "$name" exported "$exported"
  generate_mesh "$name" "$exported/$name.glb" "$log" || return 1
  "$Q" turntable "$exported/$name.glb" --studio --frames 8 \
    -o "$exported/${name}_turntable.png" >/dev/null 2>>"$log" || true

  local spec folder type
  spec=$(runtime_spec "$name")
  [[ -n "$spec" ]] || { echo "OK   static $name (no runtime mapping)"; return 0; }
  folder="${spec%%:*}"; type="${spec##*:}"
  echo "== import runtime $name → assets/runtime/$folder"
  python3 scripts/import-runtime.py "$exported/$name.glb" "assets/runtime/$folder" --name "$type" 2>&1 | tail -3
  if [[ -d "assets/runtime/$folder/maps" ]]; then
    python3 - "$folder" <<'PY'
import os, sys
from PIL import Image
folder = sys.argv[1]
d = f"assets/runtime/{folder}/maps"
for f in os.listdir(d):
    if not f.lower().endswith((".png", ".jpg", ".jpeg")): continue
    p = os.path.join(d, f)
    im = Image.open(p)
    if im.size != (1024, 1024):
        im.resize((1024, 1024), Image.Resampling.LANCZOS).save(p, optimize=True)
PY
  fi
  echo "OK   static $name"
}

echo "qtmesh=$($Q --version 2>/dev/null | head -1) preset=$PRESET tris=$TRIS tex=$TEX seed=$SEED"
echo "assets (${#NAMES[@]}): ${NAMES[*]}"
echo

fails=0
ok=0
for name in "${NAMES[@]}"; do
  echo "######## $name ########"
  S=$(date +%s)
  if is_unit "$name"; then
    if promote_unit "$name"; then ok=$((ok+1)); else fails=$((fails+1)); fi
  else
    if promote_static "$name"; then ok=$((ok+1)); else fails=$((fails+1)); fi
  fi
  echo "---- $name done in $(( $(date +%s) - S ))s (ok=$ok fail=$fails) ----"
  echo
done

echo "== refresh assetmeta + footOffsets + manifest"
python3 scripts/gen-asset-meta.py
python3 scripts/update-asset-offsets.py
python3 scripts/gen-asset-manifest.py

echo "done. ok=$ok failures=$fails"
exit "$fails"
