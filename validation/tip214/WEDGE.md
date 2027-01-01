# A missing top section on a tapered wedge

On the [24 × 16 × 8 mm wedge](../../examples/tapered-tip.obj), the cut at 7.9 mm is only 0.30 mm wide. No Classic wall fits. Both slicers report 8.0 mm in the header and stop model extrusion at 7.8 mm. An explicit 0.25° turn about Y moves the top cut into a wider region. Both slicers then deposit at 8.0 mm. The rotated model is about 8.052 mm tall. It has an isolated wall warning. Inspect the first layer and the actual part dimensions before using this orientation.

## Repeat in the native app

```sh
build/engineering-slicer studio examples/tapered-tip.obj --orientation z --plate supertack --limit-flow true --limit-wipes true
```

Slice and check. Expect 39 deposited layers and a hold for one missing top section. Use **Inspect tip** and **Try nearby angles**. Choose **Check** for Y 0.25°. The current plate stays held. Review the candidate, then choose **Apply**, slice again and check. Expect 40 layers. Undo restores the upright wedge.

## Repeat from the CLI

```sh
app="$PWD/build/engineering-slicer"
out=$(mktemp -d)
"$app" plan examples/tapered-tip.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --angle-choices 1 > "$out/choices.json"
jq '.angle_review.candidates[0]' "$out/choices.json"
"$app" export examples/tapered-tip.obj --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true -o "$out/wedge.3mf"
"$app" check-project "$out/wedge.3mf" --plate supertack > "$out/original.json" || test "$?" = 1
jq -e '.stage=="narrow_tip" and (.checked_export_available|not)' "$out/original.json"
"$app" export "$out/wedge.3mf" --plate-actions '[{"action":"rotate-part","value":"y,0.25"}]' -o "$out/tilted.3mf"
"$app" check-project "$out/tilted.3mf" --plate supertack > "$out/trial.json"
hash=$(jq -er 'select(.passed and .checked_export_available) | .program_sha256' "$out/trial.json")
"$app" package-checked "$out/tilted.3mf" --plate supertack --expect-sha256 "$hash" -o "$out/tilted.gcode.3mf"
```

The headless MCP and CLI plans returned identical candidate lists. The checked tilted archive reproduced its program hash on readback. The upright check remains blocked.

## Independent comparison

Use the [default resolver](../studio203/README.md) for Standard, supports off. Run the [fixed placement Studio command](../height212/README.md) three times per editable input, substituting each project for the rail. Use the [plane scanner](README.md) on each exported program. For this offline measurement only, the local test harness used the CLI package path to examine the upright program separately from checked export. Keep those diagnostic files away from printers.

| Case | Header / deposited Z mm | Model layers | Program bytes | First different instruction | First different extrusion on layer 1 |
|---|---|---:|---|---:|---:|
| Upright | 8.0 / 7.8 | 39 | Engineering Slicer 256,106. Studio 143,800 each | 41 | 9 |
| Tilted | 8.0 / 8.0 | 40 | Engineering Slicer 260,518. Studio 145,657 then 145,572 twice | 59 | 1 |

All six programs from Studio 02.08.02.61 differed from Engineering Slicer at byte 24. No complete layer blocks or instruction layers matched. Hashes below identify the unmodified program streams.

| Source | SHA-256 |
|---|---|
| Engineering Slicer upright | `040FF4070A981DD2DD81EB99FA5C002A56E875E66EB5C3447E8D533621F7D733` |
| Studio upright runs 1–3 | `BAE848C89ED97C10375AC284BF605505EAF3676EA5609D9B811F0561F7CB9180` |
| Engineering Slicer tilted | `32D6CFB6CB9271F48229444B312204BD4CDB3D1DC929B4E2632722479CBA21B3` |
| Studio tilted run 1 | `486287515EA61C8CEF82D31B5813DE228A6F5AB8EF611C72D48CC1FBC97C700E` |
| Studio tilted runs 2 and 3 | `ABC0EF8929983E7B7F3449FE561F81BB9ED61371B9F16006F9EB6802EFB62F71` |
