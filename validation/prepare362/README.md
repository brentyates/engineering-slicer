# Prepare rendering on Apple Silicon

On an 81,620-triangle housing with eight workers, the median time to draw an orbit frame fell from 131 to 26 ms. A full frame with the seam brush ready fell from 476 to 61 ms. The [Blood test](../../prepare_timing_checks.blood) stops at the RGBA buffer. Upload, display, input dispatch and any wait for the UI thread fall outside these times.

## Warm frame times in milliseconds

The columns show the median, 95th percentile and maximum of 25 samples. The first frame of each scenario warms up the renderer and is discarded. The 95th percentile is the 24th sorted sample. Results are from a single series per build and worker count on an Apple M4 Max on AC power, macOS 27.2 (26B123), Blood 0.0.28 native tests. The worker count is the Blood pool width. Build 361 drew these frames serially at every width.

| Model and action | Workers | Build 361 median / p95 / max | Build 362 median / p95 / max |
|---|---:|---:|---:|
| Rail orbit | 1 | 16.5 / 17.3 / 19.2 | 13.9 / 15.4 / 17.2 |
| Rail orbit | 4 | 16.4 / 17.4 / 19.5 | 9.1 / 10.8 / 12.0 |
| Rail orbit | 8 | 16.5 / 17.2 / 19.1 | 7.8 / 9.2 / 10.3 |
| Rail brush | 1 | 66.9 / 71.0 / 72.2 | 49.3 / 52.3 / 53.5 |
| Rail brush | 4 | 65.3 / 70.2 / 70.6 | 38.6 / 39.4 / 39.5 |
| Rail brush | 8 | 66.6 / 70.6 / 72.9 | 32.3 / 33.4 / 33.7 |
| Housing orbit | 1 | 130.1 / 142.3 / 142.9 | 55.5 / 69.1 / 69.7 |
| Housing orbit | 4 | 130.8 / 142.9 / 144.6 | 32.0 / 35.6 / 36.2 |
| Housing orbit | 8 | 130.7 / 142.5 / 146.1 | 26.4 / 28.3 / 28.7 |
| Housing brush | 1 | 459.8 / 545.8 / 549.2 | 133.4 / 166.1 / 168.3 |
| Housing brush | 4 | 465.6 / 549.1 / 551.3 | 75.9 / 84.5 / 86.1 |
| Housing brush | 8 | 476.3 / 563.2 / 583.5 | 60.5 / 65.4 / 65.7 |

[Raw samples](timings.json) include conversion time in each total and report it separately in `rgba_ms`. The housing met the 33 ms p95 budget for CPU orbit rendering only at eight workers. The full brush redraw exceeded it on both models at every width. [K4](../../ROADMAP.md) remains open. We still need input and display measurements under concurrent slicing and agent activity.

## Reproduce without a window

Use the [pinned toolchain and X1C profiles](../../README.md#start-on-apple-silicon) from the repository root. These commands generate the housing and check each image and brush map against the [Build 361 reference](control.txt). The test skips the measurement loop unless the sample count is set.

```sh
set -e
mkdir -p build
(cd validation/everyday218 && blood build --release --frozen -o ../../build/everyday-acceptance)
build/everyday-acceptance --history-obj > build/housing.obj
export ENGINEERING_SLICER_HISTORY_OBJ="$PWD/build/housing.obj"
export ENGINEERING_SLICER_FRAME_CONTROL="$PWD/validation/prepare362/control.txt"
export ENGINEERING_SLICER_FRAME_SAMPLES=25 BLOOD_NO_VERDICT_CACHE=1 BLOOD_JOBS=4
for workers in 4 1 8
do
  BLOOD_THREADS="$workers" blood test --engine native --frozen --show-output --timeout 360 -k 'prepare frame timings'
done
```

To time the control again, extract [Build 361](https://github.com/brentyates/engineering-slicer/tree/8f785191edcfa3730d852f7a41443da633b221d1) into a separate directory. Copy only `prepare_timing_checks.blood` into its root, keep the two absolute paths above and repeat the loop from there. To try other sample counts, unset `ENGINEERING_SLICER_FRAME_CONTROL` and choose 1 through 100. The stored reference expects 25.

## What the test draws

Each fresh process opens the 2,176-triangle rail and the generated housing with Z orientation and SuperTack. Orbit uses 720 × 540 pixels. The full 1440 × 1080 view uses a radius-10 Prefer seam brush. Each sample advances the revision to force a redraw, including rebuilding the visible triangle IDs for a settled brush view. Camera yaw starts at 0.15 radians and increases by 0.05 per frame. Tilt starts at 0.41 and increases by 0.013. Every fifth brush view starting with the first uses the front preset. A cached drag uses a different path.

SHA-256 comparisons run outside the timer. Each Build 362 run matched the four-worker Build 361 reference for all 100 RGBA images and 50 ID maps, with each ID encoded as four big-endian bytes. [Separate checks](../../prepare_models_checks.blood) compare depth, tie order, stripes, linked parts, hidden copies and transform drafts. This exercise measures Prepare. It leaves toolpath Preview, print quality, peak memory and live interaction unmeasured.
