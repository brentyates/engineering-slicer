# Build and run the Mac app

Build the command-line executable first using the [quick start](README.md). You can work directly with the executable or make a local app bundle. Run the following in the source root with a fresh build directory. The ad hoc signature is intended for your own local build.

```sh
app="build/Engineering Slicer.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp build/engineering-slicer "$app/Contents/MacOS/"
cp packaging/Info.plist "$app/Contents/"
cp packaging/EngineeringSlicer.icns examples/coupon.stl LICENSE NOTICE.md "$app/Contents/Resources/"
cp -R notices "$app/Contents/Resources/"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
"$app/Contents/MacOS/engineering-slicer" preflight
open "$app"
```

For fast iteration, run the compiled executable directly. To install a selected release in `~/Applications`, run `packaging/install-local.sh build/engineering-slicer` on your Mac. This optional step stages and signs the bundle, checks the build number and runs preflight. It backs up an older app before replacing it and uses a versioned name if the installed app is running. Repeating an installed build number leaves that copy unchanged.

From Build 219 each build has its own live socket. Run one live window per build and use the matching executable for `live` and `live-mcp`. Verify the title and the `desktop_build` value from `live status`. A terminal environment variable may be unavailable when you start the app from Finder. Launch its executable from the terminal if you need a custom Studio path.

## Start a new plate

The app starts in Prepare with an empty bed. Choose **Add models** or paste a Finder selection with ⇧⌘V. **Open sample** adds the coupon. **New** (⌘N) resets the project while keeping the AI Pause setting. For the complete automated run, follow the [headless instructions](validation/everyday218/README.md#native-review-and-interruption).

## Check two parts

Fresh STL and OBJ files launched directly in the ordinary X1C desktop default to Cool Plate SuperTack. Explicit plate and settings arguments take precedence. Opening a plain mesh from an existing window keeps its process. Saved 3MF projects restore their settings. The CLI and Studio comparison defaults are independent.

For a setup check, choose 0.16 mm in Quality and switch the build plate to Textured PEI. Verify a note recommending SuperTack or 0.20 mm. Switch back to SuperTack and check that Quality still shows 0.16 mm. Applying the complete Standard preset should instead show 0.20 mm. Check the result with Undo and Redo. Early setup notes are advisory. A project still needs slicing and replay.

Use [the rail exercise](validation/process207/README.md). Choose **Process → Global** for plate defaults. Use **Quality** for layer height, **Strength** for walls and infill, **Support** for supports and **Others** for adhesion. **Inspector** opens the preparation details. **Slicing Result** shows or hides the preview details. See the [everyday walkthrough](FAMILIARITY.md). The **Objects** panel lists individual parts. A dot marks an override. In **Edit part**, a highlighted **Plate** means the value follows the plate. Type a number to override it. **Use plate** clears both overrides. Changes invalidate the previous slice.

**Fit part** centers the selected instance. **Show infill** zooms to its busiest sparse infill layer and keeps all plate paths available. The model mass excludes bed adhesion, support, purge and startup. Wall and sparse-fill masses are subsets of the model mass.

## Inspect the result

Use **Check project** after every slice. A changed plate invalidates its previous export check. **Compare G-code** reports a byte comparison independently from **Compare wall contact**. For the latter, use the same placed geometry and turn off automatic arrangement in Studio. An XY warning disables the overlay. Purple lines are external wall centerlines. Orange indicates a projected deficit in the model outline. A pink marker locates a skipped loop.

Save editable projects with **Save project**. Engineering Slicer stores per-part process choices in its own project metadata. A third-party editor may drop those choices. Keep an original copy. A checked printer archive is separate from the editable project. A motion or geometry warning is a reason to investigate before physical use. There is no command here to contact or start a printer.
