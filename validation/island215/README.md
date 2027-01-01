# Recovering a small shoulder beside a full wall

The [shoulder](../../examples/shoulder.obj) has a broad tower and a taper on one base. At the layer 20 cut, the taper is 0.400 × 0.625 mm. Studio 02.08.02.61 places a 0.378512 mm external wall on this island. A 0.42 mm inset would erase it. The tower still has walls, so the existing whole-layer fallback missed the island.

## Fast diagnosis

Run from the repository root after a release build. Use an editable single-part X1C project with one spool, a 0.4 mm nozzle, fixed heights and ordinary Classic walls. Supply up to 32 distinct, increasing physical layer numbers. Use the project's numbering even if the Studio file has extra support layers.

```sh
app="$PWD/build/engineering-slicer"
out=$(mktemp -d)
"$app" export examples/shoulder.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true -o "$out/ridge.3mf"
"$app" probe-walls "$out/ridge.3mf" --layers 19,20,21 > "$out/cuts.json"
jq '.layers[] | [.layer,.cut_z_mm,.nominal_mm.loops,.recovered_loops,.nominal_gap.short_mm,.gap.short_mm]' "$out/cuts.json"
```

Expect a recovery only at layer 20, cut at Z 3.9 mm, deposited at Z 4.0 mm. The outer bead falls short of the left edge by 18.200 mm before recovery and reaches it afterward within rounding. The probe measures centerlines and outer bead bounds on requested sections. It also reads their backing cuts. It skips base repair, whole-layer terminal handling, seams, fitting, infill, supports, motion and replay. A zero loop count means the bounds are unavailable. A zero span difference cannot prove equal interior geometry.

The separate-island recovery is limited to ordinary Classic layers above the bed up to 0.20 mm. It requires an independent positive contour, an empty standard inset, a convex smaller loop with edge clearance on both sections, a short path and a volume that fits the source section. Overlapping boxes, nested rings, excessive complexity and ambiguous cuts can leave a feature unfilled. Geometry below the path does not guarantee actual contact.

## Full check and independent reference

```sh
"$app" check-project "$out/ridge.3mf" --plate supertack > "$out/review.json"
hash=$(jq -er 'select(.passed and .checked_export_available) | .program_sha256' "$out/review.json")
"$app" package-checked "$out/ridge.3mf" --plate supertack --expect-sha256 "$hash" -o "$out/ridge.gcode.3mf"
studio=/Applications/BambuStudio.app/Contents
(cd validation/studio203 && blood build --release -o "$out/presets")
"$out/presets" "$studio/Resources/profiles/BBL" "$out"
for i in 1 2 3
do
  dir="$out/studio$i"
  mkdir "$dir"
  "$studio/MacOS/BambuStudio" --arrange 0 --orient 0 \
    --load-settings "$out/machine.json;$out/process.json" --load-filaments "$out/filament.json" \
    --slice 0 --export-settings "$dir/settings.json" --outputdir "$dir" "$out/ridge.3mf"
  "$app" verify "$out/ridge.gcode.3mf" --reference "$dir/plate_1.gcode" > "$dir/bytes.json" || test "$?" = 1
  "$app" compare-walls "$out/ridge.gcode.3mf" --reference "$dir/plate_1.gcode" > "$dir/walls.json"
done
```

All three Studio programs had identical bytes. The largest centerline span difference over 34 non-bed planes fell from 18.221 mm in Build 214 to zero within the scanner tolerance. The full programs still differ at byte 24 and on the first layer's extrusion. The new loop closes at 15 mm/s while Studio leaves a seam gap and uses 20 mm/s. Both Engineering Slicer builds report 1.997 mm of isolated wall on layer 7, absent in Studio. Review this separately. No hardware trial was performed.
