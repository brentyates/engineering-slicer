# Everyday X1C acceptance

Run from the source root with Blood 0.0.28, a compiled Engineering Slicer and the matching local Studio profiles described in the [Mac setup](../../START.md).

```sh
mkdir -p build
(cd validation/everyday218 && blood build --release --frozen -o ../../build/everyday-acceptance)
BLOOD_THREADS=4 build/everyday-acceptance "$PWD/build/engineering-slicer"
```

The runner reports one JSON record. Per-case elapsed time includes launching the slicer commands, transient file I/O and checking the results. The run includes the explicit support-matrix row in the report, plus five public fixtures.

| Case | Pass condition |
|---|---|
| X1C preflight | The app's own preflight succeeds with the installed templates. |
| Rail | Compare four cut poses, check the 3.8 mm and 4.2 mm split and isolated-wall improvement, then save and independently read back the selected program. |
| Tapered wedge | Check and package commands both report a narrow-tip hold. No checked printer archive is written. |
| Mixed plate | Fixed brim and skirts clear the X1C boundaries for the rail, post and coupon. The saved program passes exact replay and archive readback. |
| Curved housing | Reopen the 3,584-triangle housing. Check 320 layers, fitted arcs within 0.012 mm, wall seams and absence of support. Match the estimated arc count to the checked program and archive. |
| Supported ledge | Reopen the 36 × 24 mm overhang with support enabled. Check bridge paths and 159 support layers below the 32 mm underside. At Z 31.8 mm the support must lie within 0.20 mm of the prior support centerlines to within 0.01 mm of sampled length. |

The runner writes editable projects and checked archives only in a private temporary directory and removes them after the run. It records program and archive digests where available. A held program digest identifies the rejected candidate. The default run uses only the offline CLI.

Exit 0 indicates every executed check passed and required prerequisites were available. Exit 1 indicates a failed check. Exit 2 indicates setup or required templates are unavailable, or the invocation is invalid. The JSON counts executed cases as passed plus failed. Missing templates leave the dependent cases unavailable. This run covers one support-matrix row and does not qualify hardware.

The housing and ledge also undergo independent X1C archive inspection. The inspected program digest, layer and move counts, height and motion must match the checked project. Read `replay` for isolated walls and `audit.support_miss_mm` for the sampled support length more than 0.40 mm from prior support paths across all paired layers. A passing ledge case can still have a wall warning at layer 161 or support gaps nearer the bed. These checks leave physical backing, adhesion and support removal unverified.

## Reproduce the curved housing

The Blood generator revolves a section of a sensor housing with a flanged base, a cable opening, a tapered shoulder and a raised lip. To try it in the app, use a fresh output directory from the source root.

```sh
out=$(mktemp -d)
build/everyday-acceptance --housing-obj > "$out/housing.obj"
build/engineering-slicer export "$out/housing.obj" --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true -o "$out/housing.3mf"
build/engineering-slicer check-project "$out/housing.3mf" --plate supertack
build/engineering-slicer studio "$out/housing.3mf"
```

## Native interruption

On a logged-in Mac, opt in to opening an isolated native window with the compiled slicer from Build 226 or later.

```sh
BLOOD_THREADS=4 build/everyday-acceptance --native "$PWD/build/engineering-slicer"
```

The runner launches a 24-copy rail plate with its own temporary home and verifies the private socket's peer PID before sending live commands. It orbits during the first slice and cancels it, changes wall count during the second, verifies rejection of an edit from the old revision, and checks that zooming during the third slice survives installation of the edited preview. The report includes terminal job IDs, worker elapsed times and input digests. Cleanup terminates and reaps only the spawned child. Ordinary runs list this scenario as skipped.

After that preview is installed, the runner orbits and cancels a background project check. It starts a second check, returns to Prepare, and changes the wall count. The cancelled and superseded checks must leave no approval or file receipt. The runner then slices the new input and waits for a fresh project check to grant checked-export approval and report its program digest. During the motion replay stage it measures the time for a live zoom request and verifies the new zoom survives completion. The runner independently creates the edited 24-part project with the CLI and requires matching program digests, exact replay and the same export decision. No printer archive is saved during the native scenario.

The reviewed preview must accept `layer-view` with `range=5,10` in one window revision. The runner selects move 2, steps back and forward, then inspects the inclusive range and the extrusion's part and feature. Moving only the lower boundary to layer 6 must keep the move selected. Moving the upper boundary to layer 11 must clear the marker. Each step must preserve the document target, content revision, undo and redo counts, unsaved state, checked job, input and program digests, and export approval. See `native.check.preview` for the inspected layer and move details and final revision.
