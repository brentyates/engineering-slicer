# Everyday X1C acceptance

Run from the source root with Blood 0.0.28, a compiled Engineering Slicer and the matching local Studio profiles described in the [Mac setup](../../START.md).

```sh
mkdir -p build
(cd validation/everyday218 && blood build --release --frozen -o ../../build/everyday-acceptance)
BLOOD_THREADS=4 build/everyday-acceptance "$PWD/build/engineering-slicer"
```

The runner reports one JSON record. Per-case elapsed time includes launching the slicer commands, transient file I/O and checking the results. The run includes the explicit support-matrix row in the report, plus three public fixtures.

| Case | Pass condition |
|---|---|
| X1C preflight | The app's own preflight succeeds with the installed templates. |
| Rail | Compare four cut poses, check the 3.8 mm and 4.2 mm split and isolated-wall improvement, then save and independently read back the selected program. |
| Tapered wedge | Check and package commands both report a narrow-tip hold. No checked printer archive is written. |
| Mixed plate | Fixed brim and skirts clear the X1C boundaries for the rail, post and coupon. The saved program passes exact replay and archive readback. |

The runner writes editable projects and checked archives only in a private temporary directory and removes them after the run. It records program and archive digests where available. A held program digest identifies the rejected candidate. The run is offline.

Exit 0 indicates every executed check passed and required prerequisites were available. Exit 1 indicates a failed check. Exit 2 indicates setup or required templates are unavailable, or the invocation is invalid. The JSON counts executed cases as passed plus failed. Missing templates leave the dependent cases unavailable. The runner reports the native interruption scenario as skipped since that check requires exercising cancellation and stale completions in an isolated window. This run covers one support-matrix row and does not qualify hardware.
