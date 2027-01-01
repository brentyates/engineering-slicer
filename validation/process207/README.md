# Per-object process and material use

Build 207, Apple Silicon, X1 Carbon 0.4 mm, Cool Plate SuperTack, Generic PLA and Z up. The example uses two copies of the [bolt rail](../../examples/bolt-rail.obj) in the [fixed positions from Build 206](../plate206/README.md). The second rail uses four wall loops and 32.5% infill. The first continues to use the plate defaults of two loops and 15%.

| Instance | Control model PLA | Edited model PLA | Edited wall volume | Edited sparse fill |
|---|---:|---:|---:|---:|
| Rail 1 | 4.00 g | 4.00 g | 1273.18 mm³ | 654.61 mm³ |
| Rail 2 | 4.00 g | 5.80 g | 2633.62 mm³ | 1043.33 mm³ |

The model estimate uses 1.24 g/cm³. The emitter sums path length times cross section before G-code rounding, by instance number even when the print order reverses. Wall and sparse volumes are included in model volume. Support and bed adhesion are attributed separately. Startup, purge and tower paths are excluded. These numbers predict neither strength nor actual spool consumption. Both programs retained an isolated-wall warning on layer 21.

## Reproduce with the CLI

Run from the checkout with installed templates and the [Mac build](../../START.md). Use a fresh output directory. Remove the overrides argument on both commands for the control. Use the corresponding control digest from [the results](results.json) when packaging it.

```sh
app="$PWD/build/engineering-slicer"
out="$(mktemp -d)"
edits='[{"part":1,"rotate":0,"scale":1,"x":-41.75,"y":-22.25},{"part":2,"rotate":0,"scale":1,"x":30.25,"y":5.75}]'
overrides='[{"part":2,"walls":4,"density":0.325}]'
"$app" plan examples/bolt-rail.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --copies 2 --edits "$edits" --overrides "$overrides" --measure-paths true > "$out/plan.json"
"$app" export examples/bolt-rail.obj --orientation z --plate supertack --limit-flow true --limit-wipes true --copies 2 --edits "$edits" --overrides "$overrides" -o "$out/rails.3mf"
"$app" package-checked "$out/rails.3mf" --plate supertack --expect-sha256 8F40F4DD5D5BF1D93975C20A0D56719F0F1D56E2D52FE5617F5CEE7AAF62E129 -o "$out/rails.gcode.3mf"
```

In the plan JSON, verify `stats.paths_measured` before reading `stats.objects`. For a headless MCP plan, use the same overrides array and `measure_paths: true`. Headless density is a fraction while the live infill value is a percentage.

## Verify the live document

Open the control project. Use **Objects** to select rail 2, then **Edit part**. Enter 4 loops and 32.5% infill and apply once. Slice and check the plate. **Show infill** centers rail 2 on layer 24. Selecting rail 1 moves the focused view to that rail. Its settings and material use should match the control.

The equivalent [live MCP](../../LIVE.md) batch has five steps. Use the actual current revision from the window.

```json
{"revision":1,"steps":[{"action":"select","value":"2"},{"action":"object-process","value":"walls=4,infill=32.5"},{"action":"slice"},{"action":"check-project"},{"action":"show-infill"}]}
```

The manual and live edits reproduced the headless program digest. Switching the focused selection left the layer and undo count unchanged. Undo followed by slicing and checking reproduced the control program. All ten repeated archives matched their respective reference bytes locally. This exercise tests Engineering Slicer replay. Studio comparisons are recorded independently for the control.
