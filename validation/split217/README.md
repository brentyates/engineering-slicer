# Split a rail and inspect the bed faces

The [sample rail](../../examples/bolt-rail.obj) is 54 × 18 × 8 mm with three stepped holes. A plane 3.8 mm above the bed crosses the wider sections just below the shoulders. With the upper piece in its original orientation, the recesses narrow abruptly near the bed. Turn that piece over to build the wider openings last.

## Native experiment

Use the [Mac setup](../../START.md), the X1C 0.4 mm nozzle, Cool Plate SuperTack, Generic PLA and Standard 0.20 mm.

```sh
export BLOOD_THREADS=4
app="$PWD/build/engineering-slicer"
"$app" studio examples/bolt-rail.obj --orientation z --plate supertack --limit-flow true --limit-wipes true
```

1. In Prepare choose **Horizontal cut**, **Both**, Z **3.8** and **Compare flips**. Wait for four results. The original stays in the document.
2. Choose **As placed**, then **Preview placement**. Check for about 97.88 mm of isolated walls across the plate. Choose **Flip upper** while previewing. The blue upper part now rests on its original top. Expect 0 mm isolated walls on this example.
3. Check the centers at (128, 128) and (128, 108) mm and the 3.8 and 4.2 mm heights. **Show original** returns to the cut plane. **Keep original** discards the trial.
4. **Apply cut**, **Slice plate** and **Check project**. Check the two parts and all six openings. **Undo** once should restore the single uncut rail. The [live controls](../../LIVE.md) support the same sequence with revision checks.

## Repeat from the command line

```sh
out=$(mktemp -d)
rail() {
  "$app" "$1" examples/bolt-rail.obj --machine x1c --plate supertack --orientation z \
    --limit-flow true --limit-wipes true "${@:2}"
}
rail plan --compare-cuts both,3.8 --cut-object 1 > "$out/options.json"
jq '.elapsed_ms, (.cut_options[] | [.value,.available,.isolated_mm,.seconds])' "$out/options.json"

for name in both both-upper upper upper-flip
do
  edits=$(jq -cn --arg side "$name,3.8" '[{action:"cut-part",value:$side}]')
  rail export --plate-actions "$edits" -o "$out/$name.3mf"
  "$app" check-project "$out/$name.3mf" --plate supertack > "$out/$name.json"
  hash=$(jq -er 'select(.passed and .exact and .replay_checked and .checked_export_available) | .program_sha256' "$out/$name.json") || exit 1
  "$app" package-checked "$out/$name.3mf" --plate supertack --expect-sha256 "$hash" -o "$out/$name.gcode.3mf"
done
```

For independent comparisons follow the [Studio commands](../cut216/README.md#reproduce-from-the-cli) starting at the preset resolver. Replace the loop list `wedge rail` with `both both-upper upper upper-flip`. Use `verify` for byte identity and `compare-walls` for contact and extents. Keep the three reference exports for each arrangement separate. Never pass a wall comparison off as a byte match.

## Clearance and bridge regressions

Repeat the split with two neighbors. Compare `.plan.parts` with the matching uncut plan. Check centers and orientation again after reopening.

```sh
rail export --add examples/Post.obj --add examples/coupon.stl \
  --brim-type outer_only --brim-width 8 --skirts 2 --skirt-distance 6 \
  --plate-actions '[{"action":"cut-part","value":"both-upper,3.8"}]' -o "$out/group.3mf"
"$app" check-project "$out/group.3mf" --plate supertack
"$app" export examples/ledge.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --plate-actions '[{"action":"cut-part","value":"both-upper,32"}]' -o "$out/ledge.3mf"
"$app" check-project "$out/ledge.3mf" --plate supertack
```

The ledge includes an existing horizontal shelf. The two-piece project should replay all 160 layers. The 0.4 mm thickness annotation for a bridge must return to 0.2 mm for ordinary walls on the next object, even on the same layer.

## Limits

Cuts require a closed mesh and room on the current plate. Both retained pieces must reach the first layer height. XY placement uses rectangular bounds, with fixed brim and skirt allowances. Recheck actual paths after slicing, particularly with automatic brims. The placement search does not move neighbors to create room. A flip is a half turn around plate X. Both pieces become separate meshes. There is no kerf, mating clearance or joinery. A point contact, an unresolvable cap or a failed replay can hold a trial. No physical fit, adhesion or strength has been measured.
