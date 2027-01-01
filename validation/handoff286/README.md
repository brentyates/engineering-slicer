# Read a sliced X1C plate offline

Use an Apple Silicon Mac with Blood 0.0.28, the [local Studio resources](../../START.md) and a built Engineering Slicer. This exercise reads and compares files without contacting a printer. Use a fresh temporary directory and keep generated settings and jobs local.

## Generate and inspect

```sh
app="$PWD/build/engineering-slicer"
trial="$(mktemp -d)"
"$app" export examples/Post.obj --machine x1c --orientation y --plate supertack \
  --top-thickness 1.21 --bottom-thickness 0.81 --limit-flow true --limit-wipes true -o "$trial/post.3mf"
(cd validation/studio203 && blood build --frozen --release -o "$trial/presets")
cd "$trial"
"$app" check-project post.3mf --plate supertack
"$app" package-checked post.3mf --plate supertack \
  --expect-sha256 64D349D66899B0A222E7F3B2695DA761E0B4AF7C515B6D7DE3C01E4BB1121556 -o post.gcode.3mf
"$app" inspect post.gcode.3mf --handoff true
```

Read the check before using the expected digest. The recorded Post has 80 layers, 7,822 deposits, one object, no support, 9.63 g and a 1,444 s estimate. The single-spool device view should identify BL-P001, 0.4 mm, SuperTack and Generic PLA. An offline MCP inspect with `handoff` enabled returned the same summary and G-code digest. Verify copy compares the full archive. The same geometry can give identical thumbnails for different shell depths.

## Independent Studio captures

```sh
root=/Applications/BambuStudio.app/Contents
mkdir config
./presets "$root/Resources/profiles/BBL" config
"$root/MacOS/BambuStudio" --debug 2 --info post.gcode.3mf
for n in 1 2 3
do
  mkdir "run$n"
  "$root/MacOS/BambuStudio" --arrange 0 --orient 0 \
    --load-settings "config/machine.json;config/process.json" --load-filaments config/filament.json \
    --slice 0 --export-settings "$PWD/run$n/settings.json" --export-3mf post-reference.3mf \
    --outputdir "$PWD/run$n" post.3mf
  unzip -p "run$n/post-reference.3mf" Metadata/plate_1.gcode | cmp - "run$n/plate_1.gcode"
  "$app" verify post.gcode.3mf --reference "run$n/plate_1.gcode" > "run$n/comparison.json"
done
"$app" repeatability run1/plate_1.gcode --add run2/plate_1.gcode --add run3/plate_1.gcode
```

Run the comparisons with exit-on-error disabled. Each verify returned 1 for a strict difference. Studio uses its own Standard process and does not import our custom shell minima. The [local preset resolver](../studio203/README.md) omits M1006 lines. Keep the two processes and their results separate.

| Observed with Studio 02.08.02.61 | Result |
|---|---|
| Input editable project SHA-256 | `0975C5625621D37C01F7C05F0F0BA4E4DF214434A5BE1A9882CCB46E2F0B822F` |
| Resolved Studio settings SHA-256 | `ED1877803AE8FBAA5CB397F3F78DCC44730514A670B15913BBA763EA13ACAACF` |
| Studio G-code SHA-256 | `91654A76C761EBEC2EDAEA7A753E85C0AC0E7C53727C609EB4D63FEF1F16E3FF` |
| Studio repetitions | Three identical programs, three different archive digests. Each packaged program equaled its corresponding loose G-code. |
| Studio vs Engineering Slicer | Zero of three exact. The first reported difference is byte 24 on line 2. The first differing extrusion is bottom surface move 9 on layer 1. Both have 80 layers. |
| Standard Engineering Slicer control | Removing both shell minima produced `1E7C4396FB0C6248A5694040C8F3420A934750AF30538191A3BDFD57D685D02E`, also different at layer 1 move 9. |
| Studio geometry read | Both editable and sliced archives returned one manifold object, 12 facets and 20,480 mm³. Studio warned about project colors on both and on its own exported file. It also reconstructed nozzle information for our sliced file. |

A geometry read alone cannot establish toolpath recognition, transfer, authorization or printer behavior. Neither Bambu Connect nor an actual X1C was tested. For an operator review record firmware, plate, spool, object count, image, time, mass, any prompts and the saved archive digest. Stop before any physical print.

## Failure coverage

The [native file checks](../../device_file_checks.blood) alter the model identifier, part name, time, instance ID, filament assignment, thumbnail and G-code link while preserving G-code and its checksum. Each must be rejected. Separate tests cover [package links](../../model_links_checks.blood), [slice metadata](../../slice_identity_checks.blood) and [thumbnail limits](../../handoff_image_checks.blood). These checks are specific to our output. The ordinary import path remains independent.
