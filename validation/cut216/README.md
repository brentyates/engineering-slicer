# A tapered tip and a three-hole cut

Use the [wedge](../../examples/tapered-tip.obj) and [bolt rail](../../examples/bolt-rail.obj) with a SuperTack plate, Generic PLA, the X1C 0.4 mm nozzle, Standard 0.20 mm and the flow and wipe limits. Set up the pinned toolchain and local machine templates as described in the [Mac guide](../../START.md).

## Native trial and Undo

```sh
build/engineering-slicer studio examples/tapered-tip.obj --orientation z --plate supertack --limit-flow true --limit-wipes true
```

Slice and check. Expect 39 of 40 layers and a hold for the last section. Choose **Inspect tip**, then **Check cut at 7.8 mm**. The original tip stays visible. Review the 0.2 mm height loss. **Keep original** cancels. **Apply cut** shortens the model, clears the original slice and creates one undo step. Slice and check again. The new plate should deposit 39 of 39 layers. Undo returns the 8 mm model. Check again to reproduce the hold.

Open the rail upright with the same options. In Prepare, use **Horizontal cut** at 3.8 mm and select **Upper end**. The lower 3.8 mm turns red. Check and apply. The remaining 54 × 18 × 4.2 mm piece sits on the plate. On the test build, all three openings measured 4.393 mm in the simulated paths. The plate had 97.877 mm of isolated wall on layer 2, where the recesses narrow. Inspect the paths before considering any export.

## Reproduce from the CLI

```sh
app="$PWD/build/engineering-slicer"
out=$(mktemp -d)
"$app" export examples/tapered-tip.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --plate-actions '[{"action":"cut-part","value":"lower,7.8"}]' -o "$out/wedge.3mf"
"$app" export examples/bolt-rail.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --plate-actions '[{"action":"cut-part","value":"upper,3.8"}]' -o "$out/rail.3mf"
for name in wedge rail
do
  "$app" check-project "$out/$name.3mf" --plate supertack > "$out/$name.json"
  hash=$(jq -er 'select(.passed and .exact and .replay_checked and .checked_export_available) | .program_sha256' "$out/$name.json")
  "$app" package-checked "$out/$name.3mf" --plate supertack --expect-sha256 "$hash" -o "$out/$name.gcode.3mf"
done
```

For an independent Studio comparison use the [preset resolver](../studio203/README.md) with the default process. Keep the same output directory.

```sh
studio=/Applications/BambuStudio.app/Contents
(cd validation/studio203 && blood build --release -o "$out/presets")
"$out/presets" "$studio/Resources/profiles/BBL" "$out"
for name in wedge rail
do
  for i in 1 2 3
  do
    dir="$out/$name-$i"
    mkdir "$dir"
    "$studio/MacOS/BambuStudio" --arrange 0 --orient 0 \
      --load-settings "$out/machine.json;$out/process.json" --load-filaments "$out/filament.json" \
      --slice 0 --export-settings "$dir/settings.json" --outputdir "$dir" "$out/$name.3mf"
    "$app" verify "$out/$name.gcode.3mf" --reference "$dir/plate_1.gcode" > "$dir/bytes.json" || test "$?" = 1
    "$app" compare-walls "$out/$name.gcode.3mf" --reference "$dir/plate_1.gcode" > "$dir/walls.json"
  done
done
```

The wedge and rail had 39 and 21 layers respectively in both slicers. Each set of three Studio programs was byte-identical within the set. All six differed from Engineering Slicer. The measured spans agreed, but the rail had 97.813 mm of isolated wall in Studio. See the [Blood evaluation](../../BLOOD.md) for full replay results.

## Limits

Build 216 kept one side per operation. [Build 217](../split217/README.md) adds both pieces on one plate. The cutter requires a closed mesh and an interior horizontal plane. A plane touching a vertex can fail. Shift the plane only if the changed dimension is acceptable. The cutter rejects open boundaries, intersecting or multiply nested contours, grouped solid inputs and sections with over 4,096 cut edges. A cap can preserve a hole without making the resulting overhang printable. The checks are offline.
