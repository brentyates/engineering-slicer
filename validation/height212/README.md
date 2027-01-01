# Fixed layer heights on the X1 Carbon

The 8 mm rail has a useful boundary case. With a 0.20 mm first layer and 0.24 mm steps, the next cut after layer 33 samples the top face exactly. The first implementation rounded up to layer 34 at 8.12 mm. All three independent Draft captures stopped at layer 33 at 7.88 mm. The new grids count a section only below the upper face. The same rule applies per part on mixed plates. The 0.20 mm path is unchanged.

| Studio preset | Top / bottom layers | Inner wall mm/s | Studio layers / Z mm | Initial layers / Z mm | Corrected layers / Z mm | Exact programs out of 3 |
|---|---|---:|---|---|---|---:|
| 0.16 mm Optimal | 6 / 4 | 300 | 50 / 8.04 | 50 / 8.04 | 50 / 8.04 | 0 |
| 0.24 mm Draft | 4 / 3 | 230 | 33 / 7.88 | 34 / 8.12 | 33 / 7.88 | 0 |

[Capture metrics](results.json) retain both candidates and each Studio run. The editable inputs were byte-identical before and after the correction. Both corrected programs passed local replay and package checks. All six comparisons still differ at the first extrusion on layer 1. Wall extents align but wall lengths differ, and both engines report paths classified as isolated by our analysis. Inspect those paths. Of the two Studio reruns per preset, zero Optimal and one Draft matched their first capture exactly. No bytes were normalized. No printer was used.

## Repeat the corrected comparison

Use Bambu Studio 02.08.02.61 on macOS and the [local preset resolver](../studio203/README.md). From the repository root, build the main executable and run the following for Optimal. For Draft use a fresh directory, change `--optimal` to `--draft` and use `--layer 0.24 --top 4 --bottom 3 --inner-speed 230`. The independent profile run varies shell counts and inner speed. The native height-only comparison holds them fixed. Engineering Slicer uses its own planner and motion limits.

```sh
app="$PWD/build/engineering-slicer"
studio=/Applications/BambuStudio.app/Contents
out=$(mktemp -d)
(cd validation/studio203 && blood build --release -o "$out/presets")
"$out/presets" "$studio/Resources/profiles/BBL" "$out" --optimal
"$app" export examples/bolt-rail.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --layer 0.16 --top 6 --bottom 4 --inner-speed 300 -o "$out/rail.3mf"
"$app" check-project "$out/rail.3mf" --plate supertack > "$out/check.json"
hash=$(jq -er 'select(.passed and .checked_export_available) | .program_sha256' "$out/check.json")
"$app" package-checked "$out/rail.3mf" --plate supertack --expect-sha256 "$hash" -o "$out/rail.gcode.3mf"
for i in 1 2 3
do
  dir="$out/studio$i"
  mkdir "$dir"
  "$studio/MacOS/BambuStudio" --arrange 0 --orient 0 \
    --load-settings "$out/machine.json;$out/process.json" --load-filaments "$out/filament.json" \
    --slice 0 --export-settings "$dir/settings.json" --outputdir "$dir" "$out/rail.3mf"
  "$app" verify "$out/rail.gcode.3mf" --reference "$dir/plate_1.gcode" > "$dir/bytes.json"
  "$app" compare-walls "$out/rail.gcode.3mf" --reference "$dir/plate_1.gcode" > "$dir/walls.json"
done
"$app" repeatability "$out/studio1/plate_1.gcode" --add "$out/studio2/plate_1.gcode" --add "$out/studio3/plate_1.gcode"
```

Expect nonzero comparison results for differing programs. Inspect the JSON reports. Keep installed profile data, editable projects and printer programs local.
