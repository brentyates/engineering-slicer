# Compare straight and fitted Gyroid

Use a [release build](../../README.md#start-on-apple-silicon) with Blood 0.0.28, local X1C profiles, Generic PLA, Cool Plate SuperTack and a 0.4 mm nozzle. The shell example uses a new directory and creates editable plates only.

```sh
set -e
app="$PWD/build/engineering-slicer"
dir="$(mktemp -d)"
export BLOOD_THREADS=4
for variant in linear fitted fine
do
  fit=true
  tolerance=0.012
  if test "$variant" = linear; then fit=false; fi
  if test "$variant" = fine; then tolerance=0.006; fi
  set -- examples/bolt-rail.obj --machine x1c --orientation z --plate supertack \
    --pattern gyroid --density 0.15 --arc-fitting true --gyroid-arcs "$fit" \
    --arc-tolerance "$tolerance" --limit-flow true --limit-wipes true
  "$app" benchmark "$@" --runs 7 > "$dir/$variant.json"
  jq '[.median_ms,.p95_ms,.strokes,.gcode_bytes,.matched,.archive_matches]' "$dir/$variant.json"
  "$app" export "$@" -o "$dir/$variant.3mf"
  "$app" check-project "$dir/$variant.3mf" --plate supertack > "$dir/$variant-check.json"
  jq -e 'select(.passed and .exact and .replay_checked) | [.program_sha256,.gyroid_fit,.review.status]' "$dir/$variant-check.json"
done
```

Repeat with `examples/Post.obj` and `--orientation y`. A change to the shared tolerance can change the walls. To isolate the sparse change at 0.006 mm, compare against a straight run at the same tolerance as in the [motion test](../../gyroid_motion_checks.blood).

| Part | Gyroid | Deposits | Sparse arcs | G-code bytes | Archive bytes | Peak layer / move |
|---|---|---:|---:|---:|---:|---|
| Rail | Straight | 31,197 | 0 | 1,349,797 | 291,440 | — |
| Rail | 0.012 mm | 13,979 | 4,237 | 726,213 | 160,194 | 29 / 41 |
| Rail | 0.006 mm | 21,974 | 3,697 | 992,368 | 207,272 | 27 / 104 |
| Post | Straight | 104,108 | 0 | 3,530,115 | 721,796 | — |
| Post | 0.012 mm | 38,634 | 15,875 | 1,530,818 | 295,695 | 38 / 332 |
| Post | 0.006 mm | 65,618 | 14,253 | 2,321,736 | 461,280 | 60 / 532 |

The [fitter](../../gyroid_arcs.blood) retains each clipped run’s first and last lines. It considers 3–12 consecutive interior chords and minimizes an approximate word cost. A line costs two units and an arc costs three. [Sweep checks](../../arcs.blood) include every vertex and interior radial minimum. Each accepted arc changes length by at most 0.15%, with at most 0.001 mm radial mismatch at its endpoint. The [boundary check](../../gyroid_guard.blood) rejects intersections with an expanded sector around the minor arc, allowing 0.003 mm for endpoint adjustment and near tangencies.

The fit error measures radial deviation from the clipped segments. Sampling error relative to the mathematical surface, nozzle motion and deposited bead shape are separate. [Independent replay](../../gyroid_motion_checks.blood) checks the emitted rail paths on 40 layers, including complete directed arcs at three recesses and shafts. It checks continuity, travel boundaries and sparse extrusion totals within 0.2%. [Preview tests](../../gyroid_review_checks.blood) exercise selection, pause, stale revisions and both light window sizes. The rail retains an isolated inner wall warning at layer 21.

For offline MCP use `gyroid_arcs` as a boolean and `arc_tolerance` as a number. CLI and MCP exports matched byte for byte on both fitted settings and both parts. All four projects reopened exactly. Keep the [Studio controls](../gyroid288/README.md#independent-bambu-studio-controls) separate. Comparing the four fitted archives with the three existing captures per part yielded zero exact matches in twelve comparisons. The first extrusion difference occurred on layer one, before sparse infill. No physical print or transfer was attempted.
