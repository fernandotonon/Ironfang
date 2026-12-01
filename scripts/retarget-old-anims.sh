#!/usr/bin/env bash
# Put the SHIPPED (old) animations onto the NEW UniRig meshes.
# Kimodo clips on the regen units looked worse; this keeps motion from
# assets/rigged/<Name>/<Name>_rigged.glb and drives assets/regen/<Name>/2_rig.glb.
#
# Body-only bonemaps avoid joint_* finger name collisions between UniRig generations.
set -euo pipefail
cd "$(dirname "$0")/.."
export QTMESH_NO_TELEMETRY=1
Q="${QTMESH:-qtmesh}"

NAMES=("$@")
if [[ ${#NAMES[@]} -eq 0 ]]; then
  NAMES=(Goblin Orc "Orc Archer" Ogre)
fi

write_bonemap() {
  local name="$1" out="assets/regen/$name/body.bonemap"
  Q="$Q" python3 - "$name" "$out" <<'PY'
import json, os, subprocess, sys
name, out = sys.argv[1], sys.argv[2]
qtmesh = os.environ.get("Q", os.environ.get("QTMESH", "qtmesh"))
def bones(path):
    d = json.loads(subprocess.check_output([qtmesh, "info", path, "--json"], text=True))
    return set((d.get("skeleton") or {}).get("bones") or [])
old = bones(f"assets/rigged/{name}/{name}_rigged.glb")
new = bones(f"assets/regen/{name}/2_rig.glb")
alias = {"Chest": "Spine2"}  # Orc/Ogre short skeleton
pairs = []
used = set()
for s in sorted(old):
    if s.startswith("joint_") or s in (name,) or s.startswith("qtmesh_"):
        continue
    if s in new:
        pairs.append({"source": s, "target": s}); used.add(s)
for s, t in alias.items():
    if s in old and t in new and not any(p["source"] == s for p in pairs):
        pairs.append({"source": s, "target": t})
json.dump({"schema": "qtmesh-bonemap-v1", "name": f"{name}-body", "pairs": pairs},
          open(out, "w"), indent=2)
print(f"  bonemap {out} ({len(pairs)} pairs)")
PY
}

for name in "${NAMES[@]}"; do
  out="assets/regen/$name"
  old="assets/rigged/$name/${name}_rigged.glb"
  rig="$out/2_rig.glb"
  [[ -s "$old" ]] || { echo "SKIP $name (no old rigged)"; continue; }
  [[ -s "$rig" ]] || { echo "SKIP $name (no new 2_rig.glb)"; continue; }
  echo "== retarget old anims → new rig: $name"
  write_bonemap "$name"
  # Preserve any previous final
  [[ -s "$out/final.glb" ]] && cp "$out/final.glb" "$out/final_before_retarget.glb"
  "$Q" anim "$old" --retarget "$rig" --bonemap "$out/body.bonemap" --translation root \
    -o "$out/final.glb"
  "$Q" anim "$out/final.glb" --list
  mkdir -p "$out/previews"
  for clip in Idle Walk Attack; do
    "$Q" turntable "$out/final.glb" --animation "$clip" --frames 8 \
      -o "$out/previews/final_$clip.png" >/dev/null 2>&1 || true
  done
  echo "OK   $name → $out/final.glb"
done
