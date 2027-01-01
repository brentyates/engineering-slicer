# A tilted rail in Prepare

Start with the 54 × 18 × 8 mm bolt rail in Z-up orientation, SuperTack, Generic PLA and the 0.4 mm X1C. Enable flow and wipe limits for this run.

```sh
app="$PWD/build/engineering-slicer"
out=$(mktemp -d)
first='[{"action":"rotate-part","value":"x,17.5"}]'
"$app" plan examples/bolt-rail.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --plate-actions "$first" --face-choices 1 > "$out/tilted.json"
jq '.face_review.choices' "$out/tilted.json"
steps='[{"action":"rotate-part","value":"x,17.5"},{"action":"lay-flat","value":"769"},{"action":"rotate-part","value":"z,-22.5"}]'
"$app" export examples/bolt-rail.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --plate-actions "$steps" -o "$out/angled.3mf"
"$app" check-project "$out/angled.3mf" --plate supertack > "$out/check.json"
hash=$(jq -er 'select(.passed and .checked_export_available) | .program_sha256' "$out/check.json")
"$app" package-checked "$out/angled.3mf" --plate supertack --expect-sha256 "$hash" -o "$out/angled.gcode.3mf"
```

Face 769 represents a sloping 432 mm² side after the initial tilt. Lay it flat to obtain 54 × 8 × 18 mm. The final turn gives a footprint of approximately 52.951 × 28.056 mm centered at (128, 128). The plate contains 90 layers, 6,201 deposits and an isolated wall warning on layer 25.

For the window, launch `studio examples/bolt-rail.obj --orientation z --plate supertack --limit-flow true --limit-wipes true`. Use the same actions with the latest live revisions. After rotating around X, call `list-faces` and `highlight-face` with 769 to preview the side before committing. Slice and check the result. For headless MCP, use `plan` with the same model and settings, `plate_actions` as an array and `compare_heights: true`. The 0.20 mm row, checked CLI export and live project check returned the same program hash.

## Independent Studio comparison

Follow the [fixed-placement capture procedure](../height212/README.md) from the Studio invocation onward. Use the default [resolver](../studio203/README.md) without a third argument to select 0.20 mm Standard. Use `angled.3mf` and `angled.gcode.3mf` as the project and candidate in place of the two rail names. Leave orientation and arrangement off. The captures used Studio 02.08.02.61.

| Measurement | Engineering Slicer | Studio runs 1, 2 and 3 |
|---|---:|---:|
| Program bytes | 507,887 | 503,034 |
| Layers | 90 | 90 |
| Top Z in mm | 18.0 | 18.0 |
| Wall length in mm | 23,086.148 | 23,108.294 |
| Isolated wall length in mm | 39.439 | 30.595 |
| Program SHA-256 | `AC8B0CE065667A861E0C9F97AD172E62DD9A078599C13B177D07008DD4E4F067` | `A93B624E57D374C2AD0326C5AB2F9F92F0FA3CA738482BC13EA661483125CF04` |

The three Studio programs were identical to each other. All three independent comparisons differed at byte 24, instruction 1 and the first extrusion on layer 1. Zero complete layer blocks or instruction layers matched. Wall planes aligned, with no placement warning and zero measured extent change. Engineering Slicer added two isolated-wall warnings. This part needs review. No physical print was performed.
