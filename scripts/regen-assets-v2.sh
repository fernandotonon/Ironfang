#!/usr/bin/env bash
# Regenerate Ironfang 3D assets with the current QtMeshEditor best path, leaving
# production assets untouched so they can be compared afterwards.
#
#   Mesh:   TRELLIS.2 --preset balanced --matting best --no-source
#   Units:  UniRig (--algo unirig --skin → SkinTokens) + retarget old clips
#           (Kimodo looked worse; see scripts/retarget-old-anims.sh)
#   Props:  static mesh only
#
#   scripts/regen-assets-v2.sh                  # everything
#   scripts/regen-assets-v2.sh Goblin Orc       # named assets only
#   scripts/regen-assets-v2.sh --mesh-only …
#   scripts/regen-assets-v2.sh --units-only …
#
# Output: assets/regen/<Name>/{1_model.glb,2_rig.glb,final.glb,previews/,log.txt,report.json}
# Old assets stay in assets/exported|rigged|runtime.
set -euo pipefail
cd "$(dirname "$0")/.."
export QTMESH_NO_TELEMETRY=1

Q="${QTMESH:-qtmesh}"
CHAR_SH="${CHAR_SH:-$HOME/.claude/skills/qtmesh-character-pipeline/scripts/qtmesh-character.sh}"
TRIS="${TRIS:-10000}"
TEX="${TEX:-1024}"
SEED="${SEED:-42}"
PRESET="${PRESET:-balanced}"
STAGE=all   # all | mesh | units
NAMES=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mesh-only) STAGE=mesh; shift;;
    --units-only) STAGE=units; shift;;
    --tris) TRIS="$2"; shift 2;;
    --texture) TEX="$2"; shift 2;;
    --seed) SEED="$2"; shift 2;;
    --preset) PRESET="$2"; shift 2;;
    -h|--help) sed -n '2,18p' "$0"; exit 0;;
    *) NAMES+=("$1"); shift;;
  esac
done

