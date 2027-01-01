# Compare a process preset across native, CLI and MCP

Use a release build with [local Studio resources](../../START.md). Open the Y-up Post on a standard single-spool X1C 0.4 mm, Generic PLA, SuperTack plate. Enable both motion limits. Choose **Process → Global → Presets → Open preset…** and select [Post shells](../../examples/Post-shells.esprocess). Apply both changes. A 0.20 mm layer schedule reaches the top and bottom minimums in seven and five layers. The [native test](../../preset_review_checks.blood) also replaces the preset on disk after review, applies the captured values through the live action, checks the result and undoes the edit.

## Replay

Run from the source root with jq and a fresh directory. No printer connection is required.

```sh
set -e
app="$PWD/build/engineering-slicer"
dir="$(mktemp -d)"
cp examples/Post.obj "$dir/"
preset=examples/Post-shells.esprocess
"$app" export examples/Post.obj --orientation y --machine x1c --plate supertack \
  --limit-flow true --limit-wipes true --process-preset "$preset" -o "$dir/cli.3mf"
jq -cn --slurpfile p "$preset" '{
  jsonrpc:"2.0",id:1,method:"tools/call",params:{name:"export",arguments:{
  model:"Post.obj",machine:"x1c",orientation:"y",plate:"supertack",
  process_preset:$p[0],limit_flow:true,limit_wipes:true,output:"mcp.3mf"}}}' |
  "$app" mcp --root "$dir" | jq -e '.result.isError == false'
cmp "$dir/cli.3mf" "$dir/mcp.3mf"
"$app" check-project "$dir/mcp.3mf" --plate supertack |
  jq -e 'select(.passed and .checked_export_available) | [.program_sha256,.handoff]'
```

The Post check produced `64D349D66899B0A222E7F3B2695DA761E0B4AF7C515B6D7DE3C01E4BB1121556`, 80 layers, 9.63 g and 1,444 s. Undo restored `1E7C4396FB0C6248A5694040C8F3420A934750AF30538191A3BDFD57D685D02E`. These match Engineering Slicer controls. The [separate Studio comparison](../handoff286/README.md) still differs.

For a second case replace Post.obj with bolt-rail.obj in all three places, change the orientation to z, add `--copies 2 --overrides '[{"part":2,"walls":4,"density":0.325}]'` on the CLI and add `copies:2,overrides:[{part:2,walls:4,density:0.325}]` to the MCP arguments. Use a new directory. Both cases also matched direct export with `--top-thickness 1.21 --bottom-thickness 0.81` in place of the preset. The rail program was `87E4D550569FE91702FF8796E1F8B1F56413EC1E9FF83E6667AB929E47254C31` with an isolated wall warning on layer 21, move 153. Review that location before considering any physical test.

## Scope and compatibility

The portable JSON envelope has version 1, target `x1c-0.4-single` and one record numbered 1. The number is internal to this file. Opening it cannot overwrite the local slot. New files use record schema 6. The [decoder tests](../../portable_recipe_checks.blood) cover schemas 1 through 6, duplicate fields, unknown keys, malformed names, size limits and symlinks. The file is limited to 8 KiB. Missing early support fields use their historical defaults. Absent direction, wall order or shell minimums retain the destination value. Applying stores resolved values in the project.

For STL and OBJ input use `--process-preset` on studio, plan, estimate, prepare-project, orient, benchmark, slice, package or export. Offline MCP takes an inline JSON object on the same tools except studio, using the name `prepare_project`. Keep the plate, orientation and motion limits explicit. Omit separate settings owned by the preset. The [option tests](../../portable_options_checks.blood) cover ambiguous requests and preservation through export and reopen. For an existing editable project use the native comparison. Full material, machine, experimental and multicolor profiles are outside this format.
