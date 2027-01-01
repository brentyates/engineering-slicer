# Measure deposited planes

This standalone Blood 0.0.28 tool reads local, single-spool X1C G-code exported by Bambu Studio or Engineering Slicer. It never sends printer commands.

From this folder, put the pinned compiler on PATH. Build outside the checkout and run the synthetic tests and comparison.

```sh
blood test
out=$(mktemp -d)
blood build --release -o "$out/tips"
"$out/tips" studio.gcode candidate.gcode
"$out/tips" --planes studio.gcode candidate.gcode
```

For a sliced 3MF, extract the intended plate first, for example with `unzip -p plate.gcode.3mf Metadata/plate_1.gcode > "$out/candidate.gcode"`. Keep local inputs and reports outside the repository.

Each input produces one JSON line in argument order. Compare `header_z_mm` to `model_z_mm` and `support_z_mm`. A positive `header_minus_model_mm` means the advertised height exceeds the highest model deposit. A body-only Engineering Slicer file lacks the header and reports `has_header=false`. The header layer count, the progress denominator (`scheduled_layers`, zero when absent), and the number of change markers are separate observations. A model plane may also carry support. Use `--planes` for the sorted model and support heights in mm.

The scanner tracks modal XYZ and extrusion between the first layer change and machine shutdown. It measures net positive extrusion on XY moves and arcs, accounts for retract recovery, and excludes setup, custom moves, brim and skirt. It groups commanded Z to 0.001 mm. Support includes interface and transition paths. Review nonzero `other_moves` for unrecognized features and `off_marker_moves` for disagreement with the layer marker. The parser expects space-delimited decimal words, planar printing and labeled features. It measures commanded motion only. It cannot determine physical tip quality or whether a part printed successfully.
