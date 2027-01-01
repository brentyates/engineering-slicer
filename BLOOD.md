# Evaluating Blood on Apple Silicon

Engineering Slicer has two goals. Develop a useful X1 Carbon slicer and evaluate how well AI agents can maintain a complex, performance-critical product written in Blood. This record describes an early experimental build.

## Build 209 development batch

Three parallel coding agents handled placement, visibility and preset storage. Shared document commands and integration were developed alongside them. The integration run caught a collision when duplicating a part after deletion. Duplicate now recomputes automatic placement. Clone retains existing centers. No overall speedup has been established from one batch.

On the same M4 Max with Blood 0.0.28, installed Studio profiles, local kit and fascia enabled, 836 native cases passed in 33.278 s. A new dense-grid regression was refused by the compiler because the test passed ownership to a read-only parameter. After correcting that call, the single test passed in 6.297 s. It saved and reloaded 44 instances with 2 mm gaps and checked every center. Both timings include compilation.

The [six-rail steps](LIVE.md#replay-plate-edits-offline) produced identical placement records through export and headless MCP plan. Checking the reopened editable project matched the live window's X1C program, SHA-256 `C9C33D65548AECDA1FE5767C764B959674FBEF0DB44D4632C8C89FDD0C1DF6BC`. The program contains 44 layers, 41,971 deposits and 4,847 arcs. Live visibility isolated 24 infill moves on part 5 out of 592 deposits on layer 26. Isolated wall paths remain on layer 23. This is an internal replay comparison. No physical validation or Studio equality is implied.

## Build 208

On the same M4 Max and Blood 0.0.28 toolchain, a four-job incremental release build after adjusting the preview layout took 4.175 s. The native suite with four workers, installed Studio profiles, the private fixture kit and the fascia model ran 827 tests in 30.119 s with verdict caching off and no failures. Timing includes compilation and is a single observation. The private files are excluded from the public repository. Use the commands below for a local run.

[Move-by-move validation](validation/preview208/README.md) checked all 10,698 rail deposits against the packaged program. Reusing the emitter's stroke counter adds one count per layer. The cursor stores array offsets without copying the path geometry. Seeking scans from the start of the layer, so seek cost can still grow with move count. Interactive frame times have not been measured.

A separate 614-layer local part reproduced the previous program digest. On layer 563 the agent navigated from the first support move through move 612 to the last sparse infill at move 1,224. A request for 1,225 was refused without a revision change. Returning to the edge warning restored the full layer. The warning remains unresolved.

## Build 207

The test machine was an Apple M4 Max with 128 GiB RAM on arm64 macOS 27.2. The compiler was Blood 0.0.28, with the packages pinned in [package.lock](package.lock). Installed Studio 02.08.02.61 supplied local profile resources. The main checkout's incremental release build took 12.451 s with four compiler jobs. Compilation costs are separate from the following slicer measurements.

[Two-rail experiment](validation/process207/README.md) with four worker threads, five checked exports per case, alternating control and edited plates in fresh processes. Use `elapsed_ms` from `package-checked`. Median elapsed time was **73.18 ms** for the control and **107.44 ms** for the edited plate. [All samples and output hashes](validation/process207/results.json) are included. These are warm-machine observations. They do not establish a speed advantage over another slicer.

The native suite ran 825 tests without reported failures in 25.791 s with the local fixture kit, X1C profiles and fascia mesh enabled. An independent offline kit ran 31 checks in 2.574 s and 12 filesystem steps in 0.939 s. Private fixtures and prior project archives are excluded. Some tests return early when a fixture or external profile is absent, so the count alone cannot show how much was exercised.

## Reproduce

After fetching dependencies, run the following from the checkout on Apple Silicon. Use the profile variable documented in [the quick start](README.md) when available.

```sh
export BLOOD_THREADS=4 BLOOD_JOBS=4
time blood build --release --frozen -o build/engineering-slicer
time BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --show-output --frozen --timeout 360
```

Follow the [two-rail procedure](validation/process207/README.md) with fresh output paths. Report the machine, compiler, worker counts, input versions and complete hashes. Distinguish a clean build, a cached build and slicing time. Keep installed Studio comparisons independent of replay against a local digest.

## Development findings

* The same document code handles manual edits and agent edits. Native field drafts prevent an agent from applying a conflicting edit. One application of both part settings creates one undo step.
* The first manual trial exposed stale camera focus after switching parts. The signed build was retested through live MCP. A regression test now checks projected centers on both instances.
* Summing the extrusion volume while emitting each layer provided material estimates by part even as order reversed. The control and edited runs produced identical measurements for rail 1. This avoids a second pass through the geometry.
* The native tests, local execution and archive readback support further engineering work in Blood. They do not demonstrate hardware reliability, long-session stability, feature parity, physical strength or multicolor readiness.
