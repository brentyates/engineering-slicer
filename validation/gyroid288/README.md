# Gyroid on two X1C plates

This exercise uses Blood 0.0.28, four workers, a [release build](../../README.md#start-on-apple-silicon), local Studio resources, a 0.4 mm nozzle, SuperTack and Generic PLA. Keep the output directory separate from the source tree.

## Reproduce one plate

```sh
set -e
app="$PWD/build/engineering-slicer"
dir="$(mktemp -d)"
export BLOOD_THREADS=4
for pattern in grid gyroid
do
  "$app" benchmark examples/bolt-rail.obj --machine x1c --orientation z \
    --plate supertack --pattern "$pattern" --density 0.15 \
    --limit-flow true --limit-wipes true --runs 7 > "$dir/$pattern.json"
  jq '[.median_ms,.p95_ms,.gcode_bytes,.matched,.archive_matches,.gcode_sha256]' "$dir/$pattern.json"
done
"$app" export examples/bolt-rail.obj --machine x1c --orientation z \
  --plate supertack --pattern gyroid --density 0.15 \
  --limit-flow true --limit-wipes true -o "$dir/rail.3mf"
"$app" check-project "$dir/rail.3mf" --plate supertack > "$dir/check.json"
jq '[.review,.program_sha256,.checked_export_available]' "$dir/check.json"
```

Use Post.obj and orientation y for the rectangular control. The expected 15% rail Gyroid program is `8C4F1B6F616C2DC0621F238884B442630F24F2073B213536F3BAB12408A4845B`. The Post is `E50B24BFCF69B8F46BCBC7A8D648E4BA62AA92BE875BCE1AC89273F777F823FF`. Inspect the rail warning at **layer 21, deposit 5**. The isolated inner wall spans 17.548 mm. The archive verdict covers offline checks only.

The [emitted motion test](../../gyroid_workflow_checks.blood) checks swept sparse segments against all three 8.4 mm recesses and 4.4 mm shafts. The [native test](../../gyroid_preview_checks.blood) goes from Grid to Gyroid to Undo. Set `ENGINEERING_SLICER_PATTERN_VIEWS` to an existing empty temporary directory when running `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'gyroid preview'` with the local profile path configured. It writes the corresponding native renderings. The Grid frames before and after match byte for byte.

## Geometry and limits

The [generator](../../gyroid.blood) samples the two roots of `sin x cos y + sin y cos z + sin z cos x = 0` at the center height of each layer. It rotates the XY frame by the selected infill direction. It chooses the dependent coordinate according to the larger of the sine and cosine magnitudes in Z. This avoids missing branches near vertical portions of the curve. Both branches share the same spatial phase. The initial samples include sixteenths of a period and the sampler refines chords where the midpoint deviates by over 0.012 mm, subject to minimum spacing and a depth limit.

For unit cell width, the two branches together average about 2.45878 units of length per unit area across Z. The period scales this value by the requested pitch after bead cross-section correction. The [numerical test](../../gyroid_checks.blood) measures total clipped length over 64 planes through 100 cells within 1% of the target. Actual parts can deviate because of walls, holes, shallow regions and rounding. [Clipping](../../gyroid_clip.blood) uses micron coordinates and the same indexed edge crossings as the polygon engine. It rejects complete runs under 0.15 mm. No extrusion connects disconnected runs. Short linear moves still dominate at high densities. Characterize overlap and print dynamics before using this as a structural setting.

## Independent Bambu Studio controls

Use [the profile resolver](../handoff286/README.md#independent-studio-captures) and Studio 02.08.02.61. Set only `sparse_infill_pattern` to `gyroid` in the resolved process JSON. Verify density 15%, direction 45° and height 0.20 mm in each exported settings file. Use the exported editable plate above as input. Run three independent Studio slices per plate with automatic arrangement and orientation disabled. Use a fresh output directory each time and a relative name for `--export-3mf`. Check the G-code inside each archive against the separate program. Compare the first program with the next two using `repeatability`, then use `verify` against each file independently.

All six exported settings files hashed to `A122BA63BD4EDACF67DC01E682E3EE6027940EB0BF3C046128D5AF6B6486AD7F`. The three Studio Post programs matched each other. All three rail programs differed. For both later rail runs the first extrusion difference against the first run was the ninth deposit of layer 1, an inner wall. The third run also differed in time estimates. The first attempt to use an absolute archive filename failed in Studio. It is excluded from the completed capture set.

**Engineering Slicer matched 0 of 6 Studio programs byte for byte.** Each diverged at byte 24 on line 2. The first differing extrusion was on layer 1, deposit 9 for the Post and deposit 1 for the rail. These differences precede sparse infill. No normalization, special casing or reference replacement is used.
