# Native placement and two-rail replay

Build 206 on Apple Silicon with Bambu Studio 02.08.02.61. X1 Carbon, 0.4 mm nozzle, Cool Plate SuperTack, Generic PLA, 0.20 mm layers, supports off. The two copies of [bolt-rail.obj](../../examples/bolt-rail.obj) have three recessed passages each. The parts use the original Z axis up. Flow and wipe limits are enabled in Engineering Slicer. Studio uses its installed Standard preset. [Measured results](results.json) include all three independent Studio captures.

| Part | Automatic center in mm | Requested center in mm | Headless offset in mm |
|---|---|---|---|
| 1 | 128, 115 | 86.25, 92.75 | −41.75, −22.25 |
| 2 | 128, 141 | 158.25, 146.75 | +30.25, +5.75 |

## Native test

Use an empty session. Launch from the checkout with `build/engineering-slicer studio examples/bolt-rail.obj --orientation z --plate supertack --limit-flow true --limit-wipes true`. Duplicate the rail in Objects. Choose **Move XY**. Drag the lower rail away from the other. Dropping it on the other rail should keep the last position. Set both center fields on the right and choose **Apply** once for each row. Undo and redo should restore each coordinate pair together.

The staged app moved rail 1 to 76, 72 by mouse. An overlapping drop kept that position. Typing 86.25 and 92.75 changed both coordinates in one undo step. The live agent placed rail 2 and sliced the same document. The signed build repeated both placements with an eight-step `slicer_batch` after duplication. The steps were select 1, place 86.25,92.75, select 2, place 158.25,146.75, undo, redo, slice and check-project. Use [live control](../../LIVE.md) with the current revision. Invalid clearance, out-of-bounds placement and missing or stale revisions were refused without intervening edits.

The [native tests](../../plate_move_checks.blood) also cover picking through a bore, depth ordering, rotated and zoomed cameras, canceling a drag and excluding agent edits during a pending move. The X1C test saves the editable 3MF, reopens, slices, checks the digest and verifies the saved printer archive. Set `ENGINEERING_SLICER_X1C_PROFILES` to the Studio BBL machine directory before running it. Otherwise this test returns early.

## Headless reproduction

Run in the checkout with the pinned compiler on PATH. Keep the generated files local. Repeat the package command with fresh output names to measure elapsed time. Compare saved archives with `cmp`.

```sh
export BLOOD_THREADS=4
app="$PWD/build/Engineering Slicer.app/Contents/MacOS/engineering-slicer"
trial="$(mktemp -d)"
"$app" export examples/bolt-rail.obj --orientation z --plate supertack --limit-flow true --limit-wipes true --copies 2 \
  --edits '[{"part":1,"rotate":0,"scale":1,"x":-41.75,"y":-22.25},{"part":2,"rotate":0,"scale":1,"x":30.25,"y":5.75}]' -o "$trial/rails.3mf"
(cd validation/studio203 && blood build --release -o "$trial/presets")
cd "$trial"
"$app" package-checked rails.3mf --plate supertack --expect-sha256 A0DFAFB881D70DF300620EEBEC3B0A8DF12EFDA1B4DECFFDD0CA7B6766B1CF9C -o rails.gcode.3mf
root=/Applications/BambuStudio.app/Contents
mkdir config
./presets "$root/Resources/profiles/BBL" config
for n in 1 2 3
do
  mkdir "studio$n"
  "$root/MacOS/BambuStudio" --arrange 0 --orient 0 --load-settings "config/machine.json;config/process.json" \
    --load-filaments config/filament.json --slice 0 --export-settings "studio$n/settings.json" --outputdir "studio$n" rails.3mf
  "$app" verify rails.gcode.3mf --reference "studio$n/plate_1.gcode" > "studio$n/bytes.json"
  "$app" compare-walls rails.gcode.3mf --reference "studio$n/plate_1.gcode" > "studio$n/walls.json"
done
"$app" repeatability studio1/plate_1.gcode --add studio2/plate_1.gcode --add studio3/plate_1.gcode
```

Run with shell exit-on-error disabled to retain every report on a strict mismatch. Check the status and JSON for each run. The [Blood preset resolver](../studio203/README.md) omits M1006 lines before slicing. No output normalization was used.

## Findings

* All five candidate archives were byte-identical. The program digest matched the results from the mouse and live agent workflow and the signed MCP replay. Both parts have 40 layers. The candidate has a wall contact warning on layer 21. Reopening verifies data consistency. The rails remain unqualified for printing.
* Strict verification failed against **every** Studio run. The first deposit on layer 1 was on different rails. All 39 wall planes above the bed paired with zero flagged center offsets and zero change in the overall wall spans. Isolated wall length was 195.755 mm here and 195.632 mm in Studio. Matching envelopes alone cannot establish equivalent paths.
* The three Studio settings files matched byte for byte. Studio runs 1 and 2 were identical. Run 3 had a different time estimate, progress commands and deposited path sequence starting at deposit 9 on layer 1. This sample provides no evidence for why the order changed. Keep both reference hashes and continue reporting strict failures.
