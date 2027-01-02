# Everyday X1C acceptance

Run from the source root with Blood 0.0.28, a compiled Engineering Slicer from Build 389 or later and the matching local Studio profiles described in the [Mac setup](../../START.md).

```sh
mkdir -p build
(cd validation/everyday218 && blood build --release --frozen -o ../../build/everyday-acceptance)
BLOOD_THREADS=4 build/everyday-acceptance "$PWD/build/engineering-slicer"
```

For Build 294 onward, isolated native cases that open a generated editable file also check its entry in the temporary home’s Open Recent list. They verify the picker is closed before the first live edit. The native test suite exercises the picker itself with a memory clipboard.

The runner reports one JSON record with corpus version `everyday218/v137`. Per-case elapsed time includes launching the slicer commands, transient file I/O and checking the results. The run includes the explicit support-matrix row in the report, plus seventy-two fixture cases. With `--headless`, thirty-seven additional cases run for a total of 110.

| Case | Pass condition |
|---|---|
| [Studio object speeds](studio_speeds.blood) | Case 110 checks linked instances on two plates, volume conflicts, CLI and MCP agreement, feed commands and seven Preview selections. |
| [Part and range speeds](object_speeds.blood) | Case 109 compares three 400-layer programs, checks per-feature ownership in Preview and recovers both prior programs with undo. |
| [Height range speeds](range_speeds.blood) | Case 108 checks both posts under two cooling settings and follows three speed overrides into Preview. |
| [Support above a shelf](bottom_support.blood) | Case 107 reads both interface stacks and checks the bottom gap, live navigation and three undos. |
| [Outer brims with support](brim_support.blood) | Case 106 checks three mixed plate archives, computes support clearance from deposited segments, and rechecks after a live edit and Undo. |
| [First-layer footprint changes](trial_bed.blood) | Case 105 checks the ledge in both directions, counts first-layer support deposits in each archive, and switches between overlays with `--headless`. |
| [First changed path](process_path.blood) | Case 104 checks the first changed deposit against two archives and tests the live overlay, apply and undo with `--headless`. |
| [Nested skirt and outer brim](nested_adhesion.blood) | Case 103 checks an 11.4 mm model gap, identical CLI and MCP projects, checked export and first-layer extrusions on both elbows. |
| [Infill/Wall overlap](overlap.blood) | Case 102 checks default and explicit 15% project identity, 22.5% in CLI and MCP, measured spans on layers 1, 20 and 80, and the original checked program after native Undo. |
| [Rotated panels](fit_copies.blood) | Case 101 locks a [panel](../../examples/PanelStrip.obj) at X 90, Y 128 mm. Both CLI and MCP must reject three fixed additions and five with rotation without writing a file. With `3:1:rotate` they must produce identical projects with only the last copy turned. Reopen all four positions, check the project and independently verify the archive. |
| [Multiply on this plate](fit_copies.blood) | Case 100 locks two Z-up posts, rejects 63 additions without a file and adds six. Compare CLI and MCP project bytes. Reopen all eight placements and verify locks, source links and checked output. |
| [Keep layout](obj_layout.blood) | Case 99 preserves the three centers and the common translation on import and reopen. Reject mismatched base Z, inadequate spacing and an oversized assembly via MCP without creating a file. CLI and MCP editable exports must match. The packaged program must match a separate explicit-offset control. |
| [Clamp assembly](obj_sections.blood) | Case 98 separates [three groups](../../examples/ClampPair.obj) in first-face order, rejects overlapping membership, changes walls on only the right foot and checks the dimensions and object names after reopening. CLI and MCP must save identical editable bytes. Verify the checked program and archive readback. |
| [Mixed units](units.blood) | Case 97 compares two OBJ inputs in centimeters and millimeters with an all-millimeter export. The CLI and offline MCP must write identical editable 3MF bytes. Four malformed unit arrays must produce errors without files. Reopen the saved project, check the program, package and independently verify the archive. |
| [Import review](import_units.blood) | Case 96 makes a live edit on two rails, submits a small OBJ with two groups and a material selection, and expects a review on the same target. Seven attempts to answer remotely must leave the job, edit, revision and Undo intact. [Local checks](../../import_units_checks.blood) exercise the actual decisions. |
| [Save permissions](save_permissions.blood) | Case 95 opens two rails, makes a live edit and tries ten local actions, including saving or discarding changes before a switch. Each refused request must leave the file, target, revision and edited input intact. Undo must recover the original input. [Separate local tests](../../save_document_checks.blood) and [switch tests](../../document_switch_checks.blood) drive native controls with an in-memory file dialog. |
| [History after changing the list](history_rows.blood) | Case 94 removes one of two linked rails, renames the survivor, changes its walls, duplicates it and renames the new copy. Verify the old second row became #1, only it receives the wall comparison, and #2 is new. Compare the live and MCP responses. Undo restores the original input, reading the redo step preserves direction and Redo restores the edited input. Requires a headless or native session. |
| [Enforce at defaults](default_limits.blood) | Case 93 checks stock wedge bytes, identical CLI and MCP projects with enforcement enabled, matching feed rates and a 5,000 mm/s² outer-wall peak. Headless mode follows the stock warning to the 10,000 mm/s² move on layer 40, reveals Speed, enables the switch and rechecks. Only the outer-wall acceleration warning should disappear. Undo and a fresh check must recover the warning and original program. |
| [Studio acceleration](studio_limits.blood) | Case 92 lists seven fields, skips four ambiguous or invalid values, rejects an invalid combination atomically and selects two of three valid changes. CLI and MCP must produce the same linked plate. Verify Normal at 3,000, Outer at 1,300 and unchanged first layer and travel in the checked program. |
| [Acceleration limits](acceleration.blood) | Case 91 repeats the [rail example](../../README.md#set-acceleration-limits) via CLI and MCP. Compare manual settings with [the file](../../examples/Rail-acceleration.esprocess) and inline preset, refuse conflicting overrides, check both archive digests, inspect the model and verify peaks for nine settings across 4,364 deposits and 4,277 travel moves. Headless mode also applies all nine limits in a single live batch, selects each of the nine peaks and restores the stock program with one undo. |
| [Tower clearance](tower_clearance.blood) | Case 90 moves a narrow post after placing a tower. Check 20 brim loops, 141 envelope hits, 120 same-layer contacts and a live MCP jump to deposit 329. Reject an occupied position. Reposition and reslice through live and offline control with no remaining overlap or deposit schedule change. |
| [Prime tower placement](tower_position.blood) | Case 89 reopens a CLI placement, compares all return paths with offline MCP and checks live MCP placement, refusal and undo. The 41 changes, object placements and deposit review must survive. Return travel on the sample plate falls from about 6,466 to 1,938 mm. |
| [Two-slot schedules](slot_order.blood) | Case 88 pairs a short rail with a 400-layer post. Verify 41 Studio and 40 Auto changes on CLI and offline MCP. Compare all incoming directions, tower volumes and 13,410 part moves. In the isolated app edit order, undo, redo, slice and use live MCP to select change 1. Verify deposit 90, then change 40 at deposit 313 on layer 40. Reject change 41 and machine-event inspection. |
| [Project filaments](filaments.blood) | Case 87 reopens the [two-rail CLI example](../../README.md#preview-two-pla-colors) and compares all 40 planned changes to offline MCP. In the isolated app use live MCP for the volume pair, reject a stale request, swap slots, undo, redo and inspect layer 13. Require a preview with no checked printer output. |
| [Retriangulated painted underside](paint_transfer.blood) | Case 86 inserts a center vertex into the underside of both linked ledges. Verify four support marks become eight across the two copies. Two seam marks survive, two on the displaced wall require review and neither removal nor Apply is available to the live caller. |
| [Painted CAD reload](paint_transfer.blood) | Case 85 marks two linked ledges, reorders the underside triangles and raises the top. Verify four renumbered support assignments, two surviving seam assignments and two unmatched seam assignments. The isolated live caller must be unable to remove marks or apply the edit. |
| [Recovered printed plate](recovered_plate.blood) | Case 84 isolates the sliced coupon under the MCP root. Compare CLI review and MCP recovery, verify byte identity with the original editable file outside the root and replay against the archived program. Reject stale archive digests, existing output names and a change from two to three walls with unchanged G-code. |
| [Saved toolpaths](saved_paths.blood) | Case 83 reopens a checked coupon and compares layer two with the event audit. CLI and MCP must agree on move 11, the first deposit after ten other motions. Reject move 597 in a 596-move layer. |
| [Winding correction and live undo](winding.blood) | Case 81 reverses a single rail triangle. Require matching new STL copies from CLI and MCP, an unchanged source and checked archive replay. Case 82 reverses all 2,176 triangles in a fresh session. Apply through live MCP, reject a stale retry, undo, redo and recheck. Both jobs must preserve all three through holes and produce the intact control's 4,364 moves and program digest. |
| [Surface checks](surfaces.blood) | The same two closed surfaces yield three crossing pairs, one correctly oriented cavity or one reversed inner surface depending on position and winding. Check CLI against MCP. The [live MCP test](imports.blood) also checks the coupon against the file while preserving layer 10, deposit 2 and checked output. |
| [Mesh diagnosis](diagnose.blood) | CLI and MCP agree on the [open pyramid](open-pyramid.obj) and closed Step. Preserve source bytes and identify the first open edge. The [live import case](imports.blood) also checks the failed report against a checked coupon. |
| [Eight linked rails](path_contact.blood) | Preserve the wall warning, witness location and lengths across the CLI, MCP and archive checks. |
| [Resize linked posts independently](group_dimensions.blood) | Change width and height while preserving depth, links, overrides and bridge. Check the 60 differing object labels against the independent control. |
| [Select a reference plate](reference_plates.blood) | Compare two different programs, match the selected program and wall planes, and preserve a whole-archive mismatch. |
| [Compare a flipped Step](flip.blood) | Keep two exact programs and both warnings, verify the estimated differences through CLI and MCP and undo the trial at the original deposit. |
| [Assemble three tabs](assemble.blood) | Verify independent inputs and programs, byte-identical CLI and MCP saves, refusal of partial loads, marked plates and one list undo. |
| [Three fixed infill patterns](lattice.blood) | Verify angles and crossings on the recessed rail, compare MCP and CLI projects, repeat the edits in a private scene and undo to Grid. |
| [Five-slope ramp](overhang_ramp.blood) | Compare a portable preset to direct and inline MCP exports. Locate the archived low and peak feeds in Preview and undo all five changes. |
| [Scale linked posts](scale_selection.blood) | Compare the editable bytes from a CLI target width and MCP percentage. Match the checked program against individual transforms. Check live Undo and Redo with `--headless`. |
| [Ledge and rib speeds](command_speeds.blood) | Check editable CLI and MCP bytes, read five commanded peaks from the saved program, select each in a native window and undo back to the original program. |
| X1C preflight | The fixed coupon passes, all four required template fields have matching SHA-256 values, and the optional AMS change row agrees with its separate status. |
| Rail | Compare four cut poses, check the 3.8 mm and 4.2 mm split and isolated-wall improvement, then save and independently read back the selected program. |
| [Tapered wedge](thin_tips.blood) | The unmodified wedge stays held at 39 layers. The opt-in version must reach layer 40 with one verified line, match the MCP project and pass archive readback. Native Undo restores the hold. |
| [Mixed plate](usage.blood) | Fixed brim and skirts clear the X1C boundaries for the rail, post and coupon. Replay and read back the checked archive. Compare per-object time and material between CLI and MCP. |
| Curved housing | Reopen the 3,584-triangle housing. Check 320 layers, fitted arcs within 0.012 mm, wall seams and absence of support. Match the estimated arc count to the checked program and archive. |
| Supported ledge | Reopen the 36 × 24 mm overhang with support enabled. Check bridge paths and 159 support layers below the 32 mm underside. At Z 31.8 mm the support must lie within 0.20 mm of the prior support centerlines to within 0.01 mm of sampled length. |
| Studio linked plate | Extract three instances from plate 2. Check two linked posts and a separate bridge, CLI and MCP project byte equality, original spacing, converted dimensions, exact replay and a second archive readback. |
| [Nested clone](nested_clone.blood) | Keep the original centered, add a linked elbow without rotating and compare the two clone commands and MCP. [Nest two named mounts](#nest-two-named-mounts), verify the 4 mm gap and reject a 63 mm gap. |
| Nested elbows | Copy a 160 mm elbow, turn the second 180° and keep 4 mm between the arms. Compare CLI and MCP editable bytes. Reject an impossible 210 mm gap without writing output. Reopen, slice and verify the checked archive. |
| Studio explicit refit | Reject overlapping posts with the default settings. With refitting requested, verify the original centers, moved and turned counts, linked sources, spacing, matching CLI and MCP bytes, exact replay and archive readback. |
| Linked Studio group turn | Turn the two linked posts around their shared center, preserve the bridge and second-post overrides, and reject a collision at the bed pivot. Match the CLI and MCP projects byte for byte. Match the checked program against two independent transforms and read back the archive. Locate one contact patch in each transformed footprint. |
| Tapered feet | Locate both missing first-layer contacts between two broad piers. Match their coordinates, vertex, width and area. Check two outer wall loops at layer 1 and four at layer 2. Verify 99.20 mm² of source area and two separate planned contact patches. |
| Studio workspace | Import source plates 2 and 5 together and check both against separately saved 3MFs. Require CLI and MCP agreement, reject a stale input and verify that refitting overlapping posts leaves plate 5 unchanged. |
| Angled relief | Preserve the ordinary first layer, recover one full-width outer loop on layers 2–10 and show a layer 2 warning. Require matching CLI and MCP projects, wall probes, review and exact replay. |
| Mirrored elbows | Mirror just the second elbow on X. Preserve the centers, detach the copy and locate the long arms on opposite sides in the checked archive. Require identical CLI and MCP projects and matching replay. In the native window, preview a group reflection and reject edits until the user decides. |
| Independent elbow dimensions | Narrow the second elbow to 50 mm and double its height. Check both outer wall spans and heights in the saved archive. Reopen and require the same reviewed program via CLI and MCP. |
| Placed post measurements | Read a side, a 90° angle, the horizontal gap and the diagonal between two linked posts. Match CLI and MCP results. In the native window, verify the plane gap, camera behavior and unchanged edit history. |
| Studio conversion diagnostics | List global changes and unsupported source features. Refuse the blocked archive. Check geometry-only import against the unmodified plate and compare a selective import with a manual wall edit. |
| Second wall on a tapered spur | Distinguish five covered inner-wall markers from six gaps on the narrower control. Preserve both Build 262 program digests through the CLI and MCP. |
| Pinned post | Keep one linked post in place while arranging the other two parts. Reject an impossible gap, allow explicit movement and reproduce the checked layout after reopening. |
| Align and space | Align two free parts against a pinned post, then space the assembly. Match independent absolute placement, clearance, program, archive replay and MCP bytes. |
| Hide objects and copy a selection | Remove the bridge from the three-part control, preserve the linked posts and overrides, then compare the two programs against the native views and plates. |
| Recall a named selection | Group one linked post with the bridge. Save, rename, reopen and dissolve the group. Preserve overrides and the original program. Reject a partial rename without leaving an output file. |
| Exclude a linked post | Keep all three editable objects, turn off printing for the second linked post, compare the printer archive to explicit removal and restore the full program. |
| Lock a linked post | Lock the first post, reject changes to it and align the other two parts against it. Match manual placement and restore both neighbors in one Undo. |
| Sloped shelf | Repair the two lost solid fill regions, preserve a 3.994 mm opening on five layers and inspect the largest area correction. |
| Bevel plate | Recover the second wall at layer 2. Match the quick probe to full replay and inspect the warning without losing the check. |
| Tangent bracket | Keep both sides of layer 13, check the two adjacent cuts and inspect the recovered section in Preview. |
| Faceted rails | Recover the left rail at layer 2, verify inner and outer walls on both rails in the checked archive and locate the warning in Preview. |
| Normal support settings | Measure the ledge’s support clearance, spacing and top layer from checked archives. Edit four fields together and restore the original program in one Undo. |
| Support start | Locate the first exposed support move above a short floor. Verify the 18 support pairs separately and preserve the Build 275 program. |
| On build plate only | Remove all 19 elevated support planes on the short floor, keep bed support on the ledge and undo the native edit. |
| Top support interface | Check the ledge’s last two support layers at 0.20 mm and zero spacing, select the first interface move in Preview and undo the change. |
| [Minimum shell thickness](shell_thickness.blood) | Compare the requested millimeters, effective counts, saved programs and sparse infill bounds on the Post. |
| Support painting | Keep the bore clear by blocking its ceiling or enforcing only the ledge. Verify identical checked programs, native Undo and offline MCP. |

The runner writes editable projects and checked archives only in a private temporary directory and removes them after the run. It records program and archive digests where available. A held program digest identifies the rejected candidate. The default run uses the offline CLI and a local MCP subprocess for the Studio imports, linked group turn, tapered feet, nested elbow, angled relief, mirrored elbow, independent dimensions, placed posts, tapered spurs, pinned posts, alignment, the two-post selection, named groups, print exclusions, edit locks, the sloped shelf, the bevel plate, the tangent bracket, the faceted rails, normal support settings, the support step, support placement and top support interfaces.

Exit 0 indicates every executed check passed and required prerequisites were available. Exit 1 indicates a failed check. Exit 2 indicates setup or required templates are unavailable, or the invocation is invalid. The JSON counts executed cases as passed plus failed. Missing templates leave the dependent cases unavailable. This run covers one support-matrix row and does not qualify hardware.

The housing and ledge also undergo independent X1C archive inspection. For the ledge, a second inspection with zero contact gap locates the longest isolated wall span. The inspected program digest, layer and move counts, height and motion must match the checked project. Read `replay` for isolated walls and `audit.support_miss_mm` for the sampled support length more than 0.40 mm from prior support paths across all paired layers. A passing ledge case can still have a wall warning at layer 161 or support gaps nearer the bed. These checks leave physical backing, adhesion and support removal unverified.

## Compare shell thickness

[Case 60](shell_thickness.blood) reports `cases[59].shell_thickness`. In a fresh directory, use the source checkout and installed profiles to make an editable test file.

```sh
build/engineering-slicer export examples/Post.obj --machine x1c --plate supertack --orientation y \
  --limit-flow true --limit-wipes true --top-thickness 1.21 --bottom-thickness 0.81 -o thick.3mf
build/engineering-slicer check-project thick.3mf --plate supertack
```

Compare with the same export without the thickness arguments. At 0.20 mm the sparse interval changes from layers 4–75 to 6–73. In Preview, layer 74 changes from grid to bridge. At 0.16 mm the 0.20 mm initial layer and four regular layers reach 0.84 mm. A raised floor needs six regular layers. At 0.24 mm the three counts are six above, four at the bed and four at raised floors. Verify the original program digest after undo.

## Transfer Studio object speeds

[Case 110](studio_speeds.blood) adds object metadata to the centimeter-based Studio fixture. The two rotated copies of object 7 on plate 2 and its original on plate 5 specify outer, inner and sparse targets of 12.5, 16 and 18 mm/s. Object 8 on plate 2 requests only an outer wall target of 14 mm/s. The first conversion includes a conflicting volume setting and must leave no workspace. The corrected source must reject the earlier digest.

List the corrected file with `studio-parts`. Inspect `items[].strength.speeds` and use the resulting `source_sha256` with `--all-plates true --studio-objects speeds`. Compare the resulting workspace with offline MCP and check both tabs against separate project imports. The plate 2 project must also match manual edits on a geometry-only conversion byte for byte.

Read `cases[109].studio_speeds`. The archive reader pairs 3,701 deposits by part, layer, role, XY, extrusion and arc parameters. Expect unchanged first-layer feeds on all 274 deposits. The linked copies use F750 on 232 outer wall moves, F960 on 224 inner wall moves and F1080 on 572 sparse infill moves. The bridge uses F840 for 76 outer wall moves. Shared cooling can change other feeds.

Reopen the workspace and run **Slice all**. Verify both program hashes. In Preview use `object-speed` for each applied field. Expect moves 237, 233 and 53 on the first post, 125, 121 and 32 on the second, then 5 on the bridge. Confirm the second tab retains its checked program.

## Check speed overrides on one copy

Repeat the [two-copy export](../../README.md#change-speed-on-one-copy) with `--cooling-seconds 0`. Export a control with no actions, a second project with only the part edit, then the combined edit. Compare the CLI and offline MCP projects byte for byte and use checked packaging on all three versions.

Read `cases[108].object_speeds`. The [reader](object_speeds.blood) verifies object identity, layer, role, XY and E across 18,092 deposits. Expect 1,596 outer wall moves at F1440, 1,592 inner wall moves at F2040 and 5,096 sparse infill moves at F2640 on the first post. The top layer has no inner wall. All 9,046 deposits on the other copy and 762 other deposits on the first keep their original feeds. Adding the range changes only 80 outer wall moves on layers 21–40 to F1230.

In the isolated scene expect `object-speed` to select outer wall move 117 and inner wall move 113 on layer 2, then sparse infill move 30 on layer 4. The range owns outer wall move 5 on layer 21. It cannot claim an inner wall move. Undo the range, slice and verify the part-only digest. Undo the part settings and repeat for the Global digest.

## Check speed overrides on one post

Run from the source root. Both instances of [Post.obj](../../examples/Post.obj) stand upright. The edit applies to the first.

```sh
app="$PWD/build/engineering-slicer"
dir="$(mktemp -d)"
steps='[{"action":"height-range","value":"4-8:outer-speed=20.5,inner-speed=30,sparse-speed=40"}]'
set -- examples/Post.obj --add examples/Post.obj --machine x1c --orientation z \
  --plate supertack --limit-flow true --limit-wipes true
"$app" export "$@" --cooling-seconds 0 -o "$dir/base.3mf"
"$app" export "$@" --cooling-seconds 0 --plate-actions "$steps" -o "$dir/band.3mf"
"$app" export "$@" -o "$dir/global.3mf"
"$app" export "$@" --plate-actions "$steps" -o "$dir/local.3mf"
for name in base band global local
do
  "$app" check-project "$dir/$name.3mf" --plate supertack
  "$app" estimate "$dir/$name.3mf" --plate supertack
done
```

Read `cases[107].band_speeds`. The [reader](range_speeds.blood) follows modal F, object IDs and feature comments in the four checked programs. It compares XY and extrusion amount for all 18,092 deposits per program. With minimum layer time disabled, exactly 80 outer wall, 80 inner wall and 260 sparse infill feeds change on layers 21–40 of object 15. All 9,046 deposits on object 30 retain their feeds. The edited project must match the MCP export byte for byte.

With default cooling, the slower post gives its neighbor more time. All 420 deposits on the other post within the band run faster. The wipe at the end of layer 40 changes the next cooling calculation. Layer 41 uses F3450 instead of F3433 on 42 deposits. From layer 42 onward both objects match the control. The [native tests](../../height_speeds_checks.blood) check the underlying targets on both sides of that boundary.

In the headless scene, inspect `range-speed` on the first object using `1,outer`, `1,inner` and `1,sparse`. These select moves 5, 1 and 9 on layer 21. Each selected move must carry its local target and matching commanded speed. Undo recovers the original checked program.

## Check support above a shelf

Run from the source root. The lower shelf of [support-step.obj](../../examples/support-step.obj) ends at 2 mm and stops 0.5 mm short of the roof.

```sh
app="$PWD/build/engineering-slicer"
dir="$(mktemp -d)"
set -- examples/support-step.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --support --support-interface-layers 2
"$app" export "$@" -o "$dir/plain.3mf"
set -- "$@" --support-bottom-gap 0.31 --support-bottom-interface-layers 2 \
  --support-bottom-interface-spacing 0.1
"$app" plan "$@" --measure-paths true
"$app" export "$@" -o "$dir/raised.3mf"
"$app" check-project "$dir/raised.3mf" --plate supertack
```

Read `cases[106].bottom_support`. The control starts on layer 11. In the adjusted program there must be no support extrusion until layer 13. Check 17 and 20 lines on layers 13 and 14 at 0.52 mm pitch. Layers 28 and 29 retain 15 and 17 lines at 0.62 mm pitch. The [reader](bottom_support.blood) follows positive XY extrusions and checks direction and spacing in both archives. MCP and CLI must save byte-identical editable files. With `--headless`, the isolated scene repeats the three edits, frames layers 13, 14, 13 and 28, then undoes all three edits and rechecks the original program.

## Check outer brims with support

Inspect `cases[105].brim_support` in the [headless report](brim_support.blood). Reproduce the original trial and the supported plate with a skirt.

```sh
build/engineering-slicer plan examples/ledge.obj --add examples/Post.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --brim-type outer_only --brim-width 2 --brim-object-gap 0.1 --skirts 0 --skirt-distance 2 --compare-process supports=on
build/engineering-slicer plan examples/ledge.obj --add examples/Post.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --brim-type outer_only --brim-width 2 --brim-object-gap 0.1 --skirts 1 --skirt-distance 2 --support --measure-paths true
```

The runner checks the brim-only plate and both supported plates. MCP and CLI must save identical editable projects with the skirt. Read each first layer back from its printer archive. The ledge has 90 brim and 22 support deposits with support enabled. The post retains 106 brim deposits. The skirt adds 12 segments. For these straight 0.50 mm beads, check every pair for crossings and subtract both bead radii from the closest centerline distance. Expect at least 0.10 mm between brim and support, and approximately 2 mm between skirt and support. With `--headless`, enable support in one edit, inspect the brim and support separately and verify the original program after Undo.

## Compare first-layer footprints

Run `build/everyday-acceptance --headless "$PWD/build/engineering-slicer"` and inspect `cases[104].trial_bed`. Reproduce the [ledge case](trial_bed.blood) from the source root.

```sh
build/engineering-slicer plan examples/ledge.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --compare-process supports=on
build/engineering-slicer plan examples/ledge.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --support --compare-process supports=off
```

The change is 264.478 mm² in each direction. On the supported plate, 22 support deposits on layer one reach X 115.67–150.75 and machine Y 114.25–137.75 mm. Convert Y to plate coordinates by adding 2 mm and expand all four sides by the 0.25 mm bead radius to check the map bounds. The unsupported plate has zero such deposits. Both programs must match separately reopened and packaged exports. The headless workflow shows the footprint, tries a stale command, switches to the changed extrusion and verifies both programs again through Apply and Undo.

## Find the first changed path

Run `build/everyday-acceptance --headless "$PWD/build/engineering-slicer"` and inspect `cases[103].process_path`. [Case 104](process_path.blood) compares 15% and 30% infill with CLI and MCP. Reproduce the prediction separately with

```sh
build/engineering-slicer plan examples/Post.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --compare-process infill=30
```

The runner exports two editable projects, checks and packages each, and reads the straight post's relative extrusion commands directly from the archives. The first 323 extruding XY commands match. On layer 4, deposit 11 ends at printer Y 125.374 mm in the current slice and 121.536 mm in the trial. The private headless scene must retain approval during the overlay, refuse a stale revision, and reproduce each program hash after Apply and Undo.

## Nest elbows with a skirt and brim

[Case 103](nested_adhesion.blood) uses two copies of the same 160 mm elbow. The boxes overlap even though the parts and their adhesion paths are separate.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
steps='[{"action":"duplicate"},{"action":"auto-arrange","value":"4,rotate"}]'
"$app" export examples/NestingElbow.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --brim-type outer_only --brim-width 2 \
  --brim-object-gap 0.1 --skirts 1 --skirt-distance 2 --plate-actions "$steps" -o "$out/elbows.3mf"
"$app" check-project "$out/elbows.3mf" --plate supertack
```

Read `cases[102].nested_adhesion`. The Y separation minus the 32 mm leg width gives 11.4 mm. Verify the half turn on object 2. The runner opens the checked archive and requires two Skirt and two Brim sections with extrusion on layer 1 only. The [native tests](../../nested_adhesion_checks.blood) also try a change in place, refit and undo, and check crossing paths and the cutter exclusion.

## Measure infill/wall overlap

[Case 102](overlap.blood) holds the Post at Y up. Reproduce the editable projects with the same guards as the runner.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
for pct in 15 22.5
do
    "$app" export examples/Post.obj --machine x1c --orientation y --plate supertack --limit-flow true --limit-wipes true --infill-wall-overlap "$pct" -o "$out/$pct.3mf"
    "$app" check-project "$out/$pct.3mf" --plate supertack
done
```

Inspect `cases[101].overlap` from the headless runner. Measurements use X endpoints of extruding commands from checked archives, in mm. Rounding to printer coordinates affects the last digit.

| Layer and feature | 15% | 22.5% |
|---|---:|---:|
| 1 bottom surface | 13.714 | 13.783 |
| 20 sparse grid | 14.100 | 14.158 |
| 20 outer wall | 15.580 | 15.580 |
| 80 top surface | 15.166 | 15.166 |

The explicit stock project must match the omitted setting byte for byte. The custom CLI and MCP exports must agree. In the isolated native scene, check one percentage change under Strength and reproduce the complete stock program after Undo.

## Compare wall order and infill direction

[Case 59](wall_sequence.blood) checks the Post with the same orientation in both programs. To generate two editable plates, use an empty output directory and the local X1C profiles.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
"$app" prepare-project examples/Post.obj --plate supertack -o "$out/stock.3mf"
"$app" prepare-project examples/Post.obj --plate supertack --direction 0 \
  --wall-order 'outer wall/inner wall' -o "$out/outer.3mf"
"$app" studio "$out/stock.3mf"
```

Both preparations selected Y up in Build 284. In Preview fit the part on layer 20 and choose **Single**. Note the diagonal grid and the first inner wall at move 1. Change **Quality → Order of walls** to **Outer/Inner**. Under **Strength**, enter 0 for **Infill direction** and apply. **Changed** should list exactly two settings. Slice again and check the project. Expect the outer wall first, then the inner wall at move 5, and a grid parallel to X and Y. Undo twice, slice and check again. The original program must return.

Read `cases[58].wall_sequence`. The runner packages and reopens both checked archives and counts positive XY moves on layer 20. It classifies sparse infill lines with at least 9 mm displacement on either axis to exclude short connectors. The 18 long diagonal lines became 15 horizontal and 3 vertical. The proposed program must match headless MCP. With `--headless`, it must also match the edited window and `native_undo_sha256` must equal `baseline_sha256`. These checks measure toolpaths. Fit and strength after printing remain untested.

## Pick a wall and step through seams

In Build 297, `cases[57].path_picking.framed_deposit` checks that fitting the active object preserves the selected move, angle, layer, single-layer mode and reviewed program. The [headless navigation tests](../../navigation_checks.blood) cover the toolbar and keyboard, pointer anchoring on the displayed model and the local zoom preference.

The [native path case](path_picking.blood) uses the mixed plate at 0.20 mm. Inspect `cases[57].path_picking`. With Post fitted in Single on layer 100, read the anchor of inner wall move 2. Restore the whole layer and pick that point. Expect the same deposit details and two seams at moves 1 and 5. Step forward, then back. With only supports visible, both the pick and next seam must fail without advancing the revision.

For the [500-layer project](#compare-preview-colors-and-layer-times), fit Post on layer 100 in Single and click the inner wall on the right. Expect move 4. Press **Shift →** to see seam 2 of 2 at move 5, then use the left arrow beneath Seam for move 1. Choose **All** and click the outer seam ring at the upper right to reach move 5 directly. Clear Seam, restore **All** and turn on Travel. Click the purple loop outside the top right corner. Expect **Lift #4**, a G3 move from Z 15.88 to 16.28 before the first extrusion. Retract should stay off. Check that the input, program and undo count remain unchanged.

## Follow the nozzle between extrusions

The [motion case](motion_events.blood) reads the saved mixed plate G-code independently of the predictor. Inspect `cases[56].motion_events`. On the 400-layer variant expect 22,767 deposits, 4,981 travels, 2,835 stationary retractions, 4,131 wipe segments, 2,834 primes and 3,234 lifts or descents. The CLI and MCP lists must agree. The native case checks all 13 events on layer 100 against the file, rejects event 14, steps back, clears the cursor and verifies the checked program and undo history.

The same case then selects **G-code** on the bottom slider. Compare `checked_steps` with the 34 entries in `sequence`. These entries come directly from the archive in file order. For the 21 deposited moves, verify the G1/G2/G3 command, endpoint after the 2 mm Y correction and modal feed. For each other motion, verify the event and its preceding extrusion count. Check rejection past the last step, reverse one step and jump to 17. Switching back must keep wipe 9 selected with the same checked document.

The runner restarts at one step per second, pauses on the first motion and rejects a stale play request. It resumes at ten steps per second and polls the scene. Expect `playback_paused` to be true and `playback_last` to be 34. Each observed position must agree with the saved deposit count and advance the window revision once per command. The runner compares the selected final line with the archive before stepping back. `playback_observed` counts distinct positions sampled by the client. Polling can miss intermediate states on a busy machine. `playback_ms` covers the request to resume through observation of the last motion, including polling overhead.

The runner then enables **Across layers**, plays step 34 again and waits for the timer to advance to layer 101. It pauses on the first step and compares the command text with the first motion parsed from that layer in the saved file. Look for `crossed_layer` equal to 101 and the matching `next_layer_line`. It restores single-layer playback and returns to step 34 on layer 100.

Check `verified_lines == 170` and `archive_window_match == true`. Each of the 34 selections checks five rows from the motion listing, including the original numeric spelling and the active feed. The first and last selections shift the five rows towards the interior of the layer. The window around step 17 must agree across live inspection, CLI archive inspection and offline MCP. Run `blood test --engine native --frozen --show-output -k 'command window'` for a second comparison that reads all 400 layers.

To create this 400-layer fixture, run the following command in the checkout.

```sh
build/engineering-slicer export examples/bolt-rail.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --add examples/Post.obj --add examples/coupon.stl --brim-type outer_only --brim-width 8 --skirts 2 --skirt-distance 6 -o mixed.3mf
```

For an interactive check use the [500-layer variant](#compare-preview-colors-and-layer-times). Select Post, Fit part, layer 100 and Single. Click **Events** and drag to event 9. Expect a G1 wipe of −0.76 mm at F4736 after extrusion 8. Right arrow advances to a stationary −0.04 mm at F1800. Press E, enter 11 and press Return. The move should rise from Z 16.04 to 16.44 mm while moving to X 176.571 and machine Y 101.834. Event 4 is a G3 lift with I 1.217. Use **All** to return to deposits. The layer 26 isolated wall warning remains open.

For the saved 500-layer archive, inspect layer 1 with event starts 1, 129, 257, 385 and 513. Concatenate the five pages. Expect 607 consecutive event numbers and a final next value of zero. Layer 100 has just one page. Requesting event 14 on that layer must fail.

## Compare cooling on the post

The [native cooling case](cooling_preview.blood) uses the same 400-layer mixed plate as the Preview case. Read `cases[55].cooling_preview`. All 400 part and auxiliary fan commands must agree across the CLI estimate, live inspection and saved X1C archive. Both commands start at zero and change to 255 and 178 on layer 2. On layer 100 all 21 moves slow down to 1,667 mm/min. Solo Infill leaves 13. Largest drop selects original move 9. Solo Support leaves no matching move, so the same request must fail without advancing the revision. Raising the minimum speed to 37.5 mm/s should put 355 layers below 8 s. Verify the minimum against the whole series. Undo, slice and check again. The original program digest must return.

For a manual check on the [500-layer variant](#compare-preview-colors-and-layer-times), use **Speed → Cooling** to keep the 8 s target and change Min print speed from 20 to 37.5 mm/s. Recheck and select **Slowdown** on layer 100. Expect a 37.5 mm/s cap, 445 layers below target and a jump to layer 432. Reset, then try setting the time to 0. Expect no slowdown and 1.96 s on layer 100. Undo the trial. The isolated wall warning on layer 26 remains in all three checks.

## Check time and PLA by object

Read `cases[3].usage` for the three-object plate. The runner compares complete CLI and MCP `estimate` results under `stats.usage`. It adds shared machine time and PLA once, checks the totals against the full program and sums grams across features. The independent [archive reader](motion_events.blood) groups deposited filament by the G-code labels 15, 30 and 45. It compares the number of deposits and the grams for each object, including brim and skirt, against its estimate. This fixture has no support.

With `--headless`, `cases[54].preview_metrics.usage_identical` confirms that live inspection and the reopened archive’s `x1c_audit.usage` match the CLI for every usage field. The runner then sets the live price to 27.50 per kg, checks the full cost result against CLI and clears the price without disturbing the current project check. Read `cost_identical` and `priced_total`. Case 3 uses the same illustrative price in MCP. Time and mass are predictions for the complete plate.

## Compare Preview colors and layer times

The [native Preview case](preview_metrics.blood) compares all 400 layer estimates against the CLI and an independent read of the checked archive. Inspect `cases[54].preview_metrics`. Adding time outside layers once must give the same total as the feature breakdown. The longest layer is 1. On layer 2, solo Walls. The 48 wall moves range from 0.42 to 0.45 mm. Narrowest should select move 4 and Widest should select move 1. The checks preserve the reviewed program and undo history.

For a second check, use the same three models with thinner layers.

```sh
build/engineering-slicer export examples/bolt-rail.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --add examples/Post.obj --add examples/coupon.stl --brim-type outer_only --brim-width 8 --skirts 2 --skirt-distance 6 --layer 0.16 -o mixed.3mf
build/engineering-slicer studio mixed.3mf
```

Slice and check the plate. Expect an isolated wall warning on layer 26. In Preview select **Height** on layer 2. The layer is 0.16 mm thick at Z 0.36 mm. Select **Layer time** and click the second bar to reach layer 46. Under **Object**, choose Post and **Only part 2**. Expect 21 of 695 moves. These controls change the view only.

## Keep a bore clear

[Case 54](support_paint.blood) uses a [bracket with a through bore](../../examples/PaintBracket.obj). The flat ceiling at Z 10 mm occupies triangles 45–46. The ledge at Z 16 mm occupies 33–34. Use this unchanged mesh and Z orientation to reproduce the numbers.

```sh
build/engineering-slicer export examples/PaintBracket.obj --machine x1c --orientation z \
  --plate supertack --limit-flow true --limit-wipes true --support \
  --support-interface-layers 2 --support-paint '1:block,45' -o painted.3mf
build/engineering-slicer check-project painted.3mf --plate supertack
```

Open the project in Prepare, use Fit part, Front and orbit slightly below the part. The blocker is red. In **Support painting**, erase the ceiling and slice again. Now compare **Enforcers only** with the ledge marked green. Recheck the program after each change.

| Support requests | Bore moves | Ledge moves | Interface layers |
|---|---:|---:|---|
| Automatic | 190 | 966 | 48, 49, 78, 79 |
| Automatic with `1:block,45` | 0 | 966 | 78, 79 |
| `1:manual;1:enforce,33` | 0 | 966 | 78, 79 |

Read `cases[53].support_paint`. The case follows both ends of each positive support extrusion in the packaged G-code. The two painted programs must match exactly. Both have 15 horizontal and 20 vertical interface moves under the ledge. The native test blocks the ceiling, compares the checked program with the CLI and restores the automatic digest with Undo. These are path checks. Inspect the resulting unsupported bridge before deciding whether the part is printable.

## Inspect the top support interface

Open the [supported ledge](../../examples/ledge.obj) in its saved orientation on the X1C SuperTack profile. In **Prepare → Process → Global → Support** enable support and set **Top interface layers** to 2. Leave **Top interface spacing** at 0.20 mm. Slice and check. In **Preview → Slicing Result**, choose **Show L158** beside **Top interface**, then select move 5. The first **Support interface** line runs along X. The next layer has lines along Y. Layer 160 keeps the 0.20 mm gap below the ledge at layer 161.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
for spacing in 0.2 0; do
  "$app" export examples/ledge.obj --machine x1c --orientation z --plate supertack \
    --limit-flow true --limit-wipes true --support --support-interface-layers 2 \
    --support-interface-spacing "$spacing" -o "$out/ledge-$spacing.3mf"
  "$app" check-project "$out/ledge-$spacing.3mf" --plate supertack | jq '{program_sha256,support_interface}'
done
```

[Case 53](support_interface.blood) reads `Metadata/plate_1.gcode` from both checked archives. Compare `cases[52].support_interface.spaced` and `.solid`. With 0.42 mm lines the measured pitch should change from 0.62 to 0.42 mm. Layer 158 changes from 37 to 55 lines along X and layer 159 changes from 56 to 82 along Y. Both archives retain 3,930 ordinary support moves, including the perimeters on these two layers. The runner also compares CLI and MCP editable files and program digests. With `--headless`, it checks **Changed**, steps from layer 158 to 159, selects the first interface move and verifies that one Undo restores the original ledge program. These are geometry and replay checks. Ease of removal and underside finish need physical tests.

## Restrict support to the build plate

On the [short floor](../../examples/support-step.obj), first run the [support start check](#inspect-the-support-start). In **Prepare → Process → Global → Support**, keep **Enable support** on and turn on **On build plate only**. Slice and check again. All 19 support layers above the floor should disappear. Use **Show** on **No support left** to inspect the orange outline on layer 11 with the floor at layer 10 visible. There is no support move to mark.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
for model in support-step ledge; do
  "$app" export "examples/$model.obj" --machine x1c --orientation z --plate supertack \
    --limit-flow true --limit-wipes true --support --support-plate-only true -o "$out/$model.3mf"
  "$app" check-project "$out/$model.3mf" --plate supertack | jq '{plate_support,support,review}'
done
```

[Case 52](support_placement.blood) reports `cases[51].support_placement`. It compares editable CLI and MCP files byte for byte, reopens both and reads the packaged toolpaths. The [ledge](../../examples/ledge.obj) must reproduce its original program digest, including 3,972 support moves on layers 1 through 159. The 115.8 mm² reported on the short floor is the largest planned support area lost on any single part and layer. It does not measure printable overhang or strength. With `--headless`, the runner checks the single **Changed** row, the warning location and one Undo back to the original program.

Case 52 also shortens the floor to 10 mm by changing the four vertex lines beginning with `v 15.5 ` to begin with `v 10 `. Under the same roof, a portion can now reach the bed. Compare both settings using the commands above. Both programs have support on 29 planes and 54.66 mm of support on the bed. With the restriction enabled, the largest omitted area is 60 mm² on layer 11. The 28 support pairs have zero missed length against the 0.40 mm centerline threshold. This test catches a misplaced column even when the plane count stays constant.

## Inspect the support start

The [step](../../examples/support-step.obj) has a 16 mm roof above a 15.5 mm floor. Enable normal support and slice in the saved orientation. After checking the plate, choose **Show L11** on **Support start** in **Slicing Result**. Look for move 2 of part 1, heading toward the exposed edge. Keep layer 10 visible underneath.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
"$app" export examples/support-step.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --support -o "$out/support-step.3mf"
"$app" check-project "$out/support-step.3mf" --plate supertack | jq '{support,review}'
```

Read `cases[50].support_start` in the [runner](support_start.blood). Of the 102.66 mm of support on layer 11, 92.881 mm lies within 0.40 mm of earlier model paths and 9.779 mm falls outside that distance. This measures path length with a zero vertical gap. Whether the start will hold remains unknown. The 18 later support pairs have zero missed length. The runner compares the archive, CLI and MCP results and checks the original Build 275 program digest. With `--headless`, the same focus command used by **Show** selects move 2. The runner then opens Support settings and checks that the selected move, program digest and edit history stay unchanged.

## Adjust support under the ledge

The [ledge](../../examples/ledge.obj) has a flat underside at Z 32 mm. In Prepare, use **Process → Global → Support** on the 0.20 mm X1C SuperTack profile. Enable support, then compare the automatic settings with **Threshold angle** 50°, **Top Z distance** 0.4 mm, **Support/object XY distance** 0.6 mm and **Base pattern spacing** 2.5 mm. Keep the two motion limits enabled. The horizontal shelf needs support at either angle. This case verifies that the angle persists through project reload. It does not isolate an angle-dependent slope.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
"$app" export examples/ledge.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --support --support-angle 50 \
  --support-top-gap 0.4 --support-xy-gap 0.6 --support-spacing 2.5 -o "$out/ledge.3mf"
"$app" estimate "$out/ledge.3mf" --plate supertack | jq '[.stats.support_layers,.stats.last_support_layer]'
"$app" check-project "$out/ledge.3mf" --plate supertack | jq '[.program_sha256,.review]'
```

Read `cases[49].support_settings`. The [support case](support_settings.blood) compares actual extrusion moves from the original checked archive and the revised one. Both projects must reopen and the revised CLI and MCP exports must match byte for byte.

| Archive measurement | Automatic | Revised |
|---|---:|---:|
| Last support layer | 159 | 158 |
| Support extrusion moves | 3,972 | 2,528 |
| Support length beyond the contact threshold | 250.14 mm | 0 mm |
| Leftmost support centerline on that layer | X 115.63 mm | X 115.81 mm |
| Base line pitch on that layer | 1.68 mm | 2.92 mm |

The stem ends at X 115 mm. Add the requested XY clearance and half the 0.42 mm line width to locate the nearest centerline. Add the full line width to the base spacing to get the pitch. In Preview, step from layer 158 through 161. The revised support should end before two empty support planes, with the first ledge extrusion on 161. The explicit pattern aligns between support layers. Inspect the remaining overhang wall warning on layer 161. Removal and adhesion require physical testing.

With `--headless`, the runner edits all four settings in one atomic action. **Changed** must list four Support entries and the next check must reproduce the revised CLI review. One Undo must restore the original clean input and a fresh check must reproduce `baseline_sha256`.

## Inspect the faceted rails

The [faceted rails](../../examples/FacetedRails.obj) share a 0.2 mm base. Above the base, the left rail has a sloping side with several very short facets. In Build 273 the outer wall on that side failed to close on layer 2. Only the right rail retained its wall paths at that height. The outline fell 12 mm short on the left and layer 3 had a 40.425 mm isolated span.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
"$app" export examples/FacetedRails.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true -o "$out/facets.3mf"
"$app" probe-walls "$out/facets.3mf" --layers 1,2,3,4 | jq '.layers[] | [.layer,.source_mm.loops,.nominal_mm.loops,.restored]'
"$app" check-project "$out/facets.3mf" --plate supertack | jq '[.wall_checks,.review.findings,.walls.longest_mm]'
```

Read `cases[48].faceted_rails`. The [case](faceted_rails.blood) requires one outer loop on layer 1 and two on each higher layer. Only layer 2 needs recovery. The CLI and MCP must agree on project bytes, probes, wall checks, review and program. The checked archive must replay with four layers, 473 moves and no isolated span. For each wall type, positive extrusion moves on layer 2 must end five times on the left rail and four times on the right.

With `--headless`, the runner follows `restored-1-2`. In Preview select **Show** on **Recovered wall**. Check that layer 2 has both rails, each with an inner and an outer wall. The reviewed program and undo history should remain intact. These checks leave physical wall strength and adhesion unverified.

## Inspect the horizontal bore tangent

The [tangent bracket](../../examples/TangentBracket.obj) is 12 mm wide and 6 mm deep. The bottom edge of its diamond-shaped horizontal hole lies exactly on the layer 13 cut at Z = 2.5 mm. Build 272 classified one solid half as a hole. The two signed areas cancelled, the left half lost its toolpaths and the wall above it had a 21.860 mm isolated span.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
"$app" export examples/TangentBracket.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true -o "$out/tangent.3mf"
"$app" probe-walls "$out/tangent.3mf" --layers 12,13,14 | jq '.layers[] | [.layer, ([.contours[].signed_area_mm2] | add), .section_repair]'
"$app" check-project "$out/tangent.3mf" --plate supertack | jq '[.section_repairs,.review.findings,.walls.longest_mm]'
```

Read `cases[47].tangent_section`. The [case](tangent_section.blood) checks the net cut areas of 72, 72 and 69.6 mm² on layers 12 through 14. Only layer 13 needs recovery. The next cut must leave the opening clear. The CLI and MCP must agree on editable project bytes, the three cuts, repair details, wall contact and the checked program. The archived program must replay with 50 layers, 1,531 moves and no sampled isolated wall.

With `--headless`, the runner follows `tangent-1-13` in Preview. **Show** on **Recovered section** should select part 1 and isolate layer 13 while preserving the checked program and undo history. These checks cover nominal geometry and toolpaths. Actual bridging and fit remain untested.

## Inspect the recovered inner wall

The [bevel plate](../../examples/BevelPlate.obj) has a shallow bevel and a 4 mm square through-hole. In Build 271, rounding opened the loop for the second wall on layer 2. Only the clockwise boundary of the hole survived that inset. The slice lost solid fill there even though the wall contact check reported no isolated span.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
"$app" export examples/BevelPlate.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true -o "$out/bevel.3mf"
"$app" probe-walls "$out/bevel.3mf" --layers 2,3 | jq '.layers[] | [.layer,.inner_restored]'
"$app" check-project "$out/bevel.3mf" --plate supertack | jq '[.wall_checks.inner_restored,.review.findings]'
```

Read `cases[46].inner_restore`. The [case](inner_restore.blood) checks that the initial signed area of −27.081616 mm² becomes 74.318654 mm² after recovering the inner wall. Layer 3 is a control with no repair. The CLI and MCP must agree on editable project bytes, both probes, the checked 10-layer program and the review. The runner packages the program and verifies the archive against a fresh replay.

With `--headless`, the runner selects `inner-1-2` in Preview. Choosing **Show** on **Recovered inner wall** must isolate layer 2 of part 1 while preserving the checked program and undo history. The area describes the region enclosed by the inset before seam placement and arc fitting. It does not measure the printed hole.

## Inspect the sloped shelf

The [sloped shelf](../../examples/SlopedShelf.obj) has a nominal 4 mm bore and a 0.013 mm rise across the front edge. In Build 270, subtracting the sparse core left a clockwise ring on layers 4 and 5. Solid infill closed the opening on layer 4. The [shelf case](skin_repair.blood) exercises the ordinary single-spool X1C process.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
"$app" export examples/SlopedShelf.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true -o "$out/shelf.3mf"
"$app" check-project "$out/shelf.3mf" --plate supertack | jq '[.skin_repairs,.bores.zones,.review.findings]'
```

Read `cases[45].skin_repair`. The two original signed areas were −24.083052 mm² each. The corrected skin areas are about 200.174 and 178.915 mm². For each repair, the test checks that the solid region and sparse core account for the parent area within 0.00001 mm². The nominal deposited paths must leave the full 3.994 mm section clear on layers 1 through 5. The CLI and MCP must agree on editable bytes, the 15-layer program, both repairs, the opening and the review. The runner packages and reads back the checked archive.

With `--headless`, the runner sends `review-focus` with `skin-1-4` to isolate the layer with the largest initial error. To retrace that step in Preview, choose **Show L4** under **Rebuilt skin**. Inspect opening 1 to jump to its tightest layer. Both actions retain the checked program and history. A separate isolated wall warning remains on layer 6. These checks do not establish physical fit.

## Lock a linked post

The [edit lock case](object_lock.blood) offsets Locator to (173, 117) mm. Send `object-lock` with `on:1`. The first post must stay at (98, 108) mm and all three Arrange pins must remain off. A move to (99, 108) mm must fail in both CLI and MCP without leaving a file.

Read `cases[44].object_lock`. The initial and locked programs must match. Reopen the locked plate and align with `front,2,1,3`. The first post sets the front edge at Y = 98 mm even though Locator is active. Check the 30-layer result against explicit placement of Locator at Y = 108 mm and the bridge at Y = 103 mm. Compare the editable CLI and MCP projects byte for byte.

With `--headless`, inspect `cases[44].native_object_lock`. Verify that rejected edits leave the revision, history, poses and overrides unchanged. Reopen the saved lock, repeat alignment and match the checked program and findings. One Undo must restore the clean locked plate. Send `object-lock` with `off:1` and repeat the previously refused move.

## Exclude a linked post

The [print selection case](print_selection.blood) uses two linked posts and a bridge. Send `print-objects` with `off:2` to exclude Locator. Reopen the editable project and inspect all three objects. Locator must keep its placement, source link, three wall loops and 25% infill. Turning off both remaining parts must fail without writing a file. CLI and MCP must produce the same editable bytes.

Read `cases[43].print_selection`. The checked program must differ from the full plate and match a separate project with Locator removed. Compare both checked archives byte for byte on six entries under `Metadata/` covering G-code, object bounds, slice information, model settings and both preview images. Re-enable Locator with `on:2` and reproduce the original checked program.

With `--headless`, inspect `cases[43].native_print_selection`. Frame the two selected posts in order 2, 1. The box must span 72 × 20 × 6 mm about (128, 108, 3) mm, excluding the bridge. Returning to the plate must keep both objects selected. Refuse stale selection order and exclusion of the last printable objects, then undo and reopen the CLI project. Preview must show only rows 1 and 3 as printable, with positive model volumes. All three rows must stay visible, with no model, adhesion or support volume on row 2. Re-enable Locator and check that a fresh review restores the full program.

## Recall a named selection

The [named group case](named_group.blood) starts with two linked posts and their independent bridge. Group Locator and the bridge with `group-objects` and `2,3:Locator set`. Save, reopen and rename both members to `Brücke & post`. Renaming only one member alongside the ungrouped post must fail without a partial file. Read `cases[42].named_group` for agreement between a single MCP sequence and the two CLI saves, dissolution via member 2 and the original and grouped program digests. The checked archive must reproduce the original 30 layers.

With `--headless`, read `cases[42].native_group`. The app must reject reversed selection order and an overlapping group. Undo rename and creation separately, then open the CLI project. Select the bridge and use `select-group` with `3`. The bridge stays first in the selection, followed by Locator. A 1 mm X nudge must move these two members to X = 129 and 159 mm, respectively, leaving the other linked post at 98 mm. Undo, dissolve via Locator and undo again. Preview must show the original membership and match the checked CLI result.

The group also has to survive a whole-plate arrangement. The runner rejects a 40 mm gap inside the group. With a 4 mm gap it checks that the loose post fits inside the group's open space and the three centers become (128, 128), (146, 108) and (116, 153) mm. It compares CLI and MCP editable bytes, checks the changed program, reads back its archive and checks the live selection, program and single Undo. See `arranged_program_sha256` in both group records.

After creating [turn-start.3mf](#turn-two-linked-posts-together), reproduce the grouped layout with the same shell variables.

```sh
steps='[{"action":"group-objects","value":"2,3:Brücke & post"},{"action":"auto-arrange","value":"4,fixed,groups"}]'
"$app" export "$out/turn-start.3mf" --plate-actions "$steps" -o "$out/rigid.3mf"
"$app" check-project "$out/rigid.3mf" --plate supertack
```

## Hide objects and copy a selection

The [selection case](subset.blood) starts with the linked Studio posts and their bridge. Read `cases[41].subset` for the full program digest and an independent control. In the control, CLI and MCP each select object 3 and remove it. The two saved projects must match byte for byte. Reopen the CLI project, verify the post centers and Locator overrides, then check the two-post program and read back the checked archive.

With `--headless`, inspect `cases[41].native_subset`. Hiding both posts selects the remaining bridge. Hiding the last visible object must fail. Reveal one post and then all, select posts 2 and 1 in that order and use `object-visibility` with `only:2,1`. The bridge remains included in the slice. The checked program must match all three original parts, with unchanged input identity and edit history.

Return to Prepare and send `plate-from-selection` with `2,1`. The new plate must contain only the two posts in their original plate order. Locator remains active with three walls and 25% infill. Both objects must be visible and the new plate must have its own target and empty history. Its checked program must match the control. Use `plate-undo` to return to the clean original with the bridge still hidden. Selecting the bridge reveals it. The runner also checks rejection of a reversed selection and a request to copy every object through this command.

## Align against a pinned post

The [alignment case](alignment.blood) moves Locator to (173, 117) mm and pins the first post at (98, 108) mm. The bridge starts at (128, 153) mm. With objects selected in order 2, 1, 3, try `align-parts` with `front,2,1,3`. The first pin takes precedence over the first selection. Both 20 mm deep posts should now sit at Y = 108 mm. The 10 mm deep bridge should sit at Y = 103 mm, sharing their front edge at Y = 98 mm.

Read `cases[40].alignment` for the checked programs. After reopening the aligned project, `space-x,2,1,3` should leave both posts in place and center the 24 mm wide bridge at X = 135.5 mm. Each edge gap is 19.5 mm. The runner checks clearance, links and process overrides. It compares the saved 3MF byte for byte with a single MCP sequence and checks the program against independent absolute placements. Aligning left would overlap the posts. A repeated front alignment would change nothing. Both must fail without a partial file.

With `--headless`, inspect `cases[40].native_alignment`. The running app must reject reversed selection order, a collision and a repeated alignment without altering history. One Undo must restore the pinned layout. Redo and spacing must match the CLI after slicing, checking and reopening. A final `preview-align-parts` proposal for the back edges should stage the bridge at Y = 113 mm while the saved center remains at Y = 103 mm. The pending proposal must prevent a direct AI edit.

## Pin one linked post

The [arrangement check](pin.blood) reuses the linked Studio assembly from the group turn case. Before the turn, the first post sits at (98, 108) mm. The second post, Locator, shares its source but has three walls and 25% infill. The bridge has its own source.

Inspect `cases[39].arrange_pin`. The CLI pins post 1 with `arrange-pin` and `on:1`, saves the project and reopens it. The original and pinned programs must have the same SHA-256. An explicit move to X = 93 mm must carry the pin with it. A separate `off:1` edit must clear the pin without moving anything.

After reopening the pinned layout, `auto-arrange` with `4,rotate` must preserve the first post's center and orientation while moving Locator and the bridge. The runner measures all three gaps from the cuboids, compares the 3MF byte for byte with a single MCP pin-and-arrange request and verifies the checked archive. Requesting a 250 mm gap must leave no partial output in either interface.

With `--headless`, inspect `cases[39].native_pin`. The live window must reject reversed selection order and an impossible gap without changing the document or history. Undo Arrange restores the pinned input. Undo Pin restores the clean original. Opening the saved pinned project and arranging again must reproduce the same input and checked 30-layer program.

## Compare skipped inner and outer loops

The [second-wall case](inner_spur.blood) uses [a wider spur](../../examples/inner-spur.obj) and [its narrow control](../../examples/thin-spur.obj). The wider profile comes from scaling the narrow profile in XY by 1.867 and extending the edges outwards by 0.21 mm. Both have a 0.4 mm base and a 1.6 mm total height.

```sh
dir=$(mktemp -d)
for model in inner-spur thin-spur; do
  build/engineering-slicer export "examples/$model.obj" --machine x1c --orientation z \
    --plate supertack --limit-flow true --limit-wipes true -o "$dir/$model.3mf"
  build/engineering-slicer probe-walls "$dir/$model.3mf" --layers 3,4,5,6,7,8
  build/engineering-slicer check-project "$dir/$model.3mf" --plate supertack
done
```

Inspect `cases[38].inner_spur`. On layers 3 through 7, the wider profile has zero outer skips and one rejected second-wall loop per layer. The quick probe and full check must agree on its bounds, wall number, cumulative inset of about 0.602 mm and vertex at X 136.350, Y 125.124 mm. The single-wall top layer has no skips. Only the full check evaluates planned bead coverage. All five marked points are covered. This does not establish coverage of the entire section.

For the narrow control, all six outer markers lie inside the source and about 6.89 mm from the nearest planned model bead. The distance to the source boundary limits the confirmed uncovered disk to a radius of about 0.109 mm. The CLI and MCP must return identical outline and review evidence for each part. The two program digests are pinned to Build 262 before these diagnostics were added.

With `--headless`, the runner focuses the first inner warning via `review-focus loops`, then uses `outline-point 5` to reach layer 7. Both views must keep the same checked program, plate history and marker data.

## Check Studio import diagnostics

Generate three variants of the [linked Studio project](studio.blood). The [diagnostics case](studio_diagnostics.blood) runs in both modes. Inspect `cases[37].studio_diagnostics`.

```sh
dir=$(mktemp -d)
for variant in settings blocked paint; do
  build/everyday-acceptance "--$variant-fixture" "$dir/$variant.3mf"
  build/engineering-slicer studio-parts "$dir/$variant.3mf" > "$dir/$variant.json"
  jq '{settings, process_changes, attributes, bridge: .items[2].reason, all_plates_block}' "$dir/$variant.json"
done
```

Both archives have two project settings, one object setting and one part setting. Each contains 24 source triangles, four transformed root items and one component transform. One centimeter in the file maps to 10 mm. The blocked archive adds a disabled fifth item, a modifier on the bridge, two faces with painted supports and two with painted seams. The blocked result must have `marked_faces` and `located_faces` equal to four. Face 1 uses vertices 0, 2 and 1 at Z 0. Face 3 uses vertices 4, 5 and 6 at Z 6 mm on object 1 and Z 4 mm on object 8. Check XY against (10/3, −2) and (4, −5/3) mm respectively. The clean result must have no locations.

Expect `checked_placements` to be eight. Each marked post face maps to plate 2 items 1 and 2 at X 472 and 532 mm and plate 5 item 1 at X 125.8333 mm in the saved virtual layout. Plate 5 uses build instance 0. The component shift rotates with the two roots on plate 2. Each bridge mark belongs only to plate 2 item 3 at X 504 mm. The extra disabled build item has no entry in the plate list.

For the related native checks, run `blood test --engine native --frozen -k 'studio mark view'` at the source root. The [in-memory scene](../../studio_mark_view_checks.blood) exercises the chooser and the rendering checks separately from the corpus. On a deliberate manual run, open the generated blocked fixture and choose **Show source mesh**. Step through four marks on the two source objects. **Focus face** centers the selected triangle and **Show current plate** restores the bed. The blocked project must remain unavailable for conversion. The runner compares the complete listings from CLI and MCP, checks that both refuse plate 2 without writing an output and requires the MCP refusal to match the reason in the listing.

The paint variant contains the same marks with no modifier or disabled item. Check the marks before agreeing to omit them. With the paths above, run the following commands to create a fresh editable plate.

```sh
digest=$(jq -r .source_sha256 "$dir/paint.json")
build/engineering-slicer studio-parts "$dir/paint.3mf" --source-plate 2 --whole-plate true \
  --source-sha256 "$digest" --drop-paint true -o "$dir/copy.3mf"
build/engineering-slicer check-project "$dir/copy.3mf" --plate supertack
```

Expect three objects, two meshes and a 30-layer program. Case 38 requires `paint_copy_identical` and `stale_paint_rejected`. Both CLI and MCP copies must be byte-identical to the settings control. Omitting the digest, using a stale one or attempting ordinary conversion must leave no output. Run `blood test --engine native --frozen -k 'studio paint copy'` for the separate native controls, stale review, cancellation and excluded mark types.

The settings archive can be converted directly. The review reports 0.12 mm as experimental and offers the global wall count. The CLI and MCP must preserve the report, leave the source untouched and write identical editable projects. Despite the source's 0.12 mm layer height and wall and infill overrides, those bytes must also match the earlier plate 2 control with no process settings. Both reopened projects must reproduce the same 30-layer program with exact replay.

To carry over only the five global walls, use the digest of the file whose settings you reviewed.

```sh
digest=$(jq -r '.source_sha256' "$dir/settings.json")
build/engineering-slicer studio-parts "$dir/settings.3mf" --source-plate 2 \
  --whole-plate true --source-sha256 "$digest" --studio-settings walls \
  -o "$dir/selected.3mf" | jq '{selected_settings, applied_changes}'
build/engineering-slicer check-project "$dir/selected.3mf" --plate supertack
```

The runner compares the CLI and MCP projects with a manual five-wall edit of the control, byte for byte. It requires 30 layers at the original 0.20 mm height and exact replay of a changed program. Asking for `walls,infill` must fail on both interfaces without writing a file because the only infill value belongs to a part on the bridge.

The same diagnostics case exercises [object settings](studio_strength.blood) on a separate synthetic source. Generate it and compare the two linked posts with the bridge.

```sh
build/everyday-acceptance --strength-fixture "$dir/strength.3mf"
build/engineering-slicer studio-parts "$dir/strength.3mf" > "$dir/strength.json"
jq '.items[].strength' "$dir/strength.json"
build/engineering-slicer studio-parts "$dir/strength.3mf" --source-plate 2 \
  --whole-plate true --source-sha256 "$(jq -r .source_sha256 "$dir/strength.json")" \
  --studio-objects both -o "$dir/objects.3mf" | jq '.applied_objects'
build/engineering-slicer check-project "$dir/objects.3mf" --plate supertack
```

The posts each use four walls and 32.5% infill. The bridge inherits its walls and has explicit 0% sparse infill. CLI and MCP must agree with manual edits byte for byte, retain the original source and replay a changed 30-layer program. The earlier settings fixture has a volume-specific infill value and must refuse this batch without writing a project.

## Measure two placed posts

The [measurement case](measurement.blood) uses two copies of [Post.obj](../../examples/Post.obj). The second is half size and turned 90°. Each reference is a one-based `part:face:corner` in the placed mesh. The corner is a vertex of the specified triangle.

```sh
dir=$(mktemp -d)
build/engineering-slicer export examples/Post.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --copies 2 \
  --plate-actions '[{"action":"place","value":"96,128"},{"action":"select","value":"2"},{"action":"transform","value":"percent=50,rotate=90,x=164,y=116"}]' -o "$dir/measure-posts.3mf"
for refs in 1:3:2,1:3:1,1:4:3 1:1:3,2:1:2 1:3:2,2:3:3; do
  build/engineering-slicer plan "$dir/measure-posts.3mf" --measure "$refs" | jq .measurement
done
```

Expect a 16 mm side with a 90° angle at the second point, a 56 mm horizontal gap and a diagonal spanning 56 mm along X and −40 mm along Z. The runner checks each vertex in plate coordinates. The native run also switches to Top, verifies that stale and invalid actions leave the reading intact and picks both top surfaces. Their parallel planes are 40 mm apart. Inspect `measurement` on case 33 (zero-based). These readings describe the placed model before slicing.

## Nest two named mounts

[Case 64](grouped_nesting.blood) starts with two 160 mm elbows and two 16 mm posts. Each post sits 22 mm to the right and rear of its elbow center. The second object is locked, so the first pair stays fixed. The original 2 mm gap is too small for this request. On the new plate use **Prepare → Objects → Arrange / Keep named groups**. Choose **4 mm** under **Keep rotations** or **Allow 90° group turns**. Undo between trials.

```sh
out=$(mktemp -d)
app=build/engineering-slicer
setup='[{"action":"select","value":"2"},{"action":"place","value":"150,150"},{"action":"select","value":"1"},{"action":"place","value":"128,128"},{"action":"group-objects","value":"1,2:Mount"},{"action":"clone-selection","value":"1,2"},{"action":"object-lock","value":"on:2"}]'
"$app" export examples/NestingElbow.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --add examples/Post.obj --plate-actions "$setup" -o "$out/mounts.3mf"
"$app" export "$out/mounts.3mf" --plate-actions '[{"action":"auto-arrange","value":"4,rotate,groups"}]' -o "$out/turned.3mf"
"$app" check-project "$out/turned.3mf" --plate supertack
```

The fixed centers stay at (128, 128) and (150, 150) mm. Keeping rotations places the free pair at (164, 164) and (186, 186) mm. Allowing a half turn places them at (164, 128) and (142, 106) mm. The runner uses two bars per elbow and one square per post to measure all six object pairs independently. Both layouts must have a 4 mm minimum. Requesting 63 mm conflicts with the 62 mm between the first elbow and its post.

Read `cases[63].mounts` for the two program hashes, rotated archive hash, MCP comparison and refusal. With `--headless`, the isolated scene also checks the refusal, selected order, both 400-layer programs and Undo and Redo.

## Check a diagonal gap at the rear limit

Use three horizontal coupons with centers at X 128 mm and Y 58, 128 and 198 mm. Rotate the middle coupon 90° and pin it. Group the other two. A 40.01 mm request must fail with the pin at Y 128 mm. Move only the pin to Y 124 mm and check the boundary again.

```sh
out=$(mktemp -d)
app=build/engineering-slicer
setup='[{"action":"place","value":"128,58"},{"action":"select","value":"3"},{"action":"place","value":"128,198"},{"action":"select","value":"2"},{"action":"transform","value":"rotate=90,x=128,y=128"},{"action":"arrange-pin","value":"on:2"},{"action":"group-objects","value":"3,1:Ends"}]'
"$app" export examples/coupon.stl --machine x1c --plate supertack --orientation z --copies 3 --limit-flow true --limit-wipes true --plate-actions "$setup" -o "$out/centered.3mf"
"$app" export "$out/centered.3mf" --plate-actions '[{"action":"select","value":"2"},{"action":"place","value":"128,124"}]' -o "$out/forward.3mf"
"$app" export "$out/forward.3mf" --plate-actions '[{"action":"auto-arrange","value":"40.078,rotate,groups"}]' -o "$out/diagonal.3mf"
"$app" check-project "$out/diagonal.3mf" --plate supertack
```

The two rear coupons now end at Y 246.5 mm and clear the pin diagonally. A request for 40.079 mm with the same input and a new destination must leave no output. The [regression test](../../grouped_nesting_checks.blood) measures both gaps, reopens the stored geometry and checks actual motion when X1C profiles are present.

## Resize one linked elbow

Start with the same linked pair as the [mirror exercise](#mirror-one-linked-elbow). Use **Scale** on copy 2. Switch from uniform scaling to independent sizes, set X to 50 mm and Z to 2.4 mm and leave Y unchanged. The CLI equivalent follows.

```sh
dir=$(mktemp -d)
build/engineering-slicer export examples/NestingElbow.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true \
  --plate-actions '[{"action":"transform","value":"percent=40"},{"action":"grid","value":"2,1,8"}]' -o "$dir/pair.3mf"
build/engineering-slicer export "$dir/pair.3mf" --plate-actions '[{"action":"select","value":"2"},{"action":"resize","value":"x=50,z=2.4"}]' -o "$dir/resize.3mf"
build/engineering-slicer check-project "$dir/resize.3mf" --plate supertack
```

The [archive check](resize.blood) reads both X and Y spans of the deposited outer wall paths on each layer. First-layer centerlines span 63.2 × 63.2 mm on the first part and 49.2 × 63.2 mm on the second. From layer 2 each edge is inset by 0.21 mm. Only part 2 continues past layer 6 to layer 12. Read `resize.walls` on case 32 (zero-based).

With `--headless`, the first window checks the edit, undo and the reopened CLI project. A second isolated window displays a `preview-resize` proposal at the requested dimensions. Its input, history, linked meshes and saved state must stay intact even if a direct edit is attempted. The runner ends that isolated session without applying the proposal.

## Mirror one linked elbow

The [mirror case](mirror.blood) starts with [NestingElbow.obj](../../examples/NestingElbow.obj) at 40% scale. Use a 2 × 1 grid with an 8 mm gap. Both linked elbows measure 64 × 64 × 1.2 mm. The centers are (92, 128) and (164, 128) mm.

```sh
dir=$(mktemp -d)
build/engineering-slicer export examples/NestingElbow.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true \
  --plate-actions '[{"action":"transform","value":"percent=40"},{"action":"grid","value":"2,1,8"}]' -o "$dir/pair.3mf"
build/engineering-slicer export "$dir/pair.3mf" --plate-actions '[{"action":"mirror","value":"x,2"}]' -o "$dir/mirror.3mf"
build/engineering-slicer check-project "$dir/mirror.3mf" --plate supertack
```

In the first layer of the checked X1C archive, only the long arms reach Y 150 mm. The midpoints of the outer walls across these arms should fall at X 66.4 and 189.6 mm. An unchanged second elbow would have its arm at X 138.4 mm. Read `mirror.arm_x_mm` on case 31 (zero-based).

With `--headless`, the runner selects part 2 in the linked pair and applies `mirror` with `x,2`. The window must show two independent meshes at their starting centers. Check all six layers, then undo once to recover the linked input and clear the check. Reopen the mirrored CLI project in the same window and repeat the check. Both programs and reviews must match the CLI result. Read `mirror.live` for input and program digests.

The runner then returns to Prepare and renames an elbow so Undo has a real edit to reverse. Select parts 2 and 1 in that order. A `preview-mirror` request with `x,1,2` must fail. The matching request with `x,2,1` proposes moving part 2 to X 92 mm and part 1 to X 164 mm. Both stay at Y 128 mm. Inspect `cases[31].mirror.preview` for the proposed X centers in selection order. The original centers, input digest and history must remain unchanged. Direct live Mirror and Undo must both fail while this proposal awaits a decision. The runner leaves Apply and Cancel to the person in the window.

## Inspect the restored outer wall

Build 252 rejected the [30 × 4 × 2 mm relief strip](../../examples/AngledRelief.obj) as too thin on layer 2. The [relief case](restored_wall.blood) compares the editable projects byte for byte. It probes the first three cuts and checks the entire saved project.

```sh
out=$(mktemp -d)
app=build/engineering-slicer
"$app" export examples/AngledRelief.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true -o "$out/relief.3mf"
"$app" probe-walls "$out/relief.3mf" --layers 1,2,3 | jq '.layers[] | [.layer, .combined_mm.loops, .restored]'
"$app" check-project "$out/relief.3mf" --plate supertack | jq '.wall_checks, .review, .checked_export_available'
```

Expect one loop on all three cuts. Only layers 2 and 3 in this probe have a restored wall. The complete check reports nine 0.42 mm walls with minimum boundary clearance within 0.007 mm of 0.21 mm before seams and arc fitting. Review groups them under `restored-1-2` and checked export remains available. With `--headless`, the runner opens the same saved project, slices, checks the program and focuses that warning. It requires single-layer Preview at layer 2 with the checked digest unchanged. Read `cases[29].restored_wall.native_focus_layer` for the selected layer. It stays null in a CLI-only run.

## Inspect two missing contacts

The [tapered feet](feet.blood) and the two broad piers belong to one connected 32 × 8 × 4 mm part. On layer 1, the model has four positive contours. The two 6 mm piers get walls. Each narrow foot measures 0.20 × 8 mm at Z 0.10 mm. Neither gets a model bead. At Z 0.30 mm each foot is 0.60 mm wide and both get walls.

```sh
out=$(mktemp -d)
app=build/engineering-slicer
build/everyday-acceptance --feet-obj > "$out/feet.obj"
"$app" export "$out/feet.obj" --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true -o "$out/feet.3mf"
"$app" probe-walls "$out/feet.3mf" --layers 1,2 | jq '.layers[] | [.layer, .source_mm.loops, .combined_mm.loops]'
"$app" check-project "$out/feet.3mf" --plate supertack | jq '.outline, .review.findings'
```

Expect `missing_planes` to remain zero because the two piers set the overall bounds. Look for two entries in `outline.islands` centered at X 123 and 133 mm, Y 128 mm. Each covers 1.60 mm² in the source cross section. The `islands` warning points to layer 1. A separate isolated wall warning points to layer 2. This example tests the diagnostic. It makes no claim about physical adhesion.

### Measure planned first-layer contact

The [contact checks](contacts.blood) compare the CLI, headless MCP `check_project` and live `inspect`. Both projects must retain their Build 246 program digests under the pinned machine templates. Each entry in `outline.contacts` must have complete measurements at 0.04 mm row spacing and a map available. The source area must equal the covered area plus the missing area. The planned model footprint must equal the covered area plus the excess area. Brim, skirt and support deposits do not count toward this geometric estimate.

Run the [tapered feet commands](#inspect-two-missing-contacts) and inspect `outline.contacts[0].region_details`. Expect four source regions and two planned patches. The first two regions have 1.60 mm² each and no covered area. The widest missed spans run 0.20 mm along X with midpoints at X 123 and 133. The other two regions each cover 48 mm² of source. Repeat the export with `--foot-compensation 0` and a new destination. The model overlap should rise from 87.42 to 95.78 mm². Both tapered feet still have zero overlap.

The runner sums source, covered and missing areas across each fixture and reconciles them with the part. Compare the minimum shifted edge and cutter gaps across patches to the model role in Bed paths. For each nearest point subtract 2 mm from Y before measuring to the cutter. In the live cases, step through the source ranks, check focus against the matching row, reject stale and out-of-range edits, then switch back to the patch list. Check `cases[9]` and `cases[10]` against the isolated scenes in `cases[22]` and `cases[23]`.

Each patch's covered and excess areas must add up to its footprint. Summing them must reproduce the object totals on these fixtures. Check the cutter gap against distances from the nearest box corner and the sampled point. Live `contact-patch` must select the same ranked row as the CLI report. A stale request or a rank beyond the end must preserve focus and revision. Switching back to a part or a layer clears the focused row.

The [bed paths checks](bed_paths.blood) use the skirted rail and supported ledge. The rail has 296 model, 304 brim and four skirt deposits in the first layer. Both ledge interface variants retain 22 support strokes. Check each role against the archived feed ranges. On these disjoint footprints the extra area must equal the brim or support area alone. Verify the cutter gap from the nearest plate point after subtracting 2 mm from Y. The live cases isolate each available role and reject stale and unavailable requests without changing focus or the checked program.

On the tapered feet, the source area is 2 × (6 + 0.2) × 8 = 99.20 mm². The two broad piers must remain disconnected at layer one. At least 3.20 mm² must be missing. First-layer compensation can increase that difference. The smallest patch marker must land inside one of the two piers. On the turned assembly, all three footprints have 240 mm² of source area. Each must have exactly one patch and the marker must fall inside the corresponding transformed part.

## Reproduce the Studio plate

This synthetic centimeter-based 3MF has a shared post root with a translated child. Its first build instance belongs to plate 5. The other two are rotated 90° around Z and assigned to plate 2 along with a bridge. The top-level translations place the assembly outside the X1C bed. The runner checks that one common translation centers it. The 12 × 20 × 6 mm posts must land at (98, 108) and (158, 108) mm. The 24 × 10 × 4 mm bridge must land at (128, 153) mm. The input digest binds the extraction to the inspected file. The runner first supplies an incorrect digest and checks that no editable project was created.

```sh
out=$(mktemp -d)
app=build/engineering-slicer
build/everyday-acceptance --studio-fixture "$out/Studio plates.3mf"
digest=$("$app" studio-parts "$out/Studio plates.3mf" | jq -er '.source_sha256')
"$app" studio-parts "$out/Studio plates.3mf" --source-plate 2 --whole-plate true --source-sha256 "$digest" -o "$out/plate.3mf"
"$app" check-project "$out/plate.3mf" --plate supertack
```

The fixture command requires a new .3mf path. The automated case checks the CLI and MCP import reports and editable files for equality. It opens the new project through the planner, verifies the X1C 0.4 mm PLA SuperTack setup and both motion limits, then checks the program and packaged archive. This tests the supported geometry conversion. It does not qualify Studio project settings or verify a physical print.

### Import both Studio plates

Start with the [Studio fixture](#reproduce-the-studio-plate) and its source digest. Use a new file for each conversion.

```sh
"$app" studio-parts "$out/Studio plates.3mf" --all-plates true --source-sha256 "$digest" -o "$out/Together.esplates"
"$app" check-workspace "$out/Together.esplates"
"$app" check-workspace "$out/Together.esplates" --plates 2
```

The [workspace case](studio_workspace.blood) requires **Plate 2** in the first tab and **Plate 5** in the second. The plate labels follow the metadata even though the unrotated post on plate 5 appears first in the build. Its center must land at (128, 128) mm and its dimensions must be 20 × 12 × 6 mm. The three items on plate 2 must keep the original two mesh sources.

The runner compares saved bytes and conversion reports across CLI and MCP and replays each workspace through both interfaces. The two 30-layer programs must agree with the individual plate controls. An incorrect digest and the overlapping variant must each leave no workspace. With `--refit true` the overlapping posts must move and the separate post must retain its program.

Read `studio_workspace` on case 28 (zero-based). `subset_verified` compares the CLI and MCP reports for tab 2 alone. The report must contain exactly the second row from the full check, including the source name **Plate 5**. Only that row contributes to time and PLA. With `--headless` the runner also opens the saved workspace in an isolated window, checks the linked posts, runs Slice all and switches tabs. Both previews must match the individual CLI controls. A successful window check sets `native_replay` to true. The window starts from the converted workspace. Exercise the file chooser separately to verify the initial conversion.

### Turn two linked posts together

Start with the editable plate from [Reproduce the Studio plate](#reproduce-the-studio-plate). Rename the second post **Locator** and give it three wall loops and 25% sparse infill.

```sh
setup='[{"action":"select","value":"2"},{"action":"rename-object","value":"Locator"},{"action":"object-process","value":"walls=3,infill=25"}]'
"$app" export "$out/plate.3mf" --plate-actions "$setup" -o "$out/turn-start.3mf"
steps='[{"action":"turn-parts","value":"90,center,2,1"}]'
"$app" export "$out/turn-start.3mf" --plate-actions "$steps" -o "$out/turned.3mf"
"$app" check-project "$out/turned.3mf" --plate supertack
```

The [turn check](turns.blood) first tries `90,plate,2,1`. That places Locator at (148, 158) mm, overlapping the bridge. The CLI must leave no file and the native window must preserve the selection and undo history. The successful turn uses the shared center at (128, 108) mm. The two posts rotate to (128, 78) and (128, 138) mm. Each footprint becomes 20 × 12 mm and the bridge stays at (128, 153) mm. The control uses two individual absolute transforms to produce the same program.

In the native window, select posts 2 and 1 in order. Turn the selection and check all 30 layers. Undo once to restore the original input. Open the turned CLI project and check it again. The runner compares the live edit, reopened input, reviewed program and CLI verdict. See `turn` for the CLI check and `native_turn` for both sets of digests.

### Refit overlapping posts

The alternate fixture keeps the bridge at (128, 153) mm. The two posts start at (126, 108) and (130, 108) mm after centering. Their 12 mm widths overlap by 8 mm. **Open whole plate** should leave the original document and chooser intact. Choose **Open & arrange** to allow the slicer to move parts or turn them around Z.

```sh
out=$(mktemp -d)
app=build/engineering-slicer
build/everyday-acceptance --refit-fixture "$out/Overlap.3mf"
digest=$("$app" studio-parts "$out/Overlap.3mf" | jq -er '.source_sha256')
if "$app" studio-parts "$out/Overlap.3mf" --source-plate 2 --whole-plate true --source-sha256 "$digest" -o "$out/fit.3mf"
then
    echo "Unexpected acceptance of overlapping posts"
    exit 1
fi
test ! -e "$out/fit.3mf" || exit 1
"$app" studio-parts "$out/Overlap.3mf" --source-plate 2 --whole-plate true --refit true --source-sha256 "$digest" -o "$out/fit.3mf"
"$app" check-project "$out/fit.3mf" --plate supertack
```

The [runner](studio.blood) also tests a stale source digest with refitting enabled. It independently checks the cuboids' pairwise 2 mm clearance in the reopened project, allowing 0.0001 mm for rounding. The final centers may vary. They must agree with the receipt and the original file must retain its bytes.

## Reproduce the curved housing

The Blood generator revolves a section of a sensor housing with a flanged base, a cable opening, a tapered shoulder and a raised lip. To try it in the app, use a fresh output directory from the source root.

```sh
out=$(mktemp -d)
build/everyday-acceptance --housing-obj > "$out/housing.obj"
build/engineering-slicer export "$out/housing.obj" --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true -o "$out/housing.3mf"
build/engineering-slicer check-project "$out/housing.3mf" --plate supertack
build/engineering-slicer studio "$out/housing.3mf"
```

## Native review and interruption

Use headless mode for routine testing on a Mac. It exercises the app's document, drawing and live command loop with Blood's windowless surface and an in-memory desktop provider.

```sh
BLOOD_THREADS=4 build/everyday-acceptance --headless "$PWD/build/engineering-slicer"
```

The report identifies the surface as `headless`. Every live case requires a headless status reply before editing. An older build fails without falling back to visible windows. Use `--native` only for a deliberate on-screen run. It opens real macOS windows and can take keyboard focus. Headless results do not verify Cocoa presentation, native dialogs or physical gestures.

[Case 62](blank.blood) starts without a model. It checks for zero assets, prevents an empty slice, sets both motion limits and four walls, then adds the rail and Post. Undo must restore the configured blank input and redo must restore both objects. The 400-layer result must match the program and ordered findings from a separate CLI export. Inspect `cases[61].blank`.

Each instance uses its own temporary home. The runner verifies the private socket's peer PID before sending live commands. Cleanup terminates and reaps only the spawned child. Ordinary CLI runs skip the twenty-seven live cases and run the [Studio workspace](#import-both-studio-plates), [angled relief](#inspect-the-restored-outer-wall), [mirror](#mirror-one-linked-elbow), [resize](#resize-one-linked-elbow), [measurement](#measure-two-placed-posts), [tapered spur](#compare-skipped-inner-and-outer-loops), [pinned post](#pin-one-linked-post), [alignment](#align-against-a-pinned-post), [selection](#hide-objects-and-copy-a-selection), [named group](#recall-a-named-selection), [print exclusion](#exclude-a-linked-post), [edit lock](#lock-a-linked-post), [sloped shelf](#inspect-the-sloped-shelf), [bevel plate](#inspect-the-recovered-inner-wall), [tangent bracket](#inspect-the-horizontal-bore-tangent), [faceted rails](#inspect-the-faceted-rails), [support settings](#adjust-support-under-the-ledge), [support start](#inspect-the-support-start), [support placement](#restrict-support-to-the-build-plate) and [top interface](#inspect-the-top-support-interface) cases without opening windows. The independent-copy comparison uses the offline CLI to package two temporary checked archives for inspection. The live window never exports a printer file.

The **native first-layer island focus** case reopens the [two-foot project](#inspect-two-missing-contacts) and checks the same program digest. It selects First layer and uses `review-focus islands` to inspect the first footprint, then `first-island 2` for the second. Each footprint must stay selected through layer 2. Island 3 must be rejected without moving the camera selection or advancing the revision. Bed view clears focus. Navigation must preserve the review, undo history, content revision and program digest.

The same case selects `contact-map 1` and `contact-patch 1` to focus on the smallest patch. The linked group turn case reopens the saved project, then visits parts 2, 3 and 1 with `contact-map`. Both cases reject an out-of-range map request, check that `contact` returns to the first-layer overview and verify that layer two has no active map. Each step must retain the CLI contact measurements, checked program and edit history.

### Switch between independently checked plates

The [native independent plate checks and undo](plates.blood) case reopens the two-foot bridge in a new window. The runner changes the wall count and resets it so the original plate has two undo steps and the same input as the CLI fixture. It slices and checks all 20 layers and compares the program digest with the CLI result.

**Duplicate plate** must open a separate target with the same input and no inherited preview, approval or history. A rename addressed to the original target at the current revision must fail. The runner names the copy **Équerre**, sets elephant foot compensation to zero, then slices and checks the copy. Its input and program digests must differ from the original. The runner moves the copy to position 1 and selects the original at position 2. Each target must follow its plate through reordering and retain its own checked preview and history.

The runner deletes the checked copy from position 1. The original must keep its target, history and preview at its new position. A deletion using the old copy target and current revision must fail. Plate undo must restore both rows exactly, including the edited copy’s independent approved program. Read `cases[24].plates.deleted_checked_plate`, `deleted_target_rejected` and `restored_checked_plate`.

The runner then undoes the compensation edit on the restored copy. Only the copy must lose approval. Its input must match the original again, with one redo available. The final switch must restore the original checked program and two undo steps. Read `plates` on case 24 (zero-based) for both input and program digests, history depths and stale target rejection. This live case sends no save or export commands.

### Move linked posts between plates

The [native linked part transfer and paired undo](transfers.blood) case opens the linked posts and bridge from the [turn fixture](#turn-two-linked-posts-together) before rotation. It adds the [two-foot project](#inspect-two-missing-contacts) as plate 2. On plate 1 it selects posts 1 and 2 in that order. A move specifying the reversed selection must fail at the current revision without changing the document.

The runner moves both posts to plate 2. It compares their links, centers, dimensions, orientations and individual overrides with the originals. The bridge on plate 1 and existing model on plate 2 must keep their positions. It checks the 30-layer combined plate and the 20-layer bridge. Undo on plate 2 must return both plates to their starting geometry and clear both checks. Redo must restore both edited inputs. Undo on plate 1 must also restore the pair.

Copying those same posts to plate 2 must reproduce the moved destination while leaving three parts on plate 1. After undoing the copy, both plates must match their original checked CLI programs. Read `transfers` on case 25 (zero-based) for the four program digests and the move, copy and history checks.

The same window then reserves tab 3 using `plate-empty`. Slice all must reuse both checked programs and leave the selected blank tab in Prepare. The runner moves the two linked posts onto that tab, undoes to an empty bed and redoes the move. Read `reserved_tab` for the tab number, reused checks, linked part count and history results.

### Slice all plates and reuse checked previews

The [native Slice all case](slice_all.blood) opens the [linked posts and bridge](#turn-two-linked-posts-together) as plate 1 and adds the [two-foot project](#inspect-two-missing-contacts) as plate 2. The first `slice-all-start` should check both, leave plate 2 selected in Preview and show the same digests and reviews as separate CLI checks. Each request must keep one job ID and expose no partial results during polling. The start and the final commit each advance the window revision once.

Change Elephant foot to zero on plate 2 and switch back to plate 1. The second run should reuse the first preview and replace only the second. The revised digest must match a separate CLI export using `--foot-compensation 0` followed by `check-project`. Add the narrow-tip wedge as plate 3. Return to plate 2 and submit `slice-plates-start` with `3,1`. Check `subset_plates` for [1, 3] and `subset_reused` for 1. Tab 3 should be at position 2 of 2. Require the skipped second tab to keep its active checked preview, settings, program, target and undo depth. The wedge must retain its export hold. Switch to tab 3. The third full run should reuse both earlier successful previews and recheck the wedge.

Read `slice_all` on case 26 (zero-based). Expect reuse counts of 0, 1 and 2 and final reviews of clear, warning and blocked in tab order. Only plates 1 and 2 should be eligible for export. The case compares each tab's time and PLA estimates with live inspection. It requires empty file receipts throughout.

### Merge and split disconnected objects

The [merge and split case](shells.blood) starts from the imported Studio plate before any overrides. The linked posts measure 12 × 20 × 6 mm each. Their centers sit at (98, 108) and (158, 108) mm. The bridge must stay at (128, 153) mm throughout.

The window selects posts 1 and 2. A merge request in reverse order must fail without changing the selection or document. Merging in order should select one object spanning 72 × 20 × 6 mm. Splitting it must select two independent objects at the original positions. One undo restores the merged input. A second undo restores the clean plate and the original source link.

CLI and MCP must save byte-identical editable files at each step. Both reopen and check their respective files at each step. Both start the split by reopening the merged file. The window slices and checks 30 layers after each edit and again after reopening the split file. Each program and review must match the corresponding CLI check. The merged and split programs can order toolpaths differently. Read `shells` on case 27 (zero-based) for the input and program digests, layer counts and undo depth.

### Make one rail independent

The [independent-copy case](independent.blood) starts with two linked rails. The second is named Drive rail & guide and has four walls and 32.5% infill. Select part 2, send `make-independent` with value `2`, undo and redo. The window must preserve positions, dimensions, names, per-object settings and the skirt. Wrong selections, stale revisions and a second attempt on the detached rail must fail without editing the plate. Undo restores the original input digest and linked source. Redo and reopening the saved 3MF both give two independent sources.

CLI and headless MCP must save identical editable projects. The independent plate must reproduce the same review and complete program digest in CLI, MCP and the window, including after reopening. Compare the original and independent printer programs separately. Creating a new source assigns the second rail object label 30 in place of 16. Exactly 40 `; OBJECT_ID` comments change, one per layer. All other bytes must match. Read both full program digests and the changed comment count in `cases[36].independent`.

### Review linked rails with unchanged dimensions

The [replacement case](replacement.blood) selects the second of two linked rails. It submits `preview-replace-source` with an absolute path to a generated solid block. The new block measures 54 × 18 × 8 mm, exactly like the rail, but closes all three stepped holes. The comparison must report two affected copies. Each rail has 2,176 unmatched triangles and the new block has 12. These are triangle counts for one mesh, independent of the number of copies.

The runner rejects a stale proposal first. Once the preview is ready it attempts to apply, cancel and replace directly through the live socket. All three actions must fail, leaving both original rails, the input digest, clean state, history and pending proposal intact. The window closes without a decision. Read `cases[34].replacement` for the comparison and rejected actions.

### Reload a source after an external edit

The [native reload case](reload.blood) opens a temporary OBJ by absolute path with two linked copies. A reload of the identical file must finish without a proposal or a new history step. The runner then overwrites that same file, increasing the block height from 8 to 9 mm while preserving the 54 × 18 mm footprint and triangle count. Reload must offer one review for both copies. The two triangles on the bottom match. The other ten triangles on each side differ.

The runner checks that stale revisions and attempts to pass a file path are refused. Neither status nor inspection may disclose the temporary source directory. Live Apply and Cancel must fail and both original objects must remain 8 mm high until a person accepts the proposal. Read `cases[35].reload` for the revisions and comparison.

Run `blood test --engine native --frozen -k relink` from the source root for the separate [picker and source tests](../../relink_checks.blood) in Build 296. They use headless scenes and in-memory dialogs. Case 36 still tests reload through the live protocol. Only the local user can establish a new link with Relink source.

### Replace linked meshes and branch from retained history

The **native linked mesh history** case opens two linked rails and replaces their shared source 100 times. Each replacement uses the same filename, the same 8 × 8 mm footprint and 12 triangles. The height increases by 1 mm each time. The runner checks the target, input identity, revision, active and retained mesh counts, retained triangle count and undo and redo depths after each change.

After step 100 the two copies must share one active mesh. The current step and 48 undo steps must retain 49 meshes and 588 triangles. Step 51 must be unavailable. The runner jumps back to 52, redoes 53 and returns to 100, comparing input digests with those recorded during replacement. It then branches from step 73. The new step must be 101, with 23 meshes and 276 triangles remaining. Step 100 must be unreachable. Undo and redo across the branch must restore the expected input digests, heights and linked copies.

Each inspected transition after the oldest must show both linked copies and the correct height change. This includes the jump from 77 to 105 mm on the new branch. The runner waits for protected recovery at the end of both paths. This checks checkpoint publication. Restoring after relaunch is a separate test. Read `history` for both retained totals, elapsed time for the first 100 replacements, input digests and recovery status. The runner stops starting new replacements after 60 seconds.

For a separate 81,620-triangle stress input and a cross-build checkpoint, see the [history controls](../history238/README.md).

### Keep the checked preview during an import

The **native background import and retry** case checks a coupon with both motion limits on, shows layers 5 through 10 and selects move 2. It submits a malformed OBJ through `open` and expects a failed job. Next it submits a generated 344,064-triangle sensor housing through `open-start`, zooms while the worker runs and sends `import-cancel`. Both terminal states must preserve the checked coupon, selected move, layer range and history. Export must become available again. The zoom change must survive cancellation.

The runner polls unbound status on the same private socket. Only a successful retry may change the document target. It must open the complete housing in Prepare with no approval or history. An edit using the previous target and the current revision must fail without changing the new plate. The `imports` field records job IDs and elapsed times, zoom response time, triangle count, input and program digests, preserved selection and rejection of the old target.

To reproduce the larger input separately, run `build/everyday-acceptance --import-obj > "$out/Sensor housing 64 mm.obj"` in the temporary directory setup above. This version uses 12,288 segments per ring. The CLI replay fixture keeps its original 128 segments.

### Compare heights while inspecting a checked plate

The **native background height trials** case opens 24 supported rails. It starts a height comparison in Prepare and changes the wall count to four. The obsolete job must be superseded and leave no report. The runner slices and checks the changed plate, selects layers 5 through 10 and move 2, then starts another comparison. During a candidate calculation it measures the response time to a zoom request, cancels the job and checks that no partial report appeared.

A retry must report all three grids with 24 part measurements each. The 0.20 mm program must match the checked program. Cancellation and completion must preserve the original check, selected part, layer range and move, zoom, content revision and undo history. The `heights` field records the original and changed input digests, terminal job IDs and elapsed times, stage at cancellation, zoom response time and candidate program digests in 0.16, 0.20 and 0.24 mm order. Job elapsed times begin at submission.

### Inspect every opening on the 24-rail plate

After the retry, the same window supplies five pages of 32, 32, 32, 32 and 16 opening regions at one revision. The [opening check](openings.blood) verifies three axes on each part. Each axis has a recess on layers 1–20 and a shaft on layers 21–40. The toolpaths narrow all 72 recesses to a nominal 4.397 mm with support included and leave 8.388 mm with model paths alone. All 72 shafts measure 4.393 mm. A complete scan still carries warnings. The nominal values do not establish physical fit after support removal.

The 74 warning IDs must arrive once each, in order, across three independent finding pages. Two warnings cover walls and support. The remaining 72 identify the supported recesses. The fourth and fifth opening pages carry no additional findings.

The runner focuses opening 1 on layer 1, rejects a request with an old revision, then focuses opening 144 on part 24, axis 3, layer 22. It rejects opening 145 and rereads the final page. Only the two valid focus operations can advance the live revision. The program digest, check, review, content revision, dirty marker and undo and redo depths must stay intact. The case records page counts, focus positions, review status and digests under `openings`.

### Commit a group of AI edits

The **native atomic edits and rollback** case starts with the same two rails and seven steps as the next case. First it slices and checks the untouched plate, compares it with the CLI and selects the isolated wall. It sends the entire group with an eighth step that would place rail 2 at the exact center of rail 1. The reply must report failure at step 8 and zero completed steps. The original revision, checked preview, selected extrusion, camera, object settings and history must remain intact.

Retrying the seven valid steps at that revision must produce one Prepare revision and one history entry with all seven action labels. The prior check becomes historical. A stale rename at the old revision must fail. A fresh slice and check must match an independent CLI export of the seven edits, including the selected extrusion on rail 2. One Undo restores the clean starting input and invalidates the edited check. A third slice and check must match the original control.

Build 300 also reads the seven changed fields through the isolated live socket and a separate `live-mcp` child with the same private home. Verify both bed centers, the second name and overrides, skirt loops and skirt gap. After undo the same step must still show the original comparison. A second MCP read with the old revision must fail. See `atomic.compared_fields`, `atomic.history_mcp` and `atomic.redo_detail`.

Build 311 then sets a price of 27.5 per kg and stages the seven steps via `slicer_batch` with `atomic` and `preview` enabled. A concurrent agent rename must fail. Compare `atomic.proposed_grams`, `current_cost`, `proposed_cost` and `cost_change` against the checked original and edited programs. The checked plate and redo branch must survive the proposal. The runner exits without applying it. [Headless native tests](../../proposal_revision_checks.blood) separately operate the human controls.

Build 325 checks that the initial proposal reports Queued on attempt one with zero elapsed time. The same live revision must return Complete, a positive `atomic.analysis_ms` and the same `atomic.analysis_attempt`. The runner records the elapsed time through the first poll that collects the worker.

Run `blood test --engine native --frozen -k 'proposal interruption' --show-output` for [headless controls and worker races](../../proposal_interrupt_checks.blood). To include the optional assembly case set `ENGINEERING_SLICER_PROPOSAL_PROJECT` to a standard single-spool editable 3MF with at least two objects and enough layers to observe 20–99% progress during toolpaths and path contact. Select a project where six walls and 21% infill are a valid change. Three fresh workbenches open the same file. They exercise Pause and a close request during toolpaths, then Stop during path contact followed by Retry (Build 326 or later). The fixture stays read-only. This test measures the worker and command handlers without launching a window or quitting a real Mac process.

To reproduce the optional case using eight linked rails, start at the repository root with the X1C profiles configured.

```sh
dir=$(mktemp -d)
build/engineering-slicer export examples/bolt-rail.obj --machine x1c --plate supertack \
  --orientation z --limit-flow true --limit-wipes true --copies 8 -o "$dir/rails.3mf"
ENGINEERING_SLICER_PROPOSAL_PROJECT="$dir/rails.3mf" BLOOD_NO_VERDICT_CACHE=1 \
  blood test --engine native --frozen --timeout 360 -k 'proposal interruption' --show-output
```

Inspect `atomic` for the revisions, counts, preserved layer and move, and all three input and program digests. This case exercises the grouped command on the private live socket. The next case sends individual commands.

### Edit and reopen two rails

The runner opens an editable plate with two copies of `examples/bolt-rail.obj`. It moves the first to 86.25, 92.75 mm. It names the second **Drive rail & guide**, moves it to 158.25, 146.75 mm and sets four walls and 32.5% infill for that copy. The first must still inherit two walls and 15% infill. The plate gets one skirt loop at a 3 mm gap. Selection leaves history unchanged. The five edits each take one undo step.

An independent CLI import receives the same steps via `--plate-actions`. The native slice and check must match the CLI control’s program digest, ordered findings and export decision. The wall warning must select an inner wall extrusion on the second rail at layer 21. Both live inspection and CLI must report a step from 8.388 to 4.393 mm on one of that rail’s three axes. These are minimum clear diameters over the measured zones. After flipping the linked copies, the step must disappear along with the warning. The runner uses the deposit number from the checked control.

After returning to step zero, the original input digest, clean state and absence of approval are required before the runner can open the CLI control in the same window. The old target must fail even at the new revision. The reopened document starts with empty history, a new process reference and the same slice input digest as the live edits. A fresh slice and check must reproduce the names, centers, overrides, skirt settings, program, findings and selected extrusion. See `rails` on the `native two-rail edits and reopen` case. This exercises live edits and opening a CLI-generated file. Saving the edited window through the Mac save panel remains a separate manual check.

With the wall warning focused after reopening, the runner sends `flip-linked` once. In Prepare, both copies must now have `-z` up and the same names, centers, overrides and skirt settings. Check and export approval must be cleared. A fresh native slice and check must match a separate CLI project made with two explicit transforms. Require a clear review, all 39 adjacent planes checked, zero isolated wall length and the removal of the walls finding in the comparison. One Undo must restore both original orientations, the exact input digest and clean state. The flipped check remains historical.

Read `rails.flip` for the replayed program digest, wall lengths, estimated time and PLA changes, and the input digest after Undo. Here the 8.4 mm recesses initially face down. At layer 21 the first inner wall under the narrower passage has no direct backing. Facing the recesses up removes that step over empty space. Inspect the new first layer and compare costs before choosing a pose. This offline result cannot establish printed fit or finish.

To reproduce the start and control files from the source root, use a fresh directory.

```sh
out=$(mktemp -d)
steps='[{"action":"select","value":"1"},{"action":"place","value":"86.25,92.75"},{"action":"select","value":"2"},{"action":"rename-object","value":"Drive rail & guide"},{"action":"place","value":"158.25,146.75"},{"action":"object-process","value":"walls=4,infill=32.5"},{"action":"adhesion","value":"skirts=1,distance=3"}]'
build/engineering-slicer export examples/bolt-rail.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --copies 2 -o "$out/rails-start.3mf"
build/engineering-slicer export examples/bolt-rail.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --copies 2 --plate-actions "$steps" -o "$out/rails.3mf"
build/engineering-slicer check-project "$out/rails.3mf" --plate supertack
flip='[{"action":"select","value":"2"},{"action":"transform","value":"up=-z"},{"action":"select","value":"1"},{"action":"transform","value":"up=-z"}]'
build/engineering-slicer export "$out/rails.3mf" --plate-actions "$flip" -o "$out/turned.3mf"
build/engineering-slicer check-project "$out/turned.3mf" --plate supertack
build/engineering-slicer studio "$out/rails-start.3mf"
```

### Compare process settings and reset one at a time

The runner opens a fresh editable coupon with both motion limits enabled. It checks the initial program against the CLI and uses the opened plate as the reference. In Prepare, change wall loops to four, enable support, choose cubic infill, turn arc fitting off, select the back seam, enable clockwise walls, choose no brim and turn both motion limits off.

Open **Process → Changed**. One number and eight choices should show their previous and current values. Opening and closing the comparison must leave document history intact. Under **Objects**, set wall loops to four and infill to zero. The explicit wall count still overrides the plate even though the values match. Inherit only walls. The zero infill override must remain until you separately restore it to Global. These local edits must leave the global change count at nine.

The runner resets the wipe switch, rejects a second reset using the stale revision and undoes the first. It then resets each field in reverse order. Each input digest must match the corresponding intermediate plate. Zero global changes must coexist with unsaved edit history. Slice and check again. The original input digest, program digest, findings and export decision must match. The `changes` field on the `native coupon process changes and reset` case records the keys, digests and checks. This exercise uses live document commands.

### Review motion limits on a coupon

The runner exports two editable copies of `examples/coupon.stl` with the CLI. One has flow and wipe limits off. The other has both limits on. It requires exact replay of both projects and compares the native program, ordered findings, measured peaks and export decision to those independent CLI checks.

In the isolated window, check the unrestricted coupon. The wipe finding must select a known wipe with empty extrusion detail. Recompute its retraction rate from the feed, negative E and XY length. Match the audited layer or an event before the first extrusion of the next layer. The flow finding must select its extrusion. Following that finding to **Speed → Motion limits** must keep the selected move, both holds and the original input. **Limit speeds & recheck** must take one undo step and agree with the limited CLI result. The comparison must identify both findings as removed.

Undo must return to a clean, unchecked plate with the original input digest. The previous check stays historical. Slice and check again. Both holds must return as added findings with the original program digest. Read `motion` on the `native coupon motion limits and undo` case for the measured before and after peaks, selected layer and move, revisions and digests. This exercise tests live document commands. It does not simulate clicking the buttons.

To repeat it manually, start in the source root with a fresh output directory.

```sh
out=$(mktemp -d)
build/engineering-slicer export examples/coupon.stl --machine x1c --orientation z --plate supertack --limit-flow false --limit-wipes false -o "$out/unbounded.3mf"
build/engineering-slicer studio "$out/unbounded.3mf"
```

### Review the supported ledge

The runner opens the editable ledge from the archive audit and checks the program digest against that audit. The CLI and live inspection must report the same ordered findings. The wall warning must open layers 160 and 161 and select the first move of the longest isolated overhang wall span. The support warning must open the layer with the longest gap with its predecessor and select the audited extrusion on part 1. The runner checks each selected move against independent archive inspection and verifies its feature, approval, history, input and program identity and the single window revision used by each jump.

Next it changes the wall count. This must remove approval, findings and focus. A request from the previous revision must fail. The runner slices the new input and tries to focus the old support finding again using the current revision. This must fail without changing the unchecked preview. See `review` on the `native ledge review queue` case.

### Compare the ledge against a file

The [reference case](reference.blood) uses a second ledge window and the checked archive from the CLI audit. It selects the audited overhang move at layer 161. **Compare G-code** must match every program byte. **Compare wall contact** must return the same measurements for both files, with an aligned overlay on the selected layer.

Next the runner submits a raw comparison fixture with a deliberately different first move and a long tail of comments. It cancels the job before publication and checks both earlier reports. A retry must find the first mismatch at byte 1, layer 1, move 1. A missing file must leave this result intact. The original camera, selected move, review focus, history and checked program must survive each comparison. Export is temporarily withheld during work and restored when the worker stops. **Show move** must then select the differing deposit.

The runner supplies absolute paths through the local live protocol and checks that the filenames, private feature label and raw instruction stay out of the replies. See `reference` on **native reference comparison and retry** for job IDs, timings and selected deposits.

### Interrupt the 24-copy rail

The runner launches a 24-copy rail plate. It orbits during the first slice and cancels it, changes wall count during the second, verifies rejection of an edit from the old revision, and checks that zooming during the third slice survives installation of the edited preview. The report includes terminal job IDs, worker elapsed times and input digests.

After that preview is installed, the runner orbits and cancels a background project check. It starts a second check, returns to Prepare, and changes the wall count. The cancelled and superseded checks must leave no approval or file receipt. The runner then slices the new input and waits for a fresh project check to grant checked-export approval and report its program digest. During the motion replay stage it measures the time for a live zoom request and verifies the new zoom survives completion. The runner independently creates the edited 24-part project with the CLI and requires matching program digests, exact replay and the same export decision.

The reviewed preview must accept `layer-view` with `range=5,10` in one window revision. The runner selects move 2, steps back and forward, then inspects the inclusive range and the extrusion's part and feature. Moving only the lower boundary to layer 6 must keep the move selected. Moving the upper boundary to layer 11 must clear the marker. Each step must preserve the document target, content revision, undo and redo counts, unsaved state, checked job, input and program digests, and export approval. See `native.check.preview` for the inspected layer and move details and final revision.

### Check a thin tip without turning the wedge

The [upright wedge](../../examples/tapered-tip.obj) measures 24 × 16 × 8 mm. The final horizontal cut at 7.90 mm is 0.30 mm wide. Leave **Detect thin tips** off for the control. The project check and checked packaging must refuse the 39-layer result. Keep that project intact and enable the option on a separate copy.

```sh
app=build/engineering-slicer
dir=$(mktemp -d)
"$app" export examples/tapered-tip.obj --orientation z --machine x1c --plate supertack \
  --limit-flow true --limit-wipes true -o "$dir/wedge.3mf"
"$app" check-project "$dir/wedge.3mf" --plate supertack > "$dir/held.json" || test "$?" = 1
jq -e '.layers == 39 and .stage == "narrow_tip" and (.checked_export_available | not)' "$dir/held.json"
"$app" export examples/tapered-tip.obj --orientation z --machine x1c --plate supertack \
  --limit-flow true --limit-wipes true --thin-tips true -o "$dir/thin-tips.3mf"
"$app" check-project "$dir/thin-tips.3mf" --plate supertack > "$dir/check.json"
jq -e '.passed and .exact and .layers == 40 and .top_mm == 8 and
       .thin_tips.lines == 1 and .thin_tips.verified' "$dir/check.json"
```

The runner compares the new editable bytes with an offline MCP `export` using `thin_tips: true`. It saves the checked archive for the enabled copy only and reopens it for matching. See `cases[2].thin_tips` for its digests. The parent case keeps the original held program digest.

With `--headless` the isolated window opens the unmodified wedge, checks the hold and applies `set thin-tips=on` in Prepare. The changed settings list must show a single edit. Slice and check must match the enabled CLI program. After Undo, a new check must reproduce the original digest and block export again. The experiment checks generated motion only. Physical tip width and strength remain untested.

### Cancel and retry angle checks on a mixed plate

The [native angle case](angles.blood) opens an upright tapered wedge beside the taller post. The post reaches layer 400. The wedge ends at layer 39 with a skipped top cut on layer 40. The CLI and native checks must still hold the entire plate and focus the wedge. The runner requires a refusal from checked packaging and verifies that it wrote no file.

**Wider angles** screens 20 rotations for the wedge. The runner cancels **Check all**, verifies the candidate list is untouched and retries. Both 90° turns about X must reproduce their independent CLI programs. The original held preview stays on layer 39 throughout. Applying the positive turn requires one edit. Slice and check must reproduce the program from the trial. Undo and a fresh check must restore the original input, program and hold. See `angles` on **native mixed plate angle trials**.

Compare `angles.current_contact` with `angles.candidate_contacts` in rotation order. At Z 0.10 mm the upright wedge has a 379.20 mm² rectangular section. Both turns produce a 96.00 mm² triangle. The 256.00 mm² post is measured separately. The runner checks the wedge's planned model area, missing and excess areas, patch count, smallest patch and sampling pitch against each independent CLI check. Screening and cancellation must leave the candidate measurements empty. Applying a turn and undoing must clear the trials and reproduce the respective first-layer measurements after slicing. These estimates describe planned model beads. They do not predict adhesion.

### Track a stepped opening through a rotation

The [stepped angle case](stepped_angle.blood) opens one [bolt rail](../../examples/bolt-rail.obj) with its recesses down. Slice and check, open **Openings**, then select shaft #6 on axis 3. That shaft and recess #3 occupy adjacent ranges on the same axis. All three holes have matching diameters, so this case also checks the position of the limiting moves.

Choose **Wider angles**, then **Check** on X 90°. The current 40-layer preview and its program must stay unchanged. Compare the reported shaft and recess against the independent CLI source check. **Apply** takes one undo step. Check the new 90-layer project against a separately rotated CLI copy. The original six vertical sections have rotated out of the vertical opening browser.

For a read-only comparison, choose a source ID from a recent check. The optional digest rejects a changed source program.

```sh
app=build/engineering-slicer
dir=$(mktemp -d)
"$app" export examples/bolt-rail.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true -o "$dir/rail.3mf"
"$app" check-project "$dir/rail.3mf" --plate supertack > "$dir/check.json"
"$app" compare-opening "$dir/rail.3mf" --opening 6 --rotation x,90 \
  --expect-sha256 "$(jq -r .program_sha256 "$dir/check.json")" > "$dir/trial.json"
jq '[.measured,.part,.trial.available,.trial.openings]' "$dir/trial.json"
```

The runner compares both live readings and the trial program digest with CLI and headless MCP. Expect the shaft at L35 move 13, the recess at L25 move 26. An unavailable estimate leaves `trial.openings` empty. A comparison can produce measurements for a held rotation. Read the hold reason separately.

Read `stepped_angle.limits` on **native stepped opening after rotation**. The runner sends `angle-limit` for both original IDs, verifies the layer, deposit number, role and location on the applied model, and rejects an ID from a different axis. Undo and replay must restore the original program and all six regions, and invalidate the trial links. These nominal path measurements leave physical fit unverified.

### Revise one part of a mixed plate

This separate walkthrough exercises the real Mac window. The [mixed revision test](../../mixed_revision_checks.blood) runs the same fixture with in-memory dialog responses and temporary files.

```sh
out=$(mktemp -d)
steps='[{"action":"select","value":"1"},{"action":"rename-object","value":"Datum block"},{"action":"place","value":"70.25,68.75"},{"action":"object-process","value":"walls=3,infill=25"},{"action":"select","value":"2"},{"action":"rename-object","value":"Rear rail"},{"action":"place","value":"170.25,74.75"},{"action":"object-process","value":"walls=4,infill=32.5"},{"action":"select","value":"3"},{"action":"rename-object","value":"Upright"},{"action":"place","value":"120.5,178.25"},{"action":"object-process","value":"infill=10"}]'
build/engineering-slicer export examples/bolt-rail.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --copies 2 --add examples/Post.obj --plate-actions "$steps" -o "$out/mixed-start.3mf"
build/engineering-slicer studio "$out/mixed-start.3mf"
```

1. Under **Process → Objects**, select **Datum block** and choose **Replace mesh**. Pick `examples/coupon.stl`. Only the first instance should change geometry. Its name should stay the same. Verify its source, three walls, 25% infill and XY center at 70.25, 68.75 mm. **Rear rail** should retain four walls and 32.5% infill. **Upright** should inherit wall count and retain 10% infill.
2. Save a new editable project. Slice, check and select **Show** for the isolated wall. Reopen and repeat. Expect 400 layers, 22,071 moves and the inner wall on part 2 at layer 21, move 93. The first-layer walls of the rail and post should be unchanged by the replacement.
3. Choose **Flip part #2** on the finding. This returns to Prepare and clears the previous check. Slice and check again. Expect 22,587 moves, no offline flags, about 55 s extra and 0.07 g more PLA. Verify the estimates and first layer. Undo restores the old input but requires checking it again. Save the flipped version separately to replay the new program. Hardware behavior remains untested.

### Inspect commanded speeds

[Case 61](command_speeds.blood) combines the ledge with a 1.2 mm thin rib so the same plate includes support interface and perimeter gap moves. Open the first project as a control. Compare with the second, or open the [example preset](../../examples/Ledge-speeds.esprocess) on the control.

```sh
set -e
app="$PWD/build/engineering-slicer"
dir="$(mktemp -d)"
export BLOOD_THREADS=4
set -- examples/ledge.obj --add examples/thin-rib.obj --plate supertack \
  --orientation z --limit-flow true --limit-wipes true
"$app" export "$@" --support --support-interface-layers 2 -o "$dir/control.3mf"
"$app" export "$@" --process-preset examples/Ledge-speeds.esprocess -o "$dir/adjusted.3mf"
"$app" check-project "$dir/adjusted.3mf" --plate supertack > "$dir/check.json"
jq -e 'select(.passed and .exact and .replay_checked) | .command_speeds' "$dir/check.json"
"$app" benchmark "$@" --process-preset examples/Ledge-speeds.esprocess --runs 7
```

Choose **Preview → Speed** and find **G-code speeds**. The Low and Peak buttons select the first occurrence of each extreme. Compare the numbers below with the command report. All feed rates are in mm/s.

| Feature | Control peak | Adjusted peak | Adjusted moves | Layer | Deposit |
|---|---:|---:|---:|---:|---:|
| Outer wall | 159.12 | 65 | 755 | 2 | 1 |
| Gap infill | 154.66 | 32 | 9 | 2 | 5 |
| Support | 159.12 | 75 | 3,908 | 2 | 6 |
| Support interface | 159.12 | 28 | 93 | 158 | 5 |
| Travel | 500 | 180 | 4,528 | 1 | After 4 |

The [audit](../../x1c_audit.blood) follows modal feeds after machine wrapping is removed. The separate first-layer rows account for 123 deposits on the adjusted plate. Support and gap fill both reach 50 mm/s on the bed. Later overhang walls range from 10 to 50 mm/s, while all twelve floating shell moves use 50 mm/s. The lowest outer wall rate is 29.533 mm/s on layer 160, deposit 5. The [independent reader](feed_ranges.blood) checks all 10,565 deposits across 15 rows. It reads the stored G-code directly, including a feed with an adjacent comment on layer 175. The headless scene visits both extremes of each row. The travel row includes known XY moves without extrusion from layer one. Pure Z lifts, wipes and primes do not enter that row. The [sequence check](../../x1c_sequence.blood) also verifies lift and inherited transfer feed limits. Check `cases[60].speed_review` for the native selection and undo evidence. Support gaps on layer 2 and an isolated wall on layer 161 remain warnings. This is an offline comparison only.

For **G-code speed**, cases 61, 68 and 69 select the low and peak commands of every present print feature. The [reader](feed_ranges.blood) compares the live feed at each selected extrusion with the modal F word in the archive to 0.00003 mm/s. Expect 30, 20 and 20 `speed_review.trace_selections` respectively. Each case then checks the selected layer’s Print peak against `layer_peak_mm_s`. Case 61 also checks the feed of the selected travel event. [Case 91](acceleration.blood) selects **Acceleration**, visits nine M204 peaks including both travel rows and checks a filtered-layer peak. These operations must preserve the checked program and history.

For a repeatable image comparison, set `ENGINEERING_SLICER_COMMAND_IMAGES` to an empty directory and run `blood test --engine native --frozen --show-output -k 'command colors'` with X1C profiles available. The [renderer test](../../command_colors_checks.blood) uses the rail preset with a 55 mm/s outer wall and the cooling time target set to zero to separate the feeds. The two PNGs cover the same layer before filtering. Existing PNGs are left alone.

### Clone and delete a linked selection

[Case 63](selection_copies.blood) uses the three-part Studio assembly from the turn case. It groups Bridge and Locator in order 3, 2 and clones the pair into rows 4 and 5. Both copies must have the same XY offset, a separate group name, the expected source links and the original overrides. The test checks every stationary center and compares the editable CLI and MCP files after cloning and after deletion. Deleting all printable objects must fail without leaving output.

Read `cases[62].copies`. The five-part archive must replay exactly. Deleting the two copies must restore the three-part program digest. With `--headless`, a live selection in reverse order must be rejected without a new revision. Undoing the deletion once must restore the five-part input. Slicing and checking that revision must produce the same program as the CLI. The live fields stay false in CLI-only runs.

### Nest a linked copy

[Case 64](nested_clone.blood) starts with a single 160 mm Z-up elbow at (128, 128) mm. The second copy must fit at (162, 162) mm. The 32 mm arms leave a 2 mm gap. Compare the editable bytes from `clone-near`, `clone-selection` and a separate MCP export, then reopen and check the packaged program. In `--headless`, inspect the linked source count and one projected pair. Undo and redo must restore the original and copied input hashes. Check the live 15-layer program against the CLI digest. Read `cases[63].nested_clone` for the result. Live checks stay false and the pair count stays zero in a CLI-only run.

### Scale linked posts

[Case 65](scale_selection.blood) opens the same assembly as the linked group turn. The two 12 mm wide posts have centers 60 mm apart, so the initial selection spans 72 mm. Their combined center is (128, 108) mm. The separate bridge stays at (128, 153) mm. Use **Scale → X** with a target of **108 mm** about the selection center.

The CLI applies `[{"action":"scale-parts","value":"x=108,center,2,1"}]` and offline MCP supplies `150,center,2,1`. The runner compares editable files byte for byte and reopens the assembly. The posts must measure 18 × 30 × 9 mm with X centers at 83 and 173 mm. Locator keeps three walls and 25% infill. The independent control sets each post to 150% at the expected position and checks the result. The 45-layer programs must match. An oversized 500% attempt must leave no file.

Read `cases[64].scale_selection` for the control digest, bounds rejection and MCP comparison. With `--headless`, a rejected edit must leave the revision unchanged. Verify the live selection order 2, 1, inspect all three parts, undo and redo, then reproduce the checked program. The [native interaction tests](../../group_scale_checks.blood) exercise the S key, toolbar, corner grip, Shift snap, Escape, proposal review and all three pivots separately.

### Turn linked posts by 30°

[Case 66](angled_selection.blood) uses `[{"action":"turn-parts","value":"30,center,2,1"}]` on the assembly above. Both posts keep their shared source. The first center moves to (102.019238, 93) mm and the second to (153.980762, 123) mm. Check the bridge and the settings on Locator after reopening. The CLI and MCP editable projects must match byte for byte.

The control rotates each post separately and places it at its calculated center. This creates separate sources. Keep both program digests in `cases[65].angled_selection`. Require exactly 30 object ID comments to change from 16 to 30 and 20 from 31 to 45. Compare every other byte, including motion and extrusion. With `--headless`, verify one undo step, redo and a checked 30-layer replay against the linked program.

### Replace the source of a saved process

[Case 67](preset_snapshot.blood) exports the Y-up Post with [Post shells](../../examples/Post-shells.esprocess). The CLI file, inline MCP preset and explicit 1.21 mm top and 0.81 mm bottom settings must produce byte-identical editable projects. A conflicting top thickness must fail without writing a file.

The runner replaces the temporary preset with [Ledge and rib speeds](../../examples/Ledge-speeds.esprocess) before reopening the saved project. It checks the original program digest, reads back the archive and counts seven top and five bottom layers among 80 layers. With `--headless`, a new editor session must reproduce the same checked program. Read `cases[66].preset_snapshot`. The [library tests](../../library_checks.blood) separately exercise the native file picker in memory, search, per-setting choices, live access and Undo.

### Check overhang speeds on five slopes

[Case 69](overhang_ramp.blood) opens [SpeedRamp.obj](../../examples/SpeedRamp.obj) with Z up. Each inclined section rises 2 mm. The successive runs are 0.42, 1.05, 2.10, 3.15 and 4.60 mm. The unmodified 70-layer plate must match the Build 311 control with 2,881 deposits. Compare the [preset](../../examples/Ramp-overhangs.esprocess) to direct MCP settings and the same inline preset. All three editable exports must match byte for byte.

```sh
set -e
app="$PWD/build/engineering-slicer"
dir="$(mktemp -d)"
"$app" export examples/SpeedRamp.obj --machine x1c --plate supertack \
  --orientation z --limit-flow true --limit-wipes true \
  --process-preset examples/Ramp-overhangs.esprocess -o "$dir/ramp.3mf"
"$app" check-project "$dir/ramp.3mf" --plate supertack
```

Inspect `cases[68].speed_review`. The runner independently reads 2,929 deposits from the checked archive including 64 on the bed. Layer 51 move 11 reaches the 13 mm/s outer wall minimum. Layer 52 has an overhang minimum of 9 mm/s at move 15, an isolated wall warning at move 16 and a peak of 50 mm/s at move 17. A change of speed cannot resolve that warning. With `--headless` the native app applies five live edits together, checks the program, locates 20 extrema across ten features and restores the original program with a single undo.

### Compare first-layer speeds

[Case 68](bed_rates.blood) uses the Z-up [rail](../../examples/bolt-rail.obj) with a 4 mm outer brim and one skirt 3 mm away. Compare two checked exports using the same X1C SuperTack process.

```sh
set -e
app="$PWD/build/engineering-slicer"
dir="$(mktemp -d)"
set -- examples/bolt-rail.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --brim-type outer_only --brim-width 4 \
  --skirts 1 --skirt-distance 3
"$app" export "$@" -o "$dir/control.3mf"
"$app" export "$@" --initial-speed 29.125 --first-fill-speed 55.25 -o "$dir/adjusted.3mf"
for name in control adjusted
do
  "$app" check-project "$dir/$name.3mf" --plate supertack |
    jq -e 'select(.passed and .exact) | .command_speeds | with_entries(select(.key | startswith("first_")))'
done
```

In **Preview → Speed → G-code speeds**, select the low and peak feeds on the adjusted plate. Both buttons should select the first matching move when all rates in a row are equal.

| First layer | Moves | First deposit | Control mm/s | Adjusted mm/s |
|---|---:|---:|---:|---:|
| Skirt | 4 | 1 | 50 | 29.125 |
| Brim | 304 | 5 | 50 | 29.125 |
| Walls | 20 | 309 | 50 | 29.125 |
| Fill | 276 | 329 | 105 | 55.25 |

Read `cases[67].speed_review` for the two file exports, independent archive scan and live selections. The four rows sum to 604 deposits. The scan also checks all later extrusion rows for a total of 4,672 deposits. After Undo and a fresh check, the control program digest must return. Hardware speed and first-layer adhesion remain unmeasured.

### Multiply across plates and slice the new tabs

[Case 70](multiply.blood) packages a checked [elbow](../../examples/NestingElbow.obj) and opens its editable control in a private native session. Compare `plate-plan` over the socket and MCP. Twelve extra copies leave one unplaced in eleven free tabs. Refuse that edit and accept three extra copies at the original revision. Reject a replay against the old target. Check that only plates 2, 3 and 4 are marked, slice them and require the original program digest on each one. Leave plate 1 unchecked. Undo once and require the original clean target and input digest. Read `cases[69].multiplied` for the result.

### Verify painted seam starts

[Case 71](seam_paint.blood) exports [Post.obj](../../examples/Post.obj) Z up on SuperTack with and without `--seam-paint '1:prefer,5'`. Reopen, check, package and verify each archive. Read the G-code independently. Track XY through travel and re-primes, then find the start of the first depositing outside wall move on every layer. The machine-space center is (128, 126) mm. Expect the rear right on all 400 control layers and the front left on all 400 painted layers. The first layer has 7.60 mm half-width. Later layers have 7.79 mm half-width. Allow 0.002 mm for each coordinate.

The MCP and CLI editable files must match byte for byte. With `--headless`, repeat the preference on the open control, compare its program digest, then visit the outside seam on layer 100. Verify the two connected triangles and the plate-space start (120.21, 120.21) mm. Undo, verify the original clean input and replay the original program. Read `cases[70].painted_seams`.

### Reinforce a post by height

[Case 72](height_ranges.blood) checks the [editable Post example](../../README.md#reinforce-a-height-range) with no overrides, four walls and 45% sparse infill on layers 21–40, then a separate 100% infill override on layer 20. Read the checked printer archives independently. For each layer count positive extrusion moves with XY motion under the inner wall and sparse infill labels.

| Layers | Control inner / sparse | Modified inner / sparse |
|---|---|---|
| 20 | 4 / 13 | 4 / 101 |
| 21–40 | 4 / 13 | 12 / 37 |
| Other 379 | Per-layer control | Must match control counts |

Check the isolated inner wall warning on layer 21, deposit 1, before the second range. Require a clear review afterward. Compare CLI and MCP editable files byte for byte. With `--headless`, refuse a deliberately overlapping pair, apply the valid pair as one group, slice, check the program hash, select layers 21–40 and verify both sorted range records. Undo must restore the clean source input and original program. Read `cases[71].modifiers`.

The same headless case opens [Effective settings](../../README.md#find-the-setting-used-on-a-layer). Verify `inspected_fields` is 67 and `inspected_layers` is [19, 20, 21, 40, 41]. Check the wall and infill sources at each step. Layer 20 inherits two walls and overrides infill only. Layers 21 and 40 override both fields. Layers 19 and 41 retain Global. Reject the stale hide command and retain the same approved program and one undo step until the actual Undo.

### Compare three fixed infill patterns

[Case 73](lattice.blood) opens [bolt-rail.obj](../../examples/bolt-rail.obj) with Z up, a 0.4 mm nozzle, SuperTack PLA, 0.20 mm layers, both speed limits, 0° infill direction and 25% density. Inspect `cases[72].lattice`. Each CLI archive must pass exact readback. The MCP exports must equal the editable CLI files byte for byte. With `--headless`, each edit must reproduce the checked program and undo to the original Grid input. The last replay verifies the Grid program too.

| Pattern | Sparse moves on each of L10 and L11 | Total sparse moves | Directions |
|---|---:|---:|---|
| Aligned Rectilinear | 32 | 862 | 0° |
| Triangles | 48 | 1,338 | 0°, 60°, 120° |
| Tri-hexagon | 46 | 1,304 | 0°, 60°, 120° |

The reader tests both endpoints of each positive sparse extrusion against the expected spacing from the rail center in machine coordinates. On Tri-hexagon only, the 120° lines sit half a pitch away from the triangular nodes. A separate [test](../../lattice_checks.blood) rotates the patterns to −23.5° and checks every sparse segment against all three recessed holes, allowing for the strand radius. Layer 21 still has an isolated wall in each program.

### Assemble independent projects

[Case 74](assemble.blood) exports Coupon with Grid, Step with Gyroid and Post with Triangles. It verifies each standalone X1C program through checked packaging and independent readback. Read `cases[73].assembly`. Both CLI and MCP must write identical new workspaces with Step active. A second save to the same name must fail. Reopen and compare all three programs to the controls.

With `--headless`, the private document starts on Coupon. An attempted two-file append ending in a missing file must preserve the original target, tab count, clean state and slice input. Adding the two valid files marks only tabs 2 and 3. The original target must no longer authorize edits. Slice all three plates, compare every checked program and undo the entire append in one action. The clean Coupon tab must retain its program.

### Compare a flipped Step

[Case 75](flip.blood) checks two separate 45-layer programs. Read `cases[74].flips`. Reproduce the offline comparison with fresh output names.

```sh
app=build/engineering-slicer
"$app" export examples/step.obj --machine x1c --orientation z --plate supertack \
    --pattern gyroid --limit-flow true --limit-wipes true -o Step.3mf
"$app" export Step.3mf --plate-actions '[{"action":"flip-object"}]' -o Flipped.3mf
"$app" assemble-workspace Step.3mf --add Flipped.3mf --active-plate 2 -o Pair.esplates
"$app" check-workspace Pair.esplates
```

The longest isolated span drops by just over 9 mm. The estimate increases by about 8 seconds and uses about 0.01 g less PLA. Both orientations still have a warning. Asking MCP for plates 2,1 must produce the same signed differences in tab order.

With `--headless`, reject the trial before focusing the warning. Use live MCP to try a flip from layer 31, deposit 23. The new plate must start unsliced and both tabs must be marked. Reject the stale target. Check both programs and all three differences. One plate undo must restore the original target, cursor, camera, checked program, history counts and clean state.

### Select a numbered reference program

[Case 76](reference_plates.blood) creates a synthetic reference archive from separately checked Step exports. Source 2 uses Triangles and source 5 uses Gyroid. Each program has its own checksum. The candidate is the single-plate Gyroid export. See `cases[75].reference_selection`.

Listing must return `[2,5]`. Comparing plate 2 must identify a byte difference. Comparing plate 5 must match the program and wall measurements through CLI and offline MCP. Whole-archive verification must still return the two missing source programs and the unexpected candidate member. The reference fixture contains comparison data only and is unsuitable for printing.

With `--headless`, start from the checked wall warning on layer 31, deposit 23. Use the private session to load the reference, reject plate 1 and select each valid number through live MCP. Confirm the difference, exact match, matching wall overlay, preserved camera and unchanged approval. The [native tests](../../reference_plates_checks.blood) separately change the file while the picker is open, check a corrupted member, cancel a queued selection and exercise a 1120 × 720 light scene.

### Resize linked posts independently

[Case 77](group_dimensions.blood) starts from the [linked posts](#scale-linked-posts). Read `cases[76].selection_dimensions`. A trial of `size=30:90:8,center,2,1` must overlap the bridge and fail without creating a file. Then use `size=108:keep:8,center,2,1` through CLI export. Repeat with `size=108:20:8,center,2,1` through MCP. The editable files must be byte-identical.

Open the saved project. Each post should measure 18 × 20 × 8 mm. The centers should be at (83, 108) and (173, 108), with Locator retaining three walls and 25% infill. The bridge remains 24 × 10 × 4 mm at (128, 153). Check the linked program against a separate control built by resizing and placing each post individually. Keep the two program hashes. Exactly 40 object ID comments for the second post and 20 for the bridge must change with source numbering. All remaining bytes must match.

With `--headless`, send the linked edit through live MCP, reject the stale revision, confirm the retained order and source counts, undo and redo once, and replay all 40 layers. The resulting hash must match the linked export. The [native tests](../../group_dimensions_checks.blood) exercise mixed poses, staging and cancellation, adjusted axis grips, bounds, locks, a rejected batch, and review before applying an AI proposal.

### Compare project review times

[Case 78](path_contact.blood) exercises eight linked rails. Read `cases[77].path_contact`. CLI, MCP and archive readback must agree on 40 layers and 45,456 moves. The wall warning should lead to part 6, layer 21, deposit 485 above a step from 8.388 to 4.393 mm. The case checks both the longest isolated span and the total against the original implementation.

Use the [comparison runner](review_benchmark.blood) with two local release executables and the same X1C profiles. From the repository root set `old` to the absolute path of the baseline executable. Build 326 used Build 325 as its baseline. The following commands generate the two public plates and run two cycles per plate.

```sh
export BLOOD_THREADS=4
dir=$(mktemp -d)
new="$PWD/build/engineering-slicer"
"$old" export examples/bolt-rail.obj --machine x1c --plate supertack --orientation z \
  --limit-flow true --limit-wipes true --copies 8 --walls 6 --density 0.21 -o "$dir/rails.3mf"
"$old" export examples/counterbore.obj --machine x1c --plate supertack --orientation z \
  --limit-flow true --limit-wipes true --copies 44 --walls 4 -o "$dir/copies.3mf"
for plate in rails copies
do
  build/everyday-acceptance --compare-review "$old" "$new" "$dir/$plate.3mf" 2
done
```

One cycle starts a fresh process for baseline, candidate, candidate and baseline in order. Choose 1–25 cycles. The timer covers `check-project`, excluding process launch and the runner's comparison. The runner requires exact replay, checks the original input at the end and compares every report field except the top-level duration. A different result invalidates the speedup. The report includes input and program hashes, sample order, median and nearest-rank p95. With four samples per build the p95 is just the maximum. A blocked review stays blocked even if replay is exact.

### Interrupt a slice and inspect recovery

The [process interruption check](../../recovery_interruption_checks.blood) runs separately from the 110 cases. From the source root with local X1C profiles configured, build the current executable first.

```sh
blood build --release --frozen -o build/engineering-slicer
ENGINEERING_SLICER_TEST_EXECUTABLE="$PWD/build/engineering-slicer" \
BLOOD_NO_VERDICT_CACHE=1 BLOOD_THREADS=4 blood test --engine native --frozen \
  --show-output --timeout 360 -k 'recovery preview'
```

Require the line beginning `Recovered after running` in the output. Without both the test executable and `ENGINEERING_SLICER_X1C_PROFILES`, the process check returns early. The [UI checks](../../recovery_preview_checks.blood) use memory-backed windows at two sizes.

The test makes an isolated home and starts an app process there. The two-plate workspace has linked rails with a seven-field group and eight posts. The test changes the posts to four walls, then five, undoes once and waits for recovery protection. It aborts only its own process after the worker reports a running stage. A second headless process in the same home must find the intact copy and refuse remote inspection, restore, delete and slicing. The test reopens that same checkpoint in the native test scene to exercise the local decision. Redo must recover five walls, Undo must return to four. Saving to a new workspace must preserve the original bytes. Compare the rail program with the original and the post program with a separate four-wall editable project.

### Close during work

Use Build 344 or later for [these six checks](../../desktop_close_checks.blood). Run them separately from the 96 workflows, with the same X1C profiles and executable as above.

```sh
ENGINEERING_SLICER_TEST_EXECUTABLE="$PWD/build/engineering-slicer" \
BLOOD_NO_VERDICT_CACHE=1 BLOOD_THREADS=4 blood test --engine native --frozen \
  --show-output --timeout 360 -k 'desktop close'
```

Require six lines beginning `Closed` and three beginning `Restarted`. The process test returns early without both the executable and profiles. The first set runs the desktop event loop with in-memory file decisions and an isolated socket. It queues local close input with a worker outstanding, checks the saved or original bytes, and reopens the file in a fresh document. The worker may already have finished computing. Separate tests deliberately hold a completed result through a close prompt and check cancellation, Pause, stale targets and keyboard input at 1120 and 1440 pt.

The second set interrupts separate headless children during Compare process, Check project and Slice all. Require a running stage after preparation. Relaunch in each temporary home, check the on-disk copy and restore it through local commands in a test scene. Check the two plates, Undo, Redo and absence of inherited approval. Slice and check the restored eight-post plate. All three program hashes must match. This procedure exercises abrupt process exit separately from orderly close. It does not simulate a macOS Quit event.

### Interrupt a recovery write

The [staging checks](../../recovery_staging_checks.blood) use the same isolated setup as the slice interruption test, plus a large generated housing. Build the current app and the everyday runner as described above. Set the profile directory and run from the checkout.

```sh
build/everyday-acceptance --history-obj > build/recovery-housing.obj
ENGINEERING_SLICER_TEST_EXECUTABLE="$PWD/build/engineering-slicer" \
ENGINEERING_SLICER_HISTORY_OBJ="$PWD/build/recovery-housing.obj" \
BLOOD_NO_VERDICT_CACHE=1 BLOOD_THREADS=4 blood test --engine native --frozen \
  --show-output --timeout 360 -k 'recovery staging'
```

Require the `Recovery write interrupted` line. The real process case returns early without all three environment settings. The four-plate fixture contains a linked rail pair, two posts and two plates of linked housing geometry. The test waits for the four-wall checkpoint to finish, sets five walls, observes a temporary file belonging to its child and terminates that child before publication. It records the staged length and whether the trailer was present. The verified file must stay byte-identical. On relaunch, the pending window must report the interruption and remove the orphan. Restore must reproduce the earlier input digest and linked geometry while leaving the original workspace unchanged.

Other checks use a private home and memory-backed UI to revisit the deferred copy with unsaved work, cancel deletion, return to the current document and save before restoring. A second path confirms discard, then verifies recovery resumes on the current edit.

### Check failure reporting

Use an empty absolute directory for `ENGINEERING_SLICER_X1C_PROFILES` on a single `--headless` invocation. Expect exit 2 and 90 unavailable cases. For a separate negative test, copy the examples directory and `validation/everyday218/open-pyramid.obj` into an empty scratch directory, keeping the same relative paths. Replace only the scratch copy of `bolt-rail.obj` with one vertex and a face referring to three vertices. Run the CLI-only runner from that scratch directory with absolute paths to both executables and the usual templates. Expect exit 1, six failed cases, 50 passing cases and 34 skipped live cases. None of the six failures should carry an archive digest.

## Check lift clearance

[Case 64](lifts.blood) places two coupon ends on the rear limit and a third coupon between them. The first motion check should reject a lift near printer Y247.839. The plate model ends at Y249, which is printer Y247 after the frame offset.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
setup='[{"action":"transform","value":"rotate=270,x=58,y=209"},{"action":"select","value":"3"},{"action":"transform","value":"rotate=270,x=198,y=209"},{"action":"select","value":"2"},{"action":"transform","value":"rotate=90,x=128,y=128"},{"action":"group-objects","value":"1,3:Ends"}]'
"$app" export examples/coupon.stl --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --copies 3 --plate-actions "$setup" -o "$out/rear.3mf"
"$app" plan "$out/rear.3mf" | jq '.clearance'
if "$app" check-project "$out/rear.3mf" --plate supertack > "$out/held.json"
then
    echo "Unexpected motion approval"
    exit 1
else
    test "$?" = 1 || exit 1
fi
jq -e '.stage=="motion" and .nozzle_block.layer==40 and .nozzle_block.after==1422 and .review.findings[0].id=="nozzle-nearest" and .checked_export_available==false' "$out/held.json"
"$app" export "$out/rear.3mf" --plate-actions '[{"action":"shift-lifts"}]' -o "$out/moved.3mf"
"$app" check-project "$out/moved.3mf" --plate supertack
"$app" assemble-workspace "$out/rear.3mf" --add "$out/moved.3mf" --active-plate 2 -o "$out/pair.esplates"
if "$app" check-workspace "$out/pair.esplates" > "$out/both.json"
then
    exit 1
else
    test "$?" = 1 || exit 1
fi
jq -e '.failed==1 and .checked==1 and .plates[0].issues[0].id=="nozzle-nearest" and .plates[1].export_available' "$out/both.json"
"$app" check-workspace "$out/pair.esplates" --plates 2
```

Expect `inside` and `lift.attention` on the first plan. The CLI and MCP project checks should both identify the back limit at −0.839 mm on a G3 lift. The headless scene selects the review finding, checks that it cannot be reused with a stale revision and returns to Prepare before moving the parts. After the move, centers should be (58, 206.5), (128, 125.5) and (198, 206.5) mm. The linked copies retain their rotations and the two ends stay grouped. Inspect `cases[63].lifts` for the checked program and archive hashes, CLI and MCP equality, and the isolated headless scene's replay and undo check.

### Verify individual triangle paint

[Case 71](brush.blood) also paints just one triangle at a time. These are offline inspection examples. The half-ledge projects deliberately leave part of the overhang unsupported.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
for face in 13 14 13,14
do
  "$app" export examples/ledge.obj --machine x1c --orientation z --plate supertack \
    --limit-flow true --limit-wipes true --support \
    --support-paint "1:manual;1:enforce@$face" -o "$out/ledge-$face.3mf"
  "$app" check-project "$out/ledge-$face.3mf" --plate supertack
done
"$app" export examples/Post.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --seam-paint '1:prefer@5' -o "$out/post.3mf"
"$app" check-project "$out/post.3mf" --plate supertack
```

Read `cases[70].brush`. The checker tests both endpoints of every depositing support line against the diagonal joining (115, 114) and (151, 138) mm. Triangle 13 has 3,653 moves above it and triangle 14 has 3,654 below it. Either stroke must undo cleanly in the isolated shared document. For the Post, painting only triangle 5 gives 14 front-left and 386 front-right outside wall starts. Filling the connected face gives 400 front-left starts. The CLI and offline MCP exports must match byte for byte.