if [[ ${#NAMES[@]} -eq 0 ]]; then
  for f in assets/source-images/*.png; do NAMES+=("$(basename "${f%.png}")"); done
fi

# Name → game clip list (name|seconds|kimodo prompt). Props have no entry.
clip_specs_for() {
  case "$1" in
    Goblin)
      echo 'Idle|3|a goblin standing idle, relaxed, breathing, weight shifting slightly'
      echo 'Walk|2|a goblin walking forward at a steady, natural pace'
      echo 'Attack|1.5|a goblin swinging a pickaxe overhead to strike with both hands'
      echo 'Hit|0.8|a goblin recoiling from a hit to the torso'
      echo 'Death|2|a goblin collapsing to the ground and dying'
      echo 'Gather|3|a goblin repeatedly swinging a pickaxe downward at the ground as if mining ore'
      ;;
    Orc)
      echo 'Idle|3|an orc warrior standing idle in a ready fighting stance, breathing'
      echo 'Walk|2|an orc warrior walking forward at a steady, upright pace'
      echo 'Attack|1.5|an orc warrior swinging a cleaver overhead with the right hand'
      echo 'Hit|0.8|an orc warrior recoiling from a hit to the body'
      echo 'Death|2.5|an orc warrior collapsing to the ground and dying'
      ;;
    "Orc Archer")
      echo 'Idle|3|an orc archer standing idle holding a bow, breathing, weight shifting slightly'
      echo 'Walk|2|an orc archer walking forward at a steady, upright pace'
      echo 'Attack|1.2|an orc archer drawing a bow and releasing an arrow forward'
      echo 'Hit|0.8|an orc archer recoiling from a hit to the body'
      echo 'Death|2.5|an orc archer collapsing to the ground and dying'
      ;;
    Ogre)
      echo 'Idle|3|a large ogre standing idle, heavy breathing, weight shifting slightly'
      echo 'Walk|2|a large ogre walking forward at a slow, heavy pace'
      echo 'Attack|1.6|a large ogre slamming a hammer down with both hands'
      echo 'Hit|0.8|a large ogre recoiling from a heavy hit'
      echo 'Death|2.5|a large ogre collapsing heavily to the ground and dying'
      ;;
  esac
}

is_unit() { [[ -n "$(clip_specs_for "$1")" ]]; }

mkdir -p assets/regen
echo "qtmesh=$($Q --version 2>/dev/null | head -1) preset=$PRESET tris=$TRIS tex=$TEX seed=$SEED stage=$STAGE"
echo "assets: ${NAMES[*]}"

regen_mesh() {
  local name="$1"
  local img="assets/source-images/$name.png"
  local out="assets/regen/$name"
  local model="$out/1_model.glb"
  [[ -f "$img" ]] || { echo "SKIP $name (no source image)"; return 0; }
  mkdir -p "$out/previews"
  if [[ -s "$model" ]]; then
    echo "SKIP mesh $name (exists)"
    return 0
  fi
  local S; S=$(date +%s)
  echo "== generate $name (TRELLIS.2 $PRESET, matting best, --no-source)"
  # One at a time: balanced TRELLIS saturates the GPU.
  if ! "$Q" generate3d "$img" -o "$model" --backend trellis2 --preset "$PRESET" \
      --matting best --no-source --target-tris "$TRIS" --texture-size "$TEX" \
      --seed "$SEED" >"$out/generate.txt" 2>>"$out/log.txt"; then
    echo "FAIL generate $name (see $out/log.txt)"
    return 1
  fi
  [[ -s "$model" ]] || { echo "FAIL generate $name (empty glb)"; return 1; }
  "$Q" turntable "$model" --studio --frames 8 -o "$out/previews/model.png" >/dev/null 2>>"$out/log.txt" || true
  # Side-by-side reference from the current production export, when present.
  if [[ -s "assets/exported/$name/$name.glb" ]]; then
    "$Q" turntable "assets/exported/$name/$name.glb" --studio --frames 8 \
      -o "$out/previews/old_model.png" >/dev/null 2>>"$out/log.txt" || true
  fi
  echo "OK   mesh $name $(( $(date +%s) - S ))s  ($("$Q" info "$model" --json 2>/dev/null | python3 -c 'import json,sys;print(json.load(sys.stdin).get("triangles","?"))' 2>/dev/null || echo ?) tris)"
}

regen_unit() {
  local name="$1"
  is_unit "$name" || return 0
  local out="assets/regen/$name"
  local model="$out/1_model.glb"
  local final="$out/final.glb"
  [[ -s "$model" ]] || { echo "SKIP unit $name (no mesh yet)"; return 0; }
  if [[ -s "$final" ]]; then
    echo "SKIP unit $name (final exists)"
    return 0
  fi
  local S; S=$(date +%s)
  echo "== rig+anim $name (UniRig + retarget old clips)"

  # Prefer the shared character pipeline script (checks UniRig didn't fall back).
  if [[ -x "$CHAR_SH" ]]; then
    if ! "$CHAR_SH" --name "$name" --out "$out" --tris "$TRIS" --texture "$TEX" --seed "$SEED" \
        --preset "$PRESET" --rig-only --qtmesh "$Q" >>"$out/log.txt" 2>&1; then
      echo "FAIL rig $name (see $out/log.txt)"; return 1
    fi
  else
    QTMESH_ONNX_PREFER_GPU=0 "$Q" rig "$model" --algo unirig --skin -o "$out/2_rig.glb" --json \
      >"$out/rig.json" 2>>"$out/log.txt"
  fi
  # qtmesh 3.64.0 still labels UniRig Left at -X on some meshes — always verify/repair.
  local SWAP="$HOME/.claude/skills/qtmesh-character-pipeline/scripts/swap_left_right_names.py"
  if [[ -f "$SWAP" ]] && ! python3 "$SWAP" "$out/2_rig.glb" --check >>"$out/log.txt" 2>&1; then
    echo "  repairing Left/Right joint names on $name"
    python3 "$SWAP" "$out/2_rig.glb" -o "$out/2_rig.glb" >>"$out/log.txt" 2>&1 \
      || { echo "FAIL left/right repair $name"; return 1; }
  fi
  # Keep the shipped animations: Kimodo on the new UniRig looked worse than the
  # existing clips. Retarget assets/rigged → 2_rig with a body-only bonemap.
  local old_rigged="assets/rigged/$name/${name}_rigged.glb"
  if [[ ! -s "$old_rigged" ]]; then
    echo "FAIL unit $name (no $old_rigged to retarget from)"; return 1
  fi
  if ! scripts/retarget-old-anims.sh "$name" >>"$out/log.txt" 2>&1; then
    echo "FAIL retarget $name (see $out/log.txt)"; return 1
  fi
  [[ -s "$final" ]] || { echo "FAIL unit $name (no final.glb)"; return 1; }
  # Old vs new clip sheets when an old rigged GLB exists.
  for clip in Idle Walk Attack; do
    "$Q" turntable "$old_rigged" --animation "$clip" --frames 8 \
      -o "$out/previews/old_$clip.png" >/dev/null 2>>"$out/log.txt" || true
    "$Q" turntable "$final" --animation "$clip" --frames 8 \
      -o "$out/previews/new_$clip.png" >/dev/null 2>>"$out/log.txt" || true
  done
  echo "OK   unit $name $(( $(date +%s) - S ))s"
}

fails=0
for name in "${NAMES[@]}"; do
  if [[ "$STAGE" == all || "$STAGE" == mesh ]]; then
    regen_mesh "$name" || fails=$((fails + 1))
  fi
  if [[ "$STAGE" == all || "$STAGE" == units ]]; then
    regen_unit "$name" || fails=$((fails + 1))
  fi
done

echo "done. failures=$fails  output=assets/regen/"
exit "$fails"
