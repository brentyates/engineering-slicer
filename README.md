# Engineering Slicer

A native macOS slicer written in [Blood](https://github.com/anomalyco/blood). Prepare functional parts, inspect the toolpaths and let an agent edit the same plate you see. Manual and AI edits share one undo history.

**Experimental and offline.** The first target is the Bambu Lab X1 Carbon with a 0.4 mm nozzle, Generic PLA and Cool Plate SuperTack. No physical print has been qualified. A successful archive check verifies file consistency and specific motion constraints. It cannot confirm fit, adhesion, strength or safe operation on a particular printer.

[Familiar controls](FAMILIARITY.md) · [Project roadmap](ROADMAP.md) · [Next four changes](ROADMAP.md#next-four-changes) · [Acceptance corpus](ROADMAP.md#acceptance-corpus)

## Start on Apple Silicon

Use Xcode Command Line Tools and [Blood 0.0.28](https://github.com/anomalyco/blood/releases/tag/v0.0.28). Run from the extracted source directory.

```sh
blood --version
blood pkg fetch --frozen
blood check --frozen
mkdir -p build
BLOOD_JOBS=4 blood build --release --frozen -o build/engineering-slicer
build/engineering-slicer studio examples/coupon.stl --plate supertack
```

Run the [everyday workflow checks](validation/everyday218/README.md#native-review-and-interruption) with `--headless` to leave the desktop free. The app uses an isolated Blood scene and a memory clipboard for each live case.

For X1C checks, install Bambu Studio locally. The app searches Applications for the required templates and verifies their contents. If needed, set the profile path before starting the executable. Use the actual app name on your Mac.

```sh
export ENGINEERING_SLICER_X1C_PROFILES="/Applications/BambuStudio.app/Contents/Resources/profiles/BBL/machine"
build/engineering-slicer preflight
```

In **Prepare → Printer → Check local setup**, look for the last coupon result and five template rows. The four required rows cover Start, Layer change, Timelapse and End. A change in any of them blocks checked X1C output, including approval of an entirely cached batch. Existing previews stay available. The AMS change row applies to the two-PLA comparison and can fail independently.

The panel shows the first eight SHA-256 digits. For the full hashes, file names and setting keys, read `resources.templates` in the `preflight` JSON. These fingerprints cover normalized template text before expansion. JSON formatting, carriage returns and stripped audio rows are excluded. A match establishes compatibility for those templates only. Check the actual plate separately.

If a required row is missing or changed, point the app at the matching Bambu Studio 02.09.02.65 machine directory and check again. Each JSON file must be a regular file up to 2 MiB with at most 4,096 unique top-level keys and no duplicates. File symlinks are refused. Leave the digest checks enabled. The [Mac build guide](START.md) includes bundling and an offline two-part exercise.

## Find familiar controls

In **Prepare**, start at the top left with Printer, Plate type and Project Filaments. Click the numbered swatch to change the display color. Open **Process → Global → Presets** for the process picker or **Objects** for individual parts. Above the bed, M moves, R rotates, S scales, F picks a face and U measures. **Support setup** opens the Support tab. With support enabled, the toolbar offers painting.

Press **⌘F** or choose **Feature guide** to search for Studio terms. Use **↑** and **↓** to move through results, including across pages. **Return** opens the selected tool or shows its setting. **Esc** closes the guide. While the guide is open, AI edits are on hold.

- Search for **wall loops** to see the current global value. Press Return to go straight to Strength. Exact names come first.
- Search for **Multiply** to open the copy planner. You can preview a layout before adding anything. **Rotate**, **Measure**, **Mirror**, **Cut** and **Lay on face** also open their tools directly.
- Filter by area or **Available**, **Partial** and **Missing** to see what the app supports. Try **tree support** or **AMS**. If an existing tool is unavailable for this selection, choose **Why?** or highlight the result to see what it needs.
- In Preview, search for **nozzle path** to inspect a blocked move or the nearest limit. Starting a slice or returning to Prepare from the search field requires the labeled button.

In **Preview**, open the **Color scheme** selector in **Slicing Result**. The legend counts visible moves by type on the active layer. Use the two handles on the right for layers and the bottom slider for moves. [Everyday coverage](FAMILIARITY.md) lists the tested limits.

## Start with an empty plate

Launching the app or running `build/engineering-slicer studio` starts with an empty X1 Carbon plate, a 0.4 mm nozzle, Generic PLA and Cool Plate SuperTack. **New** (⌘N) starts over in the same window. For unsaved work, choose [Save & start new](#save-before-switching-projects), discard the changes across all plates or cancel. **Open sample** adds the bundled coupon.

Choose **Add models** to bring in your first meshes together. You can set the process before importing. On a standalone plate, settings are temporary until you add geometry or start a workspace. **Open** loads a document, including its saved settings where available. Preview, slicing, checking and standalone 3MF saves require geometry. In a single-plate session **Undo** can return to the empty bed and **Redo** restores the batch. To save empty tabs and their history, choose [Plates → + Empty plate](#work-with-several-plates).

## Review STL and OBJ units

Use **Add with units…** above an empty bed, right-click an empty area of an existing bed, or press **⇧⌘I**. Select one or more meshes. For each file choose millimeters, inches, centimeters or meters. The highlighted choice starts at millimeters. Check the converted X × Y × Z dimensions before choosing **Import model**. For example, a half-inch cube should read 12.7 × 12.7 × 12.7 mm. These are dimensions before orientation and placement.

In the running window, ordinary **Open**, **Add** and new plate imports bring up the same review automatically when all three dimensions are below 10 at the initial millimeter scale. Use the explicit command for larger inch models. The app cannot infer which unit you intended. An OBJ with several object or group declarations, material or texture records, extra vertex fields, points or lines also triggers review. So do multiple solid declarations in a text STL and nonzero binary STL triangle attributes. The panel counts declarations. It does not read material libraries. OBJ polygons use fan triangulation. Normals are ignored.

* **Import as one object** combines the file’s geometry and drops material and color data. Cancel to keep the current plate. For OBJ files with several closed solids, [choose how to separate them](#import-separate-obj-objects).
* **Next file** and **Back** keep a separate choice for each mesh. An embedded 3MF in a batch keeps its own units. Adding multiple meshes together makes one Undo step. Opening several files creates separate plates.
* The worker verifies each file against its reviewed bytes before applying changes. If an input changes or a plate cannot be arranged, the current project stays intact.
* In **Prepare → Objects**, select an editable source-linked mesh and choose **Import details** near **Reload from disk**. Compare imported and placed sizes, orientation, scale, center, plate and filament. Reload uses the same conversion for a revised file. Saved projects retain the millimeter geometry. The source link and report last only for the current session.

### Import separate OBJ objects

Open [ClampPair.obj](examples/ClampPair.obj) and choose **Centimeters**. The review shows the dimensions of the whole file before arrangement. Choose how you want to edit the parts in **Prepare → Objects**.

| Choice | Clamp example | When to use it |
|---|---|---|
| One object | One mesh with all three solids | Keep the relative positions and a single Reload link. |
| By object | Clamp feet and Clamp bar | Keep the spacing between the two feet and move the bar independently. |
| By group | Left, Right and Bridge | Change the walls on just the right foot or print a single replacement. |

Each separate object must be a closed solid or a set of closed solids. The default **Arrange separately** lets the app place each piece independently. Both layout modes drop source links, materials and colors. Save an editable 3MF to retain placement and individual settings. **Add** with several files creates one Undo step. Replacing an existing mesh still takes one object.

The choices count sections with faces. Each `o` declaration starts an object. A `g` name can recur within an object. Each face goes into exactly one group, with ungrouped faces kept together inside their object. Empty declarations are skipped. If a face belongs to several groups or the group name exceeds 256 bytes, group separation is unavailable. Invalid display names get numbered labels. A plate holds up to 64 objects. If a group describes an open surface, try **One object** or **By object**.

For a primary OBJ in `studio`, `plan`, `estimate`, `slice`, `export`, `package` or `benchmark`, use `--obj-parts objects` or `--obj-parts groups`. Omit the option to combine. Offline MCP uses `obj_parts`. For example, to set four walls on the right foot and save the plate, run this from the source root with the built executable on your path.

```sh
engineering-slicer export examples/ClampPair.obj --model-units cm --obj-parts groups \
  --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true \
  --plate-actions '[{"action":"select","value":"2"},{"action":"object-process","value":"walls=4,infill=25"}]' \
  -o Clamp.3mf
```

### Keep an OBJ layout

After choosing **By group** or **By object**, select **Keep layout** to retain relative positions while making individual pieces editable. Use this for a CAD export of several parts laid out for printing on a common plane.

* The app keeps Z up, lowers the common base to the bed and centers the assembly. With the clamp example in centimeters, **By group** puts the centers at X 98, 118 and 148 mm, all at Y 128 mm.
* With **Add**, the app looks for a shared shift around existing objects. Existing positions stay fixed for the whole batch. Files are placed in selection order. You can choose a layout and units for each file. One Undo removes the batch. Opening a set of tabs applies the choices independently to each plate.
* A different base Z, insufficient clearance or a failed fit stops the import. No automatic fallback changes your design. The placement search is bounded. If a crowded plate fails, try an empty plate first. Choose **Arrange separately** only if moving the pieces relative to each other is acceptable.
* The positions are initial placements. Later edits and Arrange can move individual objects. Pin them for Arrange to keep those positions. A saved editable 3MF retains their positions.

For the standard single-spool X1C, add `--obj-layout keep` to the export above or set `"obj_layout":"keep"` with `obj_parts` in offline MCP. Each `--copies` instance gets a separate placement as a set. Extra `--add` files use the remaining space. Leave orientation at Z up and apply later moves with `plate_actions`. Keep layout excludes legacy `--edits` and compact placement.

### Revise a part exported in other units

In **Prepare → Objects**, choose **Review mesh…** for one part or **Review all** for its linked copies. **Revision units · Auto** prompts for a small file chosen locally, detected attribute loss or a source previously linked in inches, centimeters or meters. It starts with the prior unit. Click the control to switch to **Always ask** before selecting a larger unitless mesh. Review the converted dimensions, then choose **Compare mesh** to see the changes. **Replace mesh…** goes straight from unit approval to replacement for unpainted parts. Use **Reload from disk** when the original file changed in the same units.

After reopening a saved project, use **Relink source…** with the original CAD export. When the millimeter interpretation differs, the app can suggest another unit if every ordered triangle matches after conversion. **Verify and link** checks the file again. A changed file or a wrong choice leaves the existing link and project intact. For a design change use **Review mesh…** instead. Interactive review needs a readable initial mesh. The report covers recognized attributes and does not validate every STL or OBJ extension.

### Set source units in scripts

```sh
engineering-slicer export Block.obj --model-units cm --add Insert.stl \
  --add-units '["in"]' --machine x1c --plate supertack -o Assembly.3mf
```

Use `--model-units` with `studio` startup, `plan`, `estimate`, `export`, `slice`, `package`, `benchmark`, `prepare-project` and `assemble-workspace`. Supply `mm`, `in`, `cm` or `m` for STL and OBJ. The default is millimeters. Omit it for a primary 3MF. For commands that accept `--add`, `--add-units` takes one JSON array in input order, with `embedded` for each added 3MF. Offline MCP uses `model_units` and a JSON array named `add_units`. Keep reference comparisons and primary opposed-face cleanup separate from explicit conversion. These options set geometry before placement. A saved project already contains millimeter geometry.

## Open recent files and paste from Finder

Click **Recent** beside **Open** (▾ in narrow windows) or press **⇧⌘O**. Type a file name, folder or type, use ↑ and ↓ to select a match and press Return. Escape goes back. If a file moved, use **Open another file** to find it. Removing an entry or clearing the list keeps the original files.

For a file already selected in Finder, press **⌘C**, switch to Engineering Slicer and press **⇧⌘V**. Review the names and folders before choosing an action.

- **Open** replaces the project with one STL, OBJ, editable 3MF or .esplates workspace. Unsaved changes require a separate confirmation.
- **Add to current plate** adds one or more STL or OBJ files together. The plate limit is 64 objects. Undo removes the batch.
- **Add as new plate** keeps the existing plates and opens one model or project in another tab when the workspace supports it.
- For several files, choose **Add N plates** to put each STL, OBJ or editable Engineering Slicer 3MF on a [separate tab](#assemble-several-files-as-plates).

The list holds up to ten distinct file paths in `~/Library/Application Support/Engineering Slicer/Recent`. Successful ordinary opens and verified editable saves update it. The starter sample, model additions, printer exports and failed imports do not. The app reads copied file URLs only when you request a paste. Text paths, workspace batches and sliced G-code archives are excluded. Finder drag and drop is still unavailable.

## Get a sliced file for the X1C

Open **Device** to see the active plate and its next action. **Slice plate** opens Preview. Inspect the paths, **Check project** and resolve any holds. **Export 3MF** asks for confirmation and saves a local `.gcode.3mf` with the G-code, plate metadata and thumbnails. Keep your editable project separately with **Save project**.

**Device → Inspect a saved file** works even after restarting the app. Choose an Engineering Slicer `.gcode.3mf`. The file opens for read-only inspection in the background. The panel shows its embedded small thumbnail, printer model, nozzle, plate, material, object count, support use, layers, estimated time, mass and digest prefixes. You can inspect a file without opening its source project.

Choose **Preview paths** to see the model moves from the verified G-code. The right slider and ↑ ↓ select a layer. The bottom slider and ← → step through individual motions in file order. **All** shows the whole layer. **Travel and retractions** adds travel, lift, wipe, retract and prime marks. Select a move to read its command along the bottom, then use **Zoom to endpoint** for a closer look. Esc returns to Device.

This is a single-layer top view with illustrative stroke widths. It omits startup and shutdown. Moves with an unknown starting position appear in the readout only. The viewer keeps the opened bytes until you clear or close the file. Reopen it to check a newer disk copy. A layer over 250,000 motions is unavailable for preview.

For the same readout from the CLI, run `engineering-slicer inspect saved.gcode.3mf --handoff true --archive-layer 2 --archive-move 11`. Read `archive_preview.motion_commands` for the surrounding rows. Omit the move for a layer summary and the opening steps. Both numbers start at one. Count every motion including wipes and stationary primes. The separate `--event-layer` list excludes deposits.

With a checked plate open, the panel compares the file with the current review. Read the result carefully. Two files can share a picture but use different toolpaths. An exact archive match also requires the current saved export receipt. Clear the file or close the guide to dismiss it. No file inspection can approve a held project.

After saving, return to **Device → Verify copy** to compare a transferred file, including one on a mounted microSD card, with that verified export. This checks the SHA-256 of the entire archive while the matching review remains current. A changed archive can contain the same instructions. Check the source and copy again if it differs.

Bambu documents [remote authorization and SD-card starts](https://blog.bambulab.com/firmware-update-introducing-new-authorization-control-system-2/) and [Bambu Connect and optional LAN Developer Mode](https://blog.bambulab.com/updates-and-third-party-integration-with-bambu-connect/). Possible manual routes are opening the sliced file separately in Bambu Connect or reviewing a copy on microSD. Neither has been qualified with this app on an X1C. Engineering Slicer performs no printer discovery, transfer, control or print start. No firmware change or account is needed for the offline checks.

[Panda Breath Auto Mode](https://neo.bttwiki.com/en/docs/panda-series/module/panda-breath/) follows the printer’s bed temperature setting. That can confirm status monitoring. To identify the available print routes, check LAN Only and Developer Mode separately on the X1C. Neither can be inferred from the accessory. The Device page never reads pairing credentials.

### Check a sliced file offline

```sh
build/engineering-slicer inspect plate.gcode.3mf --handoff true
```

This includes the X1C motion replay and checks the single-plate identity, display metadata, ordered object references, assigned material and both thumbnail decodes. The JSON `handoff` section omits object names. Use `check-project` with the editable source for the geometry and export decision. A valid PNG alone cannot establish which part it depicts. General Studio files and mixed-height experiments are outside this particular archive check. [Reproduce the offline handoff comparison](validation/handoff286/README.md).

### Recover an editable plate from a sliced file

If you still have the original editable project or workspace, use it to keep excluded objects, edit locks and other plates. When only an ordinary single-spool Engineering Slicer X1C `.gcode.3mf` remains, choose **Device → Inspect a saved file → Recover project**. The app works from the inspected snapshot. Reopen the file first if it has changed on disk.

Recovery reads the embedded objects and process, slices them with the local X1C templates, then saves and reopens an editable copy in memory. It requires reproducible G-code, matching plate details and a fresh successful export check. Read any warnings before choosing **Save editable copy…**. Choose a new `.3mf` filename on your Mac. **Save review…** writes a separate JSON record with project, settings, profile, archive and program digests, checks and findings. Use **Open** to edit the copy and run a fresh check before exporting.

The recovered file contains only the printed plate. The slicer cannot infer excluded objects, other plates, edit locks or undo history. The report describes a fresh offline replay. It cannot establish who created the file, prior approval or a physical result. Experimental settings, unsupported archives and over-limit motion are refused. Saving requires a filesystem supporting hard links. Existing files are never replaced.

For a read-only review and an optional copy, use the `archive_sha256` from the first command in the second.

```sh
build/engineering-slicer recover-project plate.gcode.3mf
build/engineering-slicer recover-project plate.gcode.3mf --expect-archive-sha256 HASH -o recovered.3mf
```

`embedded_project_exact` compares the regenerated editable file with a clean project assembled from the archived model, settings and optional paint and shell data. It does not compare with a lost original. A normalized project can still reproduce the same G-code. Inspect the settings in that case.

## Try it

The native workspace defaults to light mode. The [everyday coverage table](FAMILIARITY.md) lists the controls available in each area and the gaps that remain.

In **Prepare**, click the printer or plate at upper left. Pick a build plate to keep your process and update the bed temperature. The **Apply with** buttons replace global settings with X1 Carbon, 0.4 mm nozzle, Generic PLA and 0.20 mm Standard. Part overrides and previously applied wipe and flow limits stay in place. Undo restores the previous setup. Check any setup notes before slicing.

Click **Generic PLA** under **Project Filaments** to inspect targets and choose a display color on an eligible single-spool plate. In Preview, choose **Filament** under **Color scheme**. Color is saved in the editable project. For two colors on different objects, [add another PLA slot](#preview-two-pla-colors).

Under **Prepare → Process → Global**, search for a setting such as “perimeter count” or “top speed”. Pick a result to open its tab. Select a number, type the value in the displayed units and choose **Apply** or **Cancel**. **Changed** groups 53 numbers and fourteen choices under their usual Process tabs. Select a name to open its setting. **Reset** restores one global value and can be undone.

The starting reference is **Opened plate**. After applying a preset or importing settings, **Last applied** captures the resulting global settings, including any values the preset left in place. Pick either reference in **Changed** before resetting a value. Save and Undo keep both snapshots until you reopen the plate. A count of zero means the tracked values match. The document can still have unsaved edits.

To separate a model with several disconnected solids, select it in **Prepare → Process → Objects** and choose **Split to objects**. Every piece stays in place and inherits the original wall and infill settings. Select one of the new objects to edit it independently. Other copies of the source stay linked to each other.

To combine several objects into one mesh, ⌘-click them and choose **Merge objects** in the same panel. The new mesh stores their current positions, rotations and scales. Splitting it later gives independent objects in those poses. **Undo** restores the original links, names and transform controls. Save an editable 3MF to keep the assembly.

These edits support ordinary single-spool X1C plates with up to 64 objects. Match overrides before merging, including whether each setting inherits the global value. Each resulting object must sit on the bed and clear its neighbors. Touching or nested solids, repairs and ambiguous geometry can prevent the edit. See the [worked example](validation/everyday218/README.md#merge-and-split-disconnected-objects).

To distinguish copies, go to **Prepare → Process → Objects**, select one name and choose **Rename**. Press Return to apply or Escape to cancel. Each copy keeps its own name when you reopen the editable project here. Other readers may show the first name for a shared mesh. **Replace mesh** keeps deliberate names and updates the source shown beneath them. Choose **Use source name** to follow the mesh filename again. Old projects have no rename marker, so labels ending in `.stl`, `.obj` or `.3mf` follow the new filename unless you rename the copy first. [Try the two-rail plate](validation/everyday218/README.md#edit-and-reopen-two-rails).

Object overrides appear separately below the global changes. Select an object to see which values it inherits. An explicit value stays independent even when it matches Global. Choose **Use Global** beside wall loops, infill density or an individual [part speed](#change-speed-on-one-copy) to restore inheritance for that field. [Follow the coupon example](validation/everyday218/README.md#compare-process-settings-and-reset-one-at-a-time).

**Speed** groups first-layer, other-layer and travel speeds. The standard single-spool X1C 0.4 mm SuperTack PLA process lets you change the outer wall, gap, support, interface and travel targets. In Preview choose **Speed**, then select **Low** or **Peak** under **G-code speeds** to find the first move at that rate. Flow and cooling can lower the commanded speed. Run **Check project** to verify output eligibility. [Try the two-part example](#set-and-inspect-speeds).

**Move several parts together.** In Prepare, hold Command while clicking parts or use the checkboxes under **Objects**. Command-A selects all. Press **M** or click **Move**. Drag the red X or green Y arrow to constrain movement. Drag the center grip to move in both directions. The arrow keys move 1 mm along the plate axes. Shift-arrow moves 0.1 mm. The position fields apply to the anchor. A group move keeps relative spacing and takes one undo step. Press Escape to finish Move.

### Find the setting used on a layer

Open **Process → Changed → Effective settings**, even when Changed shows zero. You can also select a single part in **Objects** and choose **Effective settings** there. The panel opens on Strength. Use **Prev** and **Next** to compare copies. Select a setting name to find its Global control.

In Prepare, read the base settings for the selected object. In Preview, move the upper layer handle to see which [height range](#reinforce-a-height-range) applies. In Strength, use the layer buttons below the settings to jump to a range.

- **Global** applies to the plate. **Object** identifies an explicit override, even if it matches Global. **Height range** overrides only the fields set in that range. The layer center decides whether a range applies.
- **Min. thickness** explains why the planned top or bed shell has more layers than the count entered. Raised floors can have another count when the first layer differs in height.
- **Opened** and **Applied** compare global snapshots. Values are shown for global differences and local overrides. Applying part of a preset captures the resulting settings, including any values left in place.

The panel reports settings. A feature can still be absent from the paths because of geometry. Check Preview for actual extrusion. An excluded object or a layer above an object shows its base settings with a notice.

### Preview two PLA colors

1. Open a standard X1C 0.4 mm Generic PLA plate with two objects. In **Prepare → Project Filaments**, choose **+ Add PLA**. The new slot starts unused. If the button is missing, open **Generic PLA** to see the reason. Flow and wipe limiting, face painting and height ranges require a single spool.
2. Select the object or group on the bed. Open a numbered swatch, then assign **PLA 1** or **PLA 2**. You can also assign the selection from **Process → Objects**. Choose the colors for each slot. **Swap slots** moves the colors, object assignments and both flushing directions together. Unlock objects before changing their assignments.
3. Open **Flushing volumes…**. Enter the requested mm³ per change from 1 to 2 and from 2 to 1. **Apply** commits both together. **Clear** returns to unknown amounts. Review these values when changing colors.
4. Choose **Slice plate → Preview → Filament**. Use **Previous** and **Next change** to follow the planned swaps by layer. The requested total covers the directed flush amounts. Select any row in the change list to jump to the incoming object path. The volume table separates the tower and flushing from the part.
5. Save an editable 3MF. A shared mesh assigned to different slots reopens as one resource per filament. To return to a single spool, assign every object to PLA 1, then choose **Remove 2**. Undo restores assignments and flushing settings.

**Slot 2 is for preview only.** The project slots describe intended colors. They have no hardware tray binding. Engineering Slicer withholds checked printer output while slot 2 is in use.

Try the two-rail example from the repository root. These asymmetric values exercise the planner and have no physical calibration.

```sh
steps='[{"action":"filaments","value":"add"},{"action":"filaments","value":"assign,2,2"},{"action":"filaments","value":"color,2,CF3746"},{"action":"filaments","value":"flush,120,300"}]'
build/development/engineering-slicer export examples/bolt-rail.obj --orientation z --plate supertack \
  --copies 2 --plate-actions "$steps" -o two-rails.3mf
build/development/engineering-slicer plan two-rails.3mf
```

Expect 40 changes in `plan.tools.changes`. Twenty changes in each direction give a requested 8,400 mm³.

### Compare two filament schedules

With an object on each PLA slot, open **Prepare → Project Filaments**. Under **Print order**, compare the number of changes and requested flushing for each starting slot. **Studio** keeps the slot 1 start. **Auto** is an opt-in experiment. It minimizes changes first, then uses the smaller requested flushing volume when both amounts are known. Ties keep slot 1. The choice travels with the editable 3MF. Changing order preserves object colors. **Swap slots** separately renumbers the slots.

After **Slice plate**, choose **Preview → Filament**. Use the vertical rail or **First** and **Last** to move through the schedule. The list follows the current layer. Each row gives the change number, layer, direction, incoming object and move number. Click one to select that part, isolate the layer and position the bottom slider on its first incoming extrusion. Step backward to inspect the previous color on a shared layer. **All paths** restores the layer. The move rail counts object paths, including their support and adhesion. Tower courses and purging have separate accounting. The tower appears once the incoming path is reached.

The table shows mm³ by slot. **Non-model** adds support, adhesion, tower material and the requested flush into that slot. A dash means the amount is unknown. These are estimates that exclude startup, finish and measured printer waste. An inconsistent change or deposit count disables the two-slot move rail and reports the first discrepancy. Travel, retraction and machine-command inspection still require a single-spool trace.

For a short rail beside a tall post, reuse `steps` from the [two-rail example](#preview-two-pla-colors).

```sh
app=build/development/engineering-slicer
"$app" export examples/bolt-rail.obj --add examples/Post.obj --orientation z --plate supertack \
  --plate-actions "$steps" -o rail-post.3mf
"$app" plan rail-post.3mf --ams-order studio
"$app" plan rail-post.3mf --ams-order auto
```

On these models, starting with PLA 2 leaves it loaded when the rail finishes. This removes a change on layer 41. The two plans request 8,520 and 8,400 mm³ respectively. Neither plan is qualified for printing.

### Position the prime tower

With a part on each PLA slot, open **Prepare → Project Filaments → Prime tower → Position…**. Click the plate to center the tower near that point, enter X and Y in mm and choose **Check XY**, or use **Find space**. The top view shows the previous footprint in gray, the proposed footprint in green and the modeled returns from the chute in blue. A blocked return appears in red with its layer and object in the panel. **Apply** moves only the tower in one undoable edit. **Cancel** leaves the document and camera alone.

X and Y are the project's wipe tower coordinates. The brim can extend beyond them. Find space ranks a 2 mm grid by total XY return travel over the planned changes. It applies the same placement check as a manual edit and never moves a model. A grid miss can still leave room for a manual position between samples. A later object move can invalidate a site. Check the panel again after editing.

Using the rail and post above, keep Studio order and try the following.

```sh
"$app" export rail-post.3mf --plate-actions '[{"action":"filaments","value":"tower,auto"}]' -o placed.3mf
"$app" plan placed.3mf
```

Read `plan.tools.tower_site` for the coordinates, status, path bounds and total return distance in mm. To set coordinates directly, use `tower,150.25,218.5`. The 41-change example moves from X 15 to 156 at Y 220. Modeled return travel drops from 6,466 to 1,938 mm. This is a one-time project edit. The separate automatic edge correction option must be off.

Prepare checks tower paths including brim and arc extrema against object rectangles with placement margins and a common skirt envelope when present. For automatic brims it sections the base to include the planned brim in the margin. Slice again after moving a part or changing the process.

### Inspect a tower overlap

Open **Preview → Filament → Prime tower**. Select **First contact** to see a same-layer bead overlap. The view isolates the layer, selects the object deposit and marks the conflicting tower bead in red. Select **Model**, **Support** or **Adhesion** beside **box** or **return** to inspect a closest approach. The box encloses the full tower across all heights. The blue line is a modeled return from the chute that has yet to occur at the selected deposit. It may be on a later layer. These overlays are for measurement and can extend past the move slider.

To reproduce an overlap, position the tower before moving the narrow post. This preserves a reviewable project even though the final object move puts the automatic brim in the tower.

```sh
app=build/development/engineering-slicer
steps='[{"action":"place","value":"50,80"},{"action":"filaments","value":"add"},{"action":"filaments","value":"assign,2,2"},{"action":"filaments","value":"tower,116,184"},{"action":"select","value":"2"},{"action":"place","value":"128,170"}]'
"$app" export examples/bolt-rail.obj --add examples/BrimPost.obj --orientation z \
  --plate supertack --plate-actions "$steps" -o overlap.3mf
"$app" plan overlap.3mf
"$app" plan overlap.3mf --plate-actions '[{"action":"filaments","value":"tower,auto"}]'
```

The first plan reports 141 brim deposits inside the tower box. Of these, 120 touch modeled tower beads on the same layer. The first is part 2, layer 1, move 329. Return to Prepare and use **Position… → Find space → Apply**. Slice again to confirm all 20 brim loops remain with zero contacts. Directly positioning the tower at the occupied location is refused.

Read `stats.tower_clearance` for the path counts, first contact and closest gaps. `bead_overlap` identifies modeled contact on the same layer. `review_xy` flags an envelope overlap or projected return crossing. `separate` means the checked paths have positive projected gaps. `unavailable` means insufficient evidence. Distances use planned widths, with zero-width centerlines for returns. A negative gap means overlap in the model. No result verifies the trip out to the chute, toolhead clearance in Z, material spread or physical operation. Two-slot projects remain preview only.

### Multiply on this plate

In **Prepare → Objects**, select the parts in priority order. Choose **Multiply…** there or in the right-click menu, then **This plate**. Enter the number of **additional** copies. Choose **Preview copies** to inspect the whole plate. All existing objects keep their positions, including locked ones. Choose **Add copies** to commit the entire layout. One **Undo** removes the addition.

For example, start with two [posts](examples/Post.obj) on a standard X1C SuperTack plate. Lock both, select just the first and enter `6`. The preview should show eight posts. The six new ones share the original mesh and start unlocked and unpinned. For multiple parts, a single quantity repeats the set with fixed relative positions. Use `3,2` to request three of the first and two of the second independently. Use one quantity for a complete named group.

**Allow rotation** starts off. Turn it on and choose **Preview copies** again to try 90°, 180° and 270° about the bed normal when an addition will not fit. Each repeated set turns together. Existing parts stay fixed. Check the rotated count and the preview before applying, especially when orientation matters for strength or surface finish.

Try [PanelStrip.obj](examples/PanelStrip.obj) with Z up. Move it to X 90, Y 128 mm, lock it and request three more on this plate. With rotation off, one remains unplaced. With rotation on, two copies stay parallel to the original and the third turns 90° into the space on the right.

The search follows selection order and can miss a tighter packing. If any part cannot fit, reduce the request or switch to **New plates**. Changing the destination, rotation option or quantities clears the preview. No partial result is applied.

### Multiply across plates

Choose **Multiply… → New plates** to distribute additional copies across free tabs. Your original plate stays in place.

- Enter `3` to repeat the whole selection three times, keeping the relative positions and orientations. Select an entire named group and use this mode to repeat it.
- Enter `3,8` for three of the first part and eight of the second. Check **Selection order** to see which is which. Later parts can fill gaps on earlier new plates.
- Choose **Preview plates**. Select each proposed tab to check the layout. If the request won't fit, read the unplaced counts and reduce the quantities. **Cancel** or Escape leaves the workspace unchanged.
- Choose **Add plates**. Only the new tabs are marked for **Slice selected**. **Undo plate change** removes the whole addition and restores the earlier marks. Do this before editing a generated tab or saving the workspace. Save an editable `.esplates` workspace to keep the layouts.

Try `3` with [NestingElbow.obj](examples/NestingElbow.obj) opened Z up. Expect one elbow on each of three new tabs. The new-plate planner uses bounding boxes, so interlocking shapes may fit more densely with **Clone**. It checks bed margins and adhesion clearance, with a minimum gap of 2 mm between copies. It uses free tabs only, up to 12 total plates with 64 objects each. Copies retain object settings and start unlocked and unpinned. This workflow covers standard single-spool X1C PLA on SuperTack with a 0.4 mm nozzle.

Turn on **Allow rotation** to try 90° turns when they can reduce the number of new tabs or complete a request that would otherwise fall short. For example, four copies of [PanelStrip.obj](examples/PanelStrip.obj) use two new tabs with fixed orientations and one with rotation enabled. A complete fixed layout wins ties.

### Clone or delete a selection

In Prepare, ⌘-click the parts you want together and press **⌘D**. You can also choose **Clone selection** in the right-click menu or under **Process → Objects** for a multi-selection. The new copies are selected in the same order. The slicer tries free rectangular space first. If that fails on an eligible plate, it checks whether the actual shapes fit together. The copies move as a group. Originals stay put. Press **M** to adjust the new set or **⇧Z** to frame it.

Copies share the original meshes and inherit names, process overrides, support markings and print status. They start unlocked and unpinned. If you copy a whole named group, the copies get a new group name such as “Fixture (2)”. A partial group copies as ungrouped parts.

To remove several objects at once, choose **Delete selection** in Objects or the right-click menu. All selected objects must be unlocked and at least one printable object must remain. Each clone or deletion takes one undo step. On a standard single-spool X1C plate the limit is 64 objects. The search has a work limit and can miss a fit. If the copies cannot fit, try **Arrange** or **Copy to new plate** for a subset.

### Navigate the bed

Prepare draws a smaller image while you orbit, then restores full resolution when you stop. With the brush active, the same pass records which triangles you can paint. See [headless frame timings](validation/prepare362/README.md) for the rail and housing.

**Select several objects.** In Prepare, finish any open tool, then hold **⌘** and drag a box across the bed. Release to select every object whose projected surface touches the box. Parts behind other objects count. Hidden rows and empty space inside through-holes are skipped. Use the top view to separate overlapping parts.

**⇧⌘-drag** adds to the selection and keeps the current anchor. **⌘-click** toggles one object. A new box starts with the first matching row in Objects, regardless of drag direction. Escape cancels the drag. An empty box leaves the selection alone.

**Fit selection (⇧Z)** keeps the current angle and centers the selected objects. In Prepare, ⌘-click to include more objects, then click **Fit selection** above the bed or right-click the selection. Drag to orbit around the center of the framed group. In Preview, ⇧Z frames the active part while keeping the layer and selected move. Finish Move or a pending edit first. Use **Plate** for the whole bed or **Fit part** for a top view that follows one part.

**Pan and zoom.** Right-drag, middle-drag or Shift-drag to pan. Scroll over a feature to zoom around the pointer. To reverse wheel and trackpad zoom, press **⇧V** or right-click empty space in Prepare and choose **Reverse zoom direction**. The preference stays on this Mac and leaves the layer sliders and the **+** and **−** buttons alone.

**Change the view.** Click a face or arrow on the lower-left cube in either workspace. The house resets the camera. Keys **0–6** choose the default, top, bottom, front, rear, left and right views in order. Orbit can pass under the bed to inspect the underside. The cube hides when Move handles need that space.

1. Open the sample coupon. In Prepare, click a part to select it. Drag to orbit, right-drag to pan and scroll to zoom. **Move** switches to a top view for positioning.
2. Choose **Objects → Copy + fit**. Select the second copy, choose **Edit part**, set four wall loops and 32.5% infill, then choose **Apply to part**. Either setting can follow the plate independently.
3. **Slice plate** computes the paths in the background. Orbit or zoom while the footer tracks progress. **Cancel slice** keeps the plate intact. Editing the plate discards the outdated result. Under **Objects**, compare the model mass and choose **Show infill** to inspect the layer with the most sparse fill. Select another part to move the focused view.
4. Drag the two handles at the far right to choose the first and last visible layers. Each handle shows a layer number and its top Z in mm. Choose **Go to…** above the slider or press **G** to enter a layer or an inclusive range like `110-290`. Press **Z** to enter a height in mm. Preview selects the first layer whose top reaches that height. Press **M** or click the move count under the plate to enter an extrusion move on the upper layer. Return confirms and Escape cancels. Use the bottom slider to step through extrusion moves on the upper layer. The current path is white with a yellow ring at its end. Choose **All** to restore the full layer. [Try it on two rails](validation/preview208/README.md).
5. Run **Check project**. Continue inspecting layers during replay. **Cancel check** keeps your preview. Returning to Prepare discards the pending review. Review warnings even if the program matches on replay. If offered, **Limit speeds & recheck** is a separate undoable change. **Save project** preserves the editable plate. Export decisions stay in the window.

**Compare without losing your place.** In Global, choose Quality → Compare layer heights or try a change under Strength. For one eligible part, choose Compare six orientations. The left panel shows the current candidate. You can orbit or zoom while the trial runs, then choose a result or **Cancel comparison** at top right. The current plate and checked program stay intact during comparison. [Live clients](LIVE.md#follow-a-comparison) can follow the same work.

### Find the first changed path

In a checked Preview, go to **Global → Strength → Compare plate settings** and try a different infill percentage. **Show both paths** frames the first changed extrusion from above on a single layer. Blue marks the current path and pink marks the trial. The dots show where each ends. If the lines coincide, compare the role and extrusion amount (E) in the sidebar. The rest of the visible layer comes from your current slice.

**Hide overlay** clears the marks and keeps the view. **Keep current** dismisses the trial. **Apply trial** changes the settings in one undo step. Slice and check again to see the complete result. The overlay requires matching placements, matching Z and a checked current program. [Case 104](validation/everyday218/README.md#find-the-first-changed-path) reproduces the change on a post.

### Compare first-layer footprints

Try [the ledge](examples/ledge.obj) on SuperTack. Slice and check the plate, then choose **Global → Strength → Compare plate settings → Supports on**. **Show footprint** centers the changed area on layer 1. Green marks material added by the trial. Orange marks material removed. The sidebar reports both amounts separately, so equal gains and losses remain visible. Switch to **Show both paths** to inspect the first changed extrusion, or **Hide overlay** to clear the colors.

The estimate counts overlapping model, support and brim paths once across all printable objects. It excludes the detached skirt. On the ledge, the footprint grows from 228.72 to 493.20 mm² even though the model uses the same first-layer volume. The [map](LIVE.md#compare-first-layer-footprints) samples nominal bead widths at 0.04 mm intervals. It cannot predict physical adhesion. A complex change may still show totals when there are too many strips to draw.

## Inspect a project check

The status line shows which part of the review is running. **Path contact** measures how far the checker has worked through the layers of the reopened printer program. It samples how walls and supports line up with earlier paths. At 100% there are still motion, metadata and clearance checks to finish. **Cancel check** stops the review and keeps the current preview. Cancelling a recheck on an unchanged plate keeps its last completed result.

In **Preview → Slicing Result**, choose **Check project**. Look under the time and material estimate for holds, missing evidence and warnings. **Show** jumps to the affected layer and, when verified, the extrusion. For wall and support gaps, the red cross marks where the longest gap starts. The yellow marker shows where the selected move ends. The blue-gray paths belong to the layer below. Use **All** under the plate to see the rest of the current layer.

**Support start** identifies support above the bed with no matching support layer underneath. Choose **Show** to see the longest unexplained stretch over the preceding layer. **Unexplained** is the total length of path more than 0.40 mm from earlier model centerlines at the bottom of the support. When all samples are close, Show selects the first start without a red cross. The result stays **Unknown** because proximity alone cannot establish adhesion. **Support gaps** measures only support over support. Try the [short floor example](validation/everyday218/README.md#inspect-the-support-start) and use **Support settings** to return to the global controls.

**Recovered section** marks a layer where a hole touches the slice plane and the original cut lost material. Choose **Show** in **Slicing Result**, then step one layer in each direction. At the bottom of a horizontal hole, expect material across the cut and a gap as the hole opens above it. Try the [horizontal bore fixture](validation/everyday218/README.md#inspect-the-horizontal-bore-tangent).

**Recovered inner wall** flags a broken inner perimeter that the slicer reconstructed around a hole. Choose **Show** and check that the second wall continues around the outside and the solid fill stays clear of the hole. The displayed area measures the region inside the restored perimeter, excluding the hole. [Try the bevel plate](validation/everyday218/README.md#inspect-the-recovered-inner-wall).

**Rebuilt skin** means the first attempt to separate solid fill from sparse infill lost or added area. **Bridge split** means the solid fill beside a bridge needed rebuilding. Select **Show** to inspect the affected part and layer, then check **Openings** for restricted passages. The area on the card is the error before repair. The [sloped shelf example](validation/everyday218/README.md#inspect-the-sloped-shelf) demonstrates both the layer jump and the opening measurement.

A **HOLD** blocks checked export. **UNKNOWN** flags incomplete evidence. **WARN** calls for inspection even if offline export is available. For support, the displayed total is the length of sampled paths more than 0.40 mm from support on the preceding paired plane. Model material can also provide backing. These checks cannot predict whether an overhang will print well.

**Recovered wall** means the normal inset failed to close. The slicer rebuilt the outer wall from the model and checked the clearance. On the [faceted rails](validation/everyday218/README.md#inspect-the-faceted-rails), one of two separate walls originally disappeared. Inspect both rails on layer 2. Choose **Show** to inspect the layer with the smallest measured inset on that object. Check the ends of narrow features and compare neighboring layers. A [small relief strip](validation/everyday218/README.md#inspect-the-restored-outer-wall) demonstrates this on layers 2–10.

Try the [supported ledge](validation/everyday218/README.md#review-the-supported-ledge). Selecting a finding leaves the plate, history and export decision unchanged. An edit invalidates the active check. Slice and check again for a comparison with the last reviewed step. The CLI and [live agent controls](LIVE.md#inspect-a-project-check) expose the same findings.

### Inspect a round opening

After a project check, choose **Openings** below the estimate in Preview. Browse by part and click a measured diameter to see the layer with the least clearance. **Fit plate** returns to the full view. A shaft and the recess on the same axis can have different limits.

On the [24 supported rails](validation/everyday218/README.md#inspect-every-opening-on-the-24-rail-plate), part 24 has a recess with a nominal 4.397 mm opening at layer 2. The limiting paths are support. The model alone leaves 8.388 mm there. The smaller shaft above it has a different limit at layer 22. These measurements cover nominal extrusion widths. They cannot predict shrinkage or how cleanly the support will come out.

### Follow a warning to Process

In **Preview → Slicing Result**, choose **Show** on a wipe hold to see the retraction that produced the peak. The event number identifies the wipe. The move slider counts completed extrusions. A wipe can appear at the start of the next layer when the layer changes before retraction. **Layer only** means the slicer could not match the measured rate to a known wipe on the current trace.

Choose **Show** on a flow or wipe hold, then **Speed · Motion limits**. The left sidebar opens at the relevant setting while the same path stays selected. For a support gap, isolated wall or missing tip, use the link to Support, Strength or Quality. Check for object overrides before changing global values. The links only navigate.

On an ordinary single-spool X1C SuperTack plate, use **Prepare → Process → Speed** to change model flow limiting and wipe retraction limiting individually. The switches use the profile limits of 12 mm³/s and 30 mm/s. Alternatively, choose **Limit speeds & recheck** in Preview when offered. This applies both in one undo step. Check the new peaks, remaining holds and export decision under **Slicing Result**. Undo invalidates approval and restores the input. Slice and check again to repeat the measurements.

### Inspect an isolated wall

In **Preview → Slicing Result → Isolated walls**, choose **Show**. The red cross marks the start of the longest isolated span. The red line follows that span, including any curves, over the preceding layer. Use **Prev** and **Next** to step through the spans in print order. The counter wraps at either end. Watch the layer, part and move change as you go. When the checker cannot match the layer's deposits to the preview, it shows the gap without assigning a move or part. **Show longest** returns to the original finding, including any opening measurements and flip controls. Browsing leaves the checked file and export decision unchanged.

Preview keeps up to 4,096 spans, always including the longest. The card reports how many are available if it reaches that limit. Spans longer than 8,192 segments show a cross only. Other spans also fall back to a cross when their combined trace budget of 65,536 segments runs out. The longest span has its own trace allowance. These are estimates of contact, and the printed result can still sag.

On [bolt-rail.obj](examples/bolt-rail.obj) with Z up, layer 21 starts a smaller ring over a wider recess. **Min. opening** gives the minimum deposited clear diameters in the two adjoining sections, 8.388 → 4.393 mm. Filling the material around the opening more densely still leaves the opening empty. The label appears only when the checked span fits inside the measured opening below. Other gaps can have different causes, including a new wall over sparse infill.

On ordinary SuperTack plates, **Flip part** turns the selected part over and returns to Prepare. If all copies of the same mesh share one up axis, **Flip all copies** turns those copies over together. Both actions are also in **Prepare → Objects**. Each is one undo step. Check the new bed contact and slice again. Turning a part over can introduce other problems.

**Slicing Result** shows the change in estimated time and PLA weight when both checks have complete program estimates. Positive numbers mean more time or material. [Try the mixed revision](validation/everyday218/README.md#revise-one-part-of-a-mixed-plate).

Open **Prior findings** to see the earlier report. Historical entries cannot select paths or approve export. A missing reading may mean the relevant feature disappeared. For example, switching off support removes the paths needed to measure support gaps. The comparison lasts only in the current document session.

### Compare a flip on a second plate

1. In **Preview → Slicing Result → Isolated walls**, choose **Show** and then **Try flip on new plate**. You can also start in **Prepare → Objects**. **Try all** flips linked copies together when they share the same up axis.
2. Choose **Slice selected**. The two plates are already marked. Results keeps the total for printing both, then shows the difference for the higher numbered plate compared with the lower one. Each tab retains its own warnings and export status.
3. Switch between the tabs to inspect the first layer, support and remaining warnings. To drop the trial before editing it or saving the workspace, use **Manage plates → Undo plate change**. To keep both, save the workspace. To keep just the trial as a separate project, select it and use **Save plate as 3MF…**.

On [Step](examples/step.obj) with Z up and Gyroid, the [checked example](validation/everyday218/README.md#compare-a-flipped-step) changes the longest isolated wall from 13.11 mm to 4.06 mm. The new longest span is on a different layer. Both plates still have a warning. This measurement alone cannot predict sag.

To compare any two plates, mark them with **+** under **Results**. Reopened workspaces need a fresh slice. Differences require complete checked estimates. Wall lengths appear only when both checks measured them.

## Object shortcuts in Prepare

Right-click or Control-click a part on the plate or its name under **Process → Objects**. The menu opens at the pointer. Choose an action there, or use the arrow keys and Return. Escape or a click outside closes the menu. Drag with the right button to pan as usual.

Right-click a member of a selection to keep its anchor and work on the group. Right-click another object to work on it alone. A click on empty space offers plate commands. The menus are available while Prepare is idle. An open menu holds live edits until you choose or dismiss it.

For a linked copy choose **Make independent** from the menu or the Objects panel. The part stays exactly where it is and keeps its settings, name and any session reload link. The copy now has a separate mesh. Replacing the other linked copies will leave it alone. Undo joins it back to the original source. Check the slice again after separating an object because the printer's object identifiers can change.

### Recall a named group

In **Prepare → Process → Objects**, select at least two ungrouped objects. Choose **Name group…** (⌘G), enter a name and press Return. Group names appear below the object rows. Saving an editable project keeps the membership. Each part retains its own mesh links and process overrides.

Click one member and choose **Select group**. That member becomes the anchor. Hidden members reappear. You can now move the selection, align it, isolate it or copy it to another plate. Selecting a single part still lets you edit just that part. The toolbar Arrange action can reposition members independently. To preserve their spacing, use [Keep named groups](#arrange-without-separating-a-group).

To rename, select the whole group and press ⌘G. To clear membership, choose **Ungroup** on a member. Undo restores the group. To change members, ungroup and select the new set. Each part can belong to one group per plate. Names are case-sensitive. A new individual duplicate starts ungrouped. When moving or copying between plates, an incoming group with a conflicting name gets a suffix such as “(2)”.

### Exclude objects from a print

In **Prepare → Process → Objects**, click **Exclude** beside a part you want to keep for later. For several parts, select their rows and click **Exclude selected** or right-click and choose **Exclude from print**. Use **Include** to bring a part back. Each change takes one Undo step and clears any previous slice and check.

Striped objects stay on the bed and remain editable. They still occupy space during placement and Arrange. A duplicate inherits its source's print status. Keep at least one printable object on each plate. This workflow supports standard single-spool X1C projects with a 0.4 mm nozzle.

Check the count under the bed and in **Slicing Result**. Preview uses the original part numbers for the remaining paths and reports zero material for excluded rows. The checked printer file omits excluded instances from geometry, toolpaths, thumbnails and printer metadata. Save the **editable project** to retain all the parts, placements and print choices.

Saved exclusions require Build 268 or newer. Older versions reject these editable projects. Recovery also requires the new version when an Undo or Redo step contains exclusions. [Compare exclusion with removing a linked copy](validation/everyday218/README.md#exclude-a-linked-post).

### Reorder objects

In **Prepare → Process → Objects**, drag a visible name onto the upper or lower half of another name. **↑** inserts above that row and **↓** inserts below. Press Escape to cancel. The Plates strip can stay closed.

Dragging a selected member moves the selection together in its current list order. Dragging an unselected name moves just that part. The first member you selected stays the anchor. Use a visible, unlocked selection on a standard single-spool X1C plate.

For a long list, hold the pointer just inside the top or bottom edge of the sidebar. Scrolling starts after a short pause and speeds up closer to the edge. Move back toward the middle to stop. Watch for the arrow on the destination name before releasing. The list stops at the first or last name.

Opening **Objects** brings the active name into view. With **Objects** open, clicking a part on the bed or selecting a part through AI also reveals it. For a group, look for the anchor. You can scroll elsewhere after the selection.

The parts keep their bed positions and settings. Check the new row numbers before your next edit. Reordering changes the document and clears the previous slice and check. It does not select sequential printing. Use **Undo** to restore the prior order. Workspaces and recovery copies with a reorder in their retained history need Build 371 or later.

### Hide objects or slice a selection

**Hide only changes the Prepare view.** In **Process → Objects**, click **Hide** beside a part, or select several parts and use **Isolate**. The right-click menu offers the same controls. Hidden objects no longer intercept clicks or measurement picks. Select a hidden name to reveal it, use **Show** beside a row or click **Show all** under the bed.

Hidden objects still occupy space. **Arrange** can move them. **Slice plate** includes hidden objects unless you exclude them, and Preview reports how many were hidden in Prepare. Preview path filters are separate. Cut and replacement comparisons can show the full plate. Visibility stays with an open tab. Adding, deleting or changing sources can clear it. A group that removes and adds linked copies clears hidden rows, even if the final count stays the same. Saved and recovered projects open with all objects visible.

**To keep a separate plate for some objects**, select those objects on a standard single-spool X1C plate, then choose **Copy to new plate**. Choose at least one and leave at least one outside the selection. The app switches to a separate plate with the selected objects at their original coordinates. Check the new object count and use **Slice plate**. **Slice all** includes the original plate too.

The copy retains the plate settings, object overrides, print choices, names, pins and links between selected copies. Include at least one printable object in the selection. Editing the new plate leaves the source alone. Before editing the new plate, use **Undo plate change** to remove it. To keep both layouts, save a workspace. [Repeat the two-post check](validation/everyday218/README.md#hide-objects-and-copy-a-selection).

## Reload from disk

After exporting an updated STL or OBJ to the same file, go to **Prepare → Process → Objects**. Select the part and click **Reload from disk** (⌘R). Use **Reload all** to update every linked copy on this plate together. An identical file leaves history and cached layers alone. A changed file opens [the comparison](#review-a-replacement-mesh). You can apply it in one undo step or cancel. Reloading just one instance makes it independent of the other copies on Apply.

For round parts, select a diameter change in **Horizontal rims** to mark it in both views. The numbers are fitted mesh diameters. An exterior lip also counts as a rim. A stepped hole may have several rims at different heights. A shifted center can appear as a removal and an addition. Check fit separately.

Reload remembers the actual file you opened, added or chose for a replacement in this session. The link follows each original mesh through renaming, duplication and undo. Opening a saved project, restoring a recovery copy or creating new geometry through a cut or mirror leaves the mesh unlinked. Filenames in a project cannot trigger reads from your disk.

### Relink a moved or reopened source

In **Prepare → Process → Objects**, select one unlocked object and choose **Relink source…**. You can also right-click the object or search for “relink” with ⌘F. Choose the original STL or OBJ, even if it has moved or changed names.

The app compares the ordered triangles in the original model coordinates. If they match, the file becomes the source for all linked copies on this plate. Independent copies keep their own links. Placement, names, print settings, cached paths and undo history stay intact. **Unlink** clears the session link. Neither action changes the saved project.

If CAD has already changed the shape or reordered the triangles, use **Review mesh…** to compare the revision. A failed or canceled relink keeps the previous link.

## Check an object on the plate

In **Prepare → Process → Objects**, select one object and choose **Check mesh** next to **Split to objects**, or right-click the object and choose **Check mesh**. The background check reads the loaded mesh even if the original file has changed. Use **Cancel check** to stop. Return with Escape. The footer can reopen the latest **Mesh report** while the same object and document version are selected.

The check uses the mesh before placement, scaling and duplication on the plate. A linked object is checked once. Inspect the separate local topology and surface results. A closed surface can still intersect itself or have the wrong orientation. On separated, closed surfaces, the report lists signed volume in mm³, nesting depth and the expected direction. Depth zero faces out. A cavity at depth one faces in. A separate solid inside it faces out again.

For a crossing or contact, the orange face and the blue outline show the pair. Use **Next** to review examples. A red cross on a nested or reversed surface marks a representative face. A sampled background can omit detail. These overlays do not change the mesh, undo stack or checked output. To check an independent file, use [the CLI or offline MCP](LIVE.md#inspect-mesh-topology).

The [surface check](mesh_spatial.blood) stops at 64 surfaces, 64 million tree visits, two million candidate pairs or four million solid-angle contributions. It skips deeper checks if distinct vertex positions coincide only after rounding. Inspect `spatial.pairs_checked` and `spatial.orientation_checked` before using the results. Triangle pairs that share an edge are skipped. For pairs that share a vertex the test looks for piercing only. Tangencies, coplanar overlap, near-degenerate geometry and features near floating-point precision can be ambiguous. This is a diagnostic aid. Review the actual slice separately.

## Fix reversed faces

Select one object in **Prepare → Process → Objects** and choose **Check mesh**. If the report offers **Fix winding**, compare the proposed face count, volume, through holes and cavities. The button applies the correction to that instance as one undoable edit. It keeps the placement, face numbers and process settings. Other linked copies keep the original mesh. The corrected instance becomes independent and loses its disk link so a reload cannot silently restore the old winding. Undo restores the original links. Slice and check the result again before export.

When an STL or OBJ fails to import because adjacent faces disagree, open **Mesh issues**. A verified proposal offers **Save corrected STL…**. Choose a new name. This writes the reviewed geometry to a new binary STL and leaves the active plate alone. Open the new file separately to inspect it. The file contains geometry and recalculated facet normals. OBJ materials, groups, textures and other attributes do not carry over. Publication requires a filesystem that supports hard links.

For the CLI, run the first command to inspect the proposal. The second command writes a separate file only if a verified correction is available. Supply the reported source hash with `--source-sha256` to bind the operation to that version.

```sh
build/engineering-slicer mesh-check part.obj
build/engineering-slicer repair-winding part.obj -o corrected.stl
```

The [solver](winding_repair.blood) reverses triangle traversal without moving vertices or changing triangle order. It checks consistency across edges, evaluates nested shells, then screens the corrected result. For mixed directions the original signed volume is undefined. The displayed before volume uses coherent shells with cavities subtracted. Through holes count topological handles. That count alone cannot establish hole diameter or fit.

Corrections are limited to 100,000 retained faces and 64 surfaces. The solver declines holes in the surface, duplicate or collapsed faces, ambiguous rounding, prior cleanup, detected intersections and incomplete checks. The [surface screen limits](#check-an-object-on-the-plate) still apply. A missing proposal can mean the mesh needs no change or that the solver could not verify one.

## Inspect a rejected mesh

If an STL or OBJ fails topology validation during Open, Add, or Replace, choose **Mesh issues** in the footer. For a batch, check the filename and position in the list. Use **Next** and **Previous** to step through examples. The orange triangle and red edge or vertex show through the model. Switch between Isometric, Top, Front and Right to locate the issue. The surrounding model may be sampled. Press Escape or **Back to plate** to return. Edit the original in CAD and retry the import. The failed import leaves the plate, checked preview and undo history intact.

To inspect a file independently, run either command from the source root.

```sh
build/engineering-slicer mesh-check validation/everyday218/open-pyramid.obj
build/engineering-slicer mesh-check examples/step.obj
```

The pyramid has one missing side with three open edges. Step has one connected surface with no local issues. A successful command returns JSON even when it finds defects. Read `checked` first, then `topology_ok`. The check groups coordinates at 0.001 mm and counts surfaces connected by edges. It reports edges with one face, two faces running in the same direction or more than two faces. It also looks for separate groups of faces meeting at a single vertex. `skipped` includes both collapsed triangles and tiny triangles retained separately as `fine`.

The [report](mesh_diagnosis.blood) includes up to three examples per category. Triangle numbers start at one in the retained triangulation. Coordinates refer to the original file in mm, before placement. The detail limit is 500,000 retained triangles. Files that fail parsing before validation can still give a generic error. For locally clean input see the separate [surface check](#check-an-object-on-the-plate). Checking alone leaves the geometry unchanged. [Fix winding](#fix-reversed-faces) is optional. No mesh check establishes printability.

## Review a replacement mesh

In **Prepare → Process → Objects**, select one part. Choose **Review mesh…** for that instance or **Review all…** for every linked copy on this plate. Pick the revised STL or OBJ. **Replace mesh…** and **All copies…** apply directly only when the affected copies have no painting or manual support settings.

Switch between **Before** and **After** without changing the view. Orange marks triangles missing from the revision, green marks new triangles and blue marks matches. Counts refer to the selected instance. The list shows which objects would change and their wall and infill settings. Use **Bottom** to see a recess facing the bed. Drag to orbit, right-drag to pan or scroll to zoom.

**Apply** uses the geometry you reviewed, even if the CAD export changed on disk. Recheck the plate after applying. **Undo** restores the whole edit. **Cancel** or Escape keeps the original and any redo steps. Only the person in the window can accept a staged proposal.

This compares placed triangles on a 0.001 mm grid. A new tessellation can change the colors without changing the solid. Above four million combined triangles the review shows dimensions and both meshes without face highlighting. Use an ordinary plate without experimental feature references.

### Keep support and seam painting on a CAD revision

Use **Review mesh…**, **Review all…** or **Reload from disk** for a painted part. In the left panel, switch from **Changes** to **Support** or **Seams**. Compare **Before** and **After**. Green enforces support, red blocks it, cyan prefers a seam and orange avoids one. Each copy keeps its own rules. Counts include both tools and every affected copy.

A mark follows a triangle when its three source coordinates and winding match uniquely in both meshes. Face numbering and which vertex comes first can change. The matcher uses decoded coordinates before bed placement, at higher precision than the 0.001 mm Changes view.

If CAD redraws the triangles inside a flat wall or underside, **Same flat area** shows how many old marks became how many new marks. For example, an underside split into four triangles can keep its two original support marks as four enforcers. The kept counts refer to the original marks. Each tool on each copy must cover the entire changed patch with one rule. Unpainted neighbors and holes stay outside the patch.

This extra check covers planes parallel to XY, YZ or XZ in the source file. The boundary edges must match exactly, including their direction. A changed origin, a subdivided boundary or a tilted surface can leave marks unmatched. Above 200,000 triangles across both meshes the review checks exact triangle matches only. A patch that would exceed the 8,192 marks per tool per object or 24,576 marks per plate stays unmatched.

Pink in **Before** identifies unmatched marks. **Apply** is unavailable until you choose **Allow removing … unmatched marks**. Cancel to keep everything. If you apply the revision, repaint changed areas and inspect a new slice. **Enforcers only** stays enabled on each affected copy. If no enforcers remain, the object gets no support until you add enforcers or restore automatic detection. Undo restores the original geometry and paint together.

## Protect your work

**Open**, **+ Add** and mesh replacement load in the background in an open window. The left panel shows the current file and stage. Use **Cancel import** at the upper right to keep the existing plate. You can still orbit or zoom while waiting. Export pauses during the import. If a file fails, the last checked preview stays available. Adding several files creates one undo step once the whole group fits.

Use **History** to review both human and AI edits and restore an earlier step. Moving back leaves later steps available for redo until the next edit. The app retains up to 48 transitions in memory. The panel shows who made each edit and how many meshes the history still needs. Choose **Show changes** to compare a step with its predecessor without restoring it. Use **Next** and **Back** to read five fields at a time, including global settings, per-object overrides and XY moves. **Hide changes** returns to the action list. You can inspect a redo step before committing to it. If you replace two linked parts with a taller file of the same name, look for **2 linked · Mesh Z** and the old and new heights. These are source dimensions before plate transforms. **⌘Z** undoes and **⇧⌘Z** redoes. Use **⌘O** to open, **⌘S** to save and **⇧⌘S** for Save As. A normal window close or Quit prompts to save, discard or cancel when the plate has unsaved edits. Before replacing the destination, the app reopens a staged editable archive and compares instance order, names, placements, overrides, stored settings and global controls in Changed. Run Check project separately to compare printer programs. If the project changed externally, pick another name in the save dialog. Only a verified project save marks a new clean step. Exporting a printer file leaves the project state alone. Use `.3mf` for editable projects and `.gcode.3mf` for checked printer archives. The native save panel asks you to confirm a corrected name if the suffix repeats or conflicts with the file type. Cancel to skip the write. Save before force quitting or switching builds.

For example, after an agent moves two rails, renames the second and changes its walls and infill, expand that step. Look for **#1** and **#2** center coordinates, the new name, **Wall loops** and **Infill**. **Global** marks settings for the whole plate. For automatic orientation, **Offset XY** shows the stored shift from the layout origin. The oldest retained step has no predecessor to compare.

**Follow an object through a list change.** Suppose an AI edit removes rail #1, renames rail #2 and makes a copy of it. The plate still has two rails. **Show changes** marks the original #1 as removed and the new #2 as added. **Object row** shows **#2 → #1** for the surviving rail. Its name, wall loops and position are compared with its own earlier values. This also works for identical linked copies. Undo once and the same comparison is available on the redo step.

Split and Merge create new objects. A move to another plate appears as a removal on the source and an addition on the destination. If an older recovery file lacks the information needed to match rows, compare the previous and new lists separately. [Case 94](validation/everyday218/history_rows.blood) runs the linked-rail example in an isolated document.

### Save the current project

Choose **Save project…** or press **⌘S** once to choose a destination. Opening a file, including a previously saved project, always starts with this step. This lets you keep the source intact or approve replacing it in the Mac panel.

After a verified save, the toolbar shows **Save** and **Save As…** side by side. **⌘S** updates the chosen file after an edit. **⇧⌘S** opens the file panel in the project's folder. Cancel keeps the existing destination. Saving under a new name makes that file the current project. With no pending changes, **⌘S** leaves the file untouched.

Adding a second plate switches the save format to `.esplates` and prompts for a workspace name. Each subsequent Save includes all plates, even when you edited a different tab. **Save plate as 3MF…** makes an independent copy and keeps the workspace destination.

If the file disappeared, changed or was replaced, Save leaves the document open with its unsaved edits. Use **Save** again and choose another name. **Save & close** uses the same checks and keeps the window open after a conflict or cancellation. The [local save tests](save_document_checks.blood) also cover a symbolic link in place of the selected file.

### Save before switching projects

Choose a single file in **Open** or **Open Experimental** first. If you have unsaved edits, check the filename and choose **Save & open** (⌘S), discard your changes and open, or cancel (Escape). The same choices appear when you open a recent file or replace the project with a file pasted from Finder. **New** offers **Save & start new** and closing the window offers **Save & close**. Saving a workspace includes all plates.

If the save panel appears, choose a different destination from the file you are opening. Canceling the save or encountering a conflict keeps the current project and the prompt available. If you choose discard and the import fails or you cancel it, the current edits and Undo history stay in place.

### Close during a background job

Press **⌘W** to close the project. When the save prompt appears, a queued job waits and a running job can finish in the background. Its result stays out of the document until you decide.

* **Cancel** or Escape keeps the window open. The job can continue or show its result if it still matches the plate. Use the job’s own Cancel control to stop it.
* **Save & close** saves the edits already in the document. Canceling the file panel or encountering a save conflict leaves the decision open.
* **Discard changes** closes without saving. Closing a clean project skips the prompt.

Once you confirm closing, late results are discarded. You may see **Finishing background work** while the app waits for tasks such as a recovery write. The [headless close tests](validation/everyday218/README.md#close-during-work) cover the decision and reopening.

### Review a recovery copy

The native workspace opens in light mode. On supported plates the footer changes from **Saving recovery…** to **Recovery saved** after committed edits. An interruption before that can lose the latest changes. The next launch offers a preview. For a workspace, choose **Previous** or **Next** above the bed to check each plate. **Inspect history** also lets you select a plate by name. Use **Show changes** to see what changed in an earlier, current or redo step. The bed stays on the selected plate’s most recent saved recovery state as you read the comparisons.

**Save plate 2…** saves just the plate shown in the preview. The number on the button follows **Previous** and **Next**. Choose a new `.esplates` filename. The one-tab workspace keeps that plate’s name, geometry, settings, linked instances and the Undo and Redo counts shown beside the button. History stops at the nearest move between plates in each direction. To keep both sides of a move, use **Add linked plates** or restore the full workspace.

You can browse other recovered plates and inspect history while the app verifies the new file. The save stays on the plate you chose. Your open project, including any unsaved edits, stays in place. The full recovery copy remains available. Choose **Keep for later** or **Back to current work** when you finish reviewing. Open the saved file from **Open Recent** and slice and check it before export.

**Add plate** brings the previewed plate into the open project as a new tab. You can keep editing a project with unsaved changes. When a move in Undo or Redo connects the preview to another plate, **Add linked plates** lists the plates that have to travel together. **Add all** brings in the entire recovered workspace when there is room. The previewed tab becomes active. The limit is 12 plates in total, including blank tabs.

With an empty startup window, **Open plate** or **Open linked plates** opens just that subset as an unsaved workspace. Use **Restore copy** for the entire workspace.

After adding tabs, **Undo plate change** removes the group before saving if the added plates are still at their original history steps and have no new edits. The compact toolbar calls this **Undo plate**. Your existing checks stay with their plates. Slice and check the added tabs before export.

**Save the combined workspace.** Adding tabs leaves the original recovery file intact and automatic recovery paused. To resume automatic recovery after saving, use **Review recovery** and discard the kept copy only when you no longer need it.

**Restore copy** (⌘R) restores the whole workspace with its original active tab and undo and redo history. Previewing another plate leaves that choice intact. Save the unsaved copy to a new file, slice and check again.

**Keep for later** protects the existing copy and pauses new recovery writes. Click **Review recovery** in the footer to reopen it without restarting the app. You can inspect the kept copy with another project open. If that project has unsaved edits, choose **Back to current work** and save it before restoring. Choosing **Discard…** and confirming deletion releases the kept copy and resumes recovery for the open project. Only the person at the window can make these decisions.

If the recovery panel reports an unfinished write, check the step number and inspect recent changes. The panel shows the last verified copy. Edits made after that copy may be missing. If the first write never finished, the app reports the interruption and opens normally.

One private file under `~/Library/Application Support/Engineering Slicer/Recovery` holds a single plate or the workspace and up to 48 nearby changes per plate, with shared meshes stored once per plate. Each plate has a 128 MiB mesh budget and an 8 MiB metadata limit. Single-plate recovery can shorten older history. In-progress fields, camera changes and review results are excluded. Scripted jobs, experimental profiles and oversized plates can lack recovery. Save manually if the footer reports a problem. The file clears on a verified, synced project save, a return to the saved step or an explicit discard.

## Work with several plates

Choose **Plates** in the top bar. **+ Empty plate** (**+ Empty** in compact windows) adds a blank tab with a copy of the active process. Try starting with an empty bed, setting the walls and layer height and adding two tabs for later. Name each tab and save the workspace. Use **Add models…** to fill a reserved tab. Undoing that import returns to the blank bed. Redo brings the models back.

On a populated tab, **Duplicate plate** starts an independent copy with the same parts and settings and a fresh history. **+ Add plate…** opens a model or project in a new tab. For a Studio file, choose a plate or item each time. Use **+ Add** in Prepare to put more parts on the current plate.

Click a tab to return to its camera, layer, settings and undo history. A star marks changes and a check mark means the offline check passed. Review any warnings on that plate. Choose **Rename**, **Move left** or **Move right** to organize the tabs. **Undo plate change** reverses the latest unsaved list change. You can undo adding a plate only while its edit history is untouched.

**Save project** writes an editable 3MF for a standalone plate or an Engineering Slicer `.esplates` file for a workspace with up to 12 plates. **Save plate as 3MF…** makes a separate editable copy and leaves workspace changes unsaved. Export applies to the active checked plate. Reopen a workspace with **Open** or `engineering-slicer studio FILE.esplates`. It restores the active tab, order, names, parts, settings and per-plate edit histories. Slice and check again after opening.

Workspaces support ordinary single-spool X1C 0.4 mm plates in slot 1. The file is limited to 160 MiB total, with the recovery limits per plate. Workspace saves and recovery require every retained edit to fit. Imported custom scripts, protected Studio settings, experimental jobs and multi-slot history can prevent saving. In that case keep the window open and save individual 3MF copies. Studio cannot open the workspace format.

### Assemble several files as plates

From a clean empty bed, choose **Open** and select several files to start a new workspace. In an existing project with room for at least two more plates, select several supported files in **Open** or **Plates → + Add plate…**. This appends tabs and keeps the current edits. You can also [paste from Finder](#open-recent-files-and-paste-from-finder). Choose **Add to current plate** for several meshes on a shared bed or **Add N plates** for separate beds. The total limit is 12 tabs.

Each selected file becomes an independent plate. Engineering Slicer 3MFs retain their saved process and placement. Raw STL and OBJ files in a batch start with fresh X1C SuperTack PLA defaults. Review orientation and speed limits before slicing. For Studio files that require a choice, open each separately. Exclude sliced archives, experimental projects and existing workspaces from the batch. If any file fails, the open project stays intact.

After appending, **Slice selected** checks just the new tabs. Use **Undo plate change** to remove the batch together before editing it. The older tabs keep their history and checked previews. Starting from an empty bed creates a new unsaved document. Use **Save project** to keep it.

To prepare a workspace offline, use the same order as the desired tabs. Repeat `--add` for each additional file. Optional names replace the default file stems. Select a starting tab with `--active-plate` (one-based, default 1). Omit `-o` to check the assembly in memory. A save requires a new filename.

```sh
build/engineering-slicer assemble-workspace examples/coupon.stl \
  --add examples/step.obj --add examples/Post.obj \
  --names '["Coupon","Step","Post"]' --active-plate 2 -o Parts.esplates
build/engineering-slicer check-workspace Parts.esplates
```

The assembly report includes the source and slice-input hashes for each tab. A successful assembly establishes that the inputs survived the round trip. Read each plate's check and review warnings before considering export. [MCP and live commands](LIVE.md#assemble-independent-files).

### Delete or restore a plate

Choose **Plates** and select the tab. Choose **Delete…**, review the plate name and object count, then choose **Delete plate** or press Escape to cancel. The next tab becomes active, or the previous one if you delete the last tab in the row. Keep at least one plate. Unlock any locked objects before deleting their plate.

Use **Restore plate** to bring back the tab at its original position with its settings, camera, edits, result mark and checked preview. This uses plate-list undo, separate from object undo. Undo later list changes first. Restore before adding and editing another tab, since an edited addition can block list undo. Up to 12 deleted tabs stay in memory until you restore them, save the workspace successfully or leave the document.

Saved and recovered workspaces contain only the remaining plates. If a move involved a deleted tab, restore that tab to undo the move. Saving drops the paired undo steps that would require a missing plate and any earlier history you could reach only through those steps. Later independent edits remain available. A separate 3MF copy leaves the workspace undo history intact.

A single remaining tab keeps its name and edit history in an `.esplates` file. One-tab files without empty steps require Build 307 or later. A workspace with any empty tab or empty history step requires Build 370 or later. Use **Save plate as 3MF…** for a standalone copy of a populated tab.

### Slice and review a workspace

Open two or more plates. Choose **Slice all** beside **Slice plate** or **Add models…**. Empty tabs are skipped and labeled **Empty** in Results. If only tabs 1 and 3 have models, the job checks 1 and 3 even while tab 2 is selected. The top strip shows the current tab, operation and elapsed time. **Cancel all** keeps the previous previews. The app checks one plate at a time and replaces the results together. A rerun can reuse a checked preview that still matches its input. An edit to one plate leaves the other plates available.

**To slice only some plates**, open **Plates → Results**. Click **+** below each name to mark it. A checkmark means the plate is included. Use the arrows to browse more plates without switching the active one. Choose **Slice selected** to check the marked plates in tab order. The other tabs keep their current previews and history. **Clear** removes the marks and restores whole-workspace totals. The selection follows plate reordering and stays local to this open workspace.

**Results** shows the estimated print time and PLA weight for each plate, plus totals for the marked plates or, with no marks, the whole workspace. Totals include plates on hold when estimates are available. Click a plate name to inspect its layers and findings. **Manage plates** returns to the tab controls. A finished run can include both warnings and blocked plates. Check each plate before using **Export 3MF**. Export still applies to the selected plate only.

To replay every plate from a saved workspace without opening the window, use the CLI or the headless MCP tool `check_workspace` with a relative `model` under its root.

```sh
build/engineering-slicer check-workspace Project.esplates
build/engineering-slicer check-workspace Project.esplates --plates 1,3
```

With no filter, the command checks every populated tab and lists skipped positions in `empty_plates`. Naming an empty tab explicitly or checking an entirely empty workspace fails. A skipped tab prevents whole-workspace export eligibility. The report includes the workspace digest, plate settings for the build surface, individual program digests, review findings and combined estimates. A completed report with a failed check returns exit 1 and MCP marks the result as an error. Read the full report even then. `passed` requires every requested plate to pass exact replay. `--plates` takes distinct one-based tab numbers. The report keeps the original numbers, lists `requested_plates` and counts all tabs in `workspace_count`. For a subset, `whole_workspace` and `all_export_available` are false. Use `requested_export_available` to check eligibility for that subset. Review `needs_review`, `all_export_available` and `estimates_complete` separately. This command writes no files and cannot approve a physical print.

### Transfer parts between plates

In **Prepare**, show **Plates**. Drag a visible part by its name under **Process → Objects** onto another plate tab. A short click still selects the object. To drag from the bed, press **M** for Move first.

To create a plate during a drag, release over **+ New**. The new plate inherits the source process. Holding **Option** copies the selection. Both layouts must fit before a new tab appears. **Undo both** after a move returns the parts to the source and leaves the new tab empty for Redo.

While dragging, look for **Other plates** in the top strip. Numbered buttons appear there for any tabs that were out of view. Hover over a number to check its name. A blue tab shows the destination and the strip names the action. Release to move, or hold **Option** as you release to copy. Select several parts first and drag any selected member to transfer them together. Grabbing an unselected part transfers just that part. You can also drag the round center handle. The X and Y arrows stay on the current plate.

Leave at least one part on the source when moving. A red tab explains why a drop is unavailable. The app checks for space on release. If the parts cannot fit, both layouts stay as they were. Press Escape or release between tabs to cancel. When dragging from the bed, you can return there to continue positioning the part. Releasing an object name over the bed cancels the transfer.

To transfer without dragging, select the parts on the bed or under **Objects**. Choose **Plates → Transfer…**, check the destination name and use the arrows to change it. Choose **Copy here** or **Move here**. Escape cancels.

The app keeps the selected parts together. It tries their original XY centers, then looks for a free spot without moving other objects or changing orientation. Parts retain names, scale, per-object settings and links within the transferred set. The destination supplies global settings. Check the result and slice each changed plate again. If the group cannot fit, try making room or selecting fewer parts. On eligible plates the same [nesting check](#clone-or-delete-a-selection) applies to each incoming part. Plates with feature-specific engineering instructions are excluded.

**Undo both** and **Redo both** work from either plate after a move. If the other plate has later edits, undo those first. Step across a move one action at a time. Editing after undo drops the affected redo branch on both plates. The 48-step history limit can also retire a shared move on both sides. A copy has an ordinary destination-only undo.

A workspace with a blank tab or a blank step in Undo or Redo uses version 4, introduced in Build 370. Without blank steps, multi-plate files use version 2 for shared moves and version 1 for independent histories. A single remaining populated plate without blank steps uses version 3.

## Review a Studio import

Choose **Open** in Prepare and select a Studio 3MF. The plate below the chooser is still your current work. Review the source units, number of build items and transforms, triangle count and skipped settings. Use **Next plate** and **Next item** to check the intended slot. Confirm with one of the available Open or pose buttons. **Cancel** keeps the current plate and history. The app reads the bytes you reviewed even if the source changes on disk.

The chooser covers multi-plate files and a single plate with listed instances using one source slot, including one model in a later slot. It also catches conflicting volumes and unsupported part types. Existing Engineering Slicer projects and the separate assigned-material profile loader use their own paths. This report applies to Open and Add plate. It does not cover every Add, Replace or command-line slicing path.

- **Skipped settings** counts top-level project fields and object or part metadata entries. These are inventory counts. They can include defaults. A short list names recognizable settings, such as layer height, wall loops and supports. A profile that cannot be inventoried is marked unreadable. The native chooser starts with fresh settings. [Review global process values](#review-studio-project-settings) after conversion.
- **Marked faces** counts source triangles carrying each supported diagnostic, before expanding copies. A face can have more than one mark. The current decoder reads every model file, so paint, face material properties, disabled build items or incompatible units can block the entire project.
- **Previous face** and **Next face** step through marked triangles across the source file. Use the model path, object ID and face number to find the source mesh. The XYZ values in millimeters mark the center of that triangle before component transforms and plate placement. The chooser shows up to eight examples per kind of mark and reports the total number of distinct marked faces. A single example needs no navigation. Reviewing marks leaves your working plate untouched.
- **Show source mesh** replaces the working bed with a read-only 3D view of the marked mesh. The selected triangle appears in orange, even behind another surface. A small cross marks tiny triangles. Choose **Focus face** to look straight at it and inspect the three local vertices. Left-drag to orbit, right-drag to pan and scroll to zoom. Double-click or choose **Fit mesh** to reset. **Show current plate** restores your original camera. **Cancel** also discards the temporary mesh.
- **Previous placement** and **Next placement** follow that face through linked copies and nested components. The placement row gives the total count and up to eight examples. **Show plate … · Item …** selects the matching row in the Studio chooser. It keeps the current document open. **Saved XYZ** is the center after all component and instance transforms in the source project’s virtual multi-plate layout. These coordinates can fall outside a single bed. If the assembly references are ambiguous or incomplete, the chooser explains why placement information is unavailable. The mesh view stays in the local coordinate system when you change placement. Ordinary Open still requires unpainted geometry.
- **Open without paint…** lets you review a single plate when seam or support paint is the only obstacle. Check the source counts, then choose **Back**, **Cancel** or **Open without paint**. The copy drops all seam and support marks and starts with fresh X1C settings. In **Process → Objects**, look for the paint warning. Reapply any required marks, slice and review support placement and seam positions. Save to a new file. The warning belongs to the import session.
- Use **Open** for this copy. It keeps the layout together and linked copies stay linked. Add plate, automatic arrangement, single-item extraction and all-plate conversion cannot omit paint. Color, fuzzy skin, face materials, disabled items, unsupported assignments, modifiers or unresolved placements can still block the copy.
- **Volumes with conflicting slots** and unsupported part types affect the objects that use them. Other plates and items can remain available when Open all is blocked. A matching count alone cannot validate geometry, membership, placement or fit. Conversion and slice checks still have to pass.

[Try the blocked, painted and clean projects](validation/everyday218/README.md#check-studio-import-diagnostics) or inspect the [CLI and MCP fields](LIVE.md#studio-import-inventory).

## Review Studio project settings

Open a Studio project with the native chooser. Select a plate or item. In **Process → Global → Presets**, choose **Review Studio project settings…**. Whole plates also have this button under **Objects**. It appears when the project contains recognized process fields. Opening the geometry leaves the X1C defaults in place.

1. Compare the current and proposed values. All available differences start selected. Clear any you want to keep as they are.
2. Review the skipped fields, then choose **Apply selected**. **Cancel** leaves the plate alone. **Undo** reverses the entire edit.
3. Repeat for any other tabs you want to change. Slice and inspect each plate. Save a new project to retain the applied values. The original review is available only during the import session.

The [reader](studio_process.blood) recognizes 37 global fields across layer height, wall order and count, shells, infill, support, speed and acceleration. Ordinary layer heights are 0.16, 0.20 and 0.24 mm, with a 0.20 mm first layer. A 0.12 mm source stays outside this workflow. A tree support request cannot turn on normal supports. A speed above the target limit is skipped without rounding it down. The overhang slowdown switch and five targets can be reviewed separately. An active or ambiguous filament override, disabled wall detection or multiple extruder values can make the corresponding project settings unavailable. The review leaves out unrecognized fields, printer and material settings, scripts, object and part overrides and existing toolpaths. Check the geometry and the resliced toolpaths independently.

[Studio acceleration review](validation/everyday218/studio_limits.blood) offers positive, whole mm/s² values for normal printing, travel, first-layer travel and printing, both walls, the top surface and sparse infill. A scalar, one string in an array or two identical strings can supply one global limit. Zeroes, percentages, unequal pairs and values above the control range are skipped. Solid infill and short-travel behavior stay with the plate. Review the proposed limits before applying them. Normal printing can lower the effective acceleration for features whose own settings you keep.

For a scripted conversion, list the archive first and choose only keys available in that file. The [CLI and MCP guide](LIVE.md#select-studio-process-values) covers single items, plates and workspaces.

```sh
app=build/engineering-slicer
"$app" studio-parts assembly.3mf > review.json
jq '{process: .settings.process, process_changes}' review.json
"$app" studio-parts assembly.3mf --source-plate 2 --whole-plate true \
  --source-sha256 "$(jq -r .source_sha256 review.json)" --studio-settings walls \
  -o reviewed.3mf
"$app" check-project reviewed.3mf --plate supertack
```

## Review Studio object settings

Open a Studio 3MF, then go to **Prepare → Process → Objects** and select a part. When the source specifies wall loops, sparse infill density or a supported part speed, the green panel shows the Studio plate and object number. Opening the file alone keeps the new plate defaults.

- **Use on part** copies one value to the selected instance. This lets two copies of the same mesh use different settings.
- **Apply Studio settings** copies wall loops and infill density across the active plate in one undo step. Review any locks or conflicting overrides first. An explicit 0% means no sparse infill. Missing fields inherit the plate settings.
- **Apply Studio speeds** copies outer wall, inner wall and sparse infill speeds across the active plate. If one copy already has a different explicit speed, review it first. **Replace** changes that single speed on the selected copy.
- **Slice plate** to inspect the result. Saving retains the applied overrides. Reopen the original Studio file to see the suggestions again.

To check a transfer, select the copy in **Preview → Objects** and choose **Show outer wall speed**. Compare the part target with the commanded feed. Layer 1 keeps its own settings. Height ranges, flow limits, overhangs and cooling can change the result. The [linked posts example](validation/everyday218/README.md#transfer-studio-object-speeds) compares two plates with and without the imported speeds.

The [importer](studio_strength.blood) accepts 1–16 wall loops and 0–100% sparse infill at the object level. [Speed import](studio_object_speeds.blood) accepts absolute values in mm/s with up to three decimal places on a standard single-spool X1C SuperTack PLA plate. Limits are 5–200 for outer walls, 5–300 for inner walls and 5–270 for sparse infill. Percentages and Auto need manual review. Duplicate, invalid and per-volume values carry a reason. They block a batch that requests that field. Other valid fields remain available individually. [CLI, MCP and live control](LIVE.md#select-studio-object-values) can review and apply the same settings.

## Open all Studio plates

In the running Mac app choose **Open** and select a multi-plate Studio 3MF. Use **Open all plates** to create a new unsaved workspace. Each source plate gets a tab in file order. Its label retains the Studio number and a short valid name when available. **Save project** writes an editable `.esplates` file. **Slice all** checks the result one plate at a time.

Choose **Open all plates** to keep relative positions. Each layout is centered as a group. If clearance or print margins prevent that, **Arrange all** lets the importer move objects in XY or turn them about Z. Review the moved and turned counts under **Objects** for every tab. Cancel or a failed conversion keeps the previous document. You can also open just one plate or item.

* Use 2–12 nonempty plates, up to 64 objects per plate and one filament slot per plate. Each plate uses the same X1C 0.4 mm, Generic PLA slot 1 and Cool Plate SuperTack defaults. Studio settings, colors and existing G-code are skipped.
* Copies of a root object with matching linear transforms share geometry on their plate. Tabs are independent. Painted faces, modifiers, mixed slots within a plate, invalid geometry or an oversized workspace can prevent conversion.
* A successful import still needs review. The initial conversion report is available in that session. The saved workspace keeps the resulting geometry, labels, settings and edits. Keep the Studio file for the source data.

See the [reproducible two-plate example](validation/everyday218/README.md#import-both-studio-plates) for CLI and MCP comparisons.

## Open one Studio plate

Use **Open** in the running app. For a Studio archive with multiple plates, choose **Previous plate** or **Next plate**, then **Open whole plate**. The chooser also handles ordinary one-slot projects with a single listed item. To isolate a component, use the item row and choose **Saved pose** or **Model axes**. Cancel keeps the existing document.

**Open whole plate** centers the layout as a group and keeps the relative spacing, orientations and scale. Copies of one root object with matching linear transforms share a mesh. **Process → Objects** shows the source plate, item and mesh counts, unit conversion and filament mapping. Save under a new name. This creates one editable plate.

If parts overlap or sit outside the printable area, try **Open & arrange** in the same chooser. It can shift the group, move individual parts or turn them in 90° steps around Z. It preserves scale, the face on the bed and links between copies. **Objects** shows how many parts moved or turned. If the search fails, you can still open one item or cancel.

The conversion uses X1C 0.4 mm, SuperTack and Generic PLA in slot 1 with flow and wipe limits. By default it skips Studio process settings and G-code. Review [global process values](#review-studio-project-settings) and [object settings](#review-studio-object-settings) separately. Whole plates need 1–64 items sharing one source slot, a common bed plane and adequate clearance. Unsupported modifiers, painted faces, mixed slots or invalid layouts can block import. Review the new slice before export.

```sh
build/engineering-slicer studio-parts assembly.3mf
# Use the plate number and source_sha256 from that listing.
build/engineering-slicer studio-parts assembly.3mf --source-plate 2 --whole-plate true \
  --source-sha256 "$digest" -o editable.3mf
build/engineering-slicer check-project editable.3mf --plate supertack
```

To allow rearrangement, add `--refit true` to the whole-plate command and choose a fresh output name. Inspect `plate_import.placements` for the before and after centers. For a missing outline, use the object number and layer from Preview to inspect a saved single-spool plate.

```sh
build/engineering-slicer probe-walls editable.3mf --part 2 --layers 1,2
```

## Check a missing tip without rotating the part

Keep the original orientation and choose **Process → Global → Quality → Advanced → Detect thin tips**. You can also search for **missing tip**. Slice again and check the project. In Preview, choose **Show** on **Experimental thin tip** to see the first narrow move and the layer below. Check the minimum coverage and largest gap. Undo returns to the prior setting. The option starts off. Enabled editable 3MFs require a reader for project version 7.

This is a limited experiment for single-spool X1C, 0.4 mm, SuperTack, stock PLA and Classic walls at 0.20 mm with a 0.42 mm outer width. It tries one otherwise empty final cut per part. Each of up to eight separate convex strips must fit one line 0.240–0.378 mm wide and 0.8–32 mm long. The rounded footprint must fit inside the cut and the material below it, cover at least 90% of that strip and leave no point more than 0.50 mm away. The slicer checks continuous backing under the centerline and verifies the emitted moves. It caps the speed at 15 mm/s. A skipped cut still holds checked export. Narrow extrusion has no physical qualification. These area and distance estimates describe nominal geometry only.

Try the [upright wedge](validation/everyday218/README.md) with `--thin-tips true` on export or `thin_tips` set to true over MCP. It reaches layer 40 instead of 39. The setting is excluded from Studio reference comparisons.

**Rebuilt outer walls** is a separate warning. When both motion limits are enabled, the ordinary X1C path can retry an unresolved compound outline by subtracting disks swept along its edges. Inspect the first repaired layer and any skipped loops, unsupported spans and outline warnings before considering the file. A successful clearance check only covers the tested paths.

## Inspect skipped wall loops

In **Preview → Slicing Result**, look for **Skipped inner loops** or **Skipped outer loops**. Select **Show** and use **Prev** and **Next** to visit only those loops, including ones on other parts and layers. The pink crosses mark vertices of rejected centerlines. The ring identifies the focused mark. With an uncovered mark, a dashed line ends at the nearest planned model bead.

Wall 1 is the outside pass. Wall 2 is the next pass in. The requested inset measures from the source section to the intended centerline. A small return can fold back on itself when the slicer tries that inset. For each skipped loop, the card distinguishes three questions.

* Was the marked point inside the source section?
* Does another planned model bead cover it? If the point is inside and uncovered, how far away is the nearest bead edge?
* Can the slicer establish coverage across the entire bounding box of the rejected loop? A covered point alone leaves this uncertain.

A covered box can explain a skip. It cannot establish the strength or accuracy of the whole feature. This review uses the planned paths and nominal widths. Flow, actual extrusion, fitting tolerances and the rest of the part still need review. Warnings stay visible and export decisions are unchanged. [Compare the two synthetic examples](validation/everyday218/README.md#compare-skipped-inner-and-outer-loops) or inspect the [machine-readable measurements](LIVE.md#skipped-wall-measurements).

## Inspect first-layer contact

In **Preview → Slicing Result**, choose **First layer** to see the plate from above. A red pin marks a source island with no planned model bead. Click **2 missing** on the [two-foot example](validation/everyday218/README.md#inspect-two-missing-contacts) and use the arrows to visit each foot. Toggle **L1** and **L2** to compare the paths at the same position. Red marks the layer one source on both layers. The card shows the part number, a source vertex, the outer loop area and an upper bound on its narrowest width. **First layer** returns to the overview and **Fit** leaves the inspection.

Choose **Coverage** beside **First layer** to compare the first source section of the selected part with its nominal model beads. Use the arrows to change parts. Teal shows the planned footprint. Pink marks uncovered source and purple marks beads extending past the shape. The percentage uses only the overlap. The area next to **Model contact** includes the purple portion. A rim of pink can be intentional when compensating for elephant foot. Click **Smallest** or **Inspect patch** to fit a connected patch. The arrows on the **Patch** row step through the footprints in order of increasing area and wrap around. The part arrows above switch objects. **Fit part** restores the whole object. Choose **First layer** to see brim, skirt and support again.

**Find a foot with little or no contact.** In **Coverage**, choose **Least covered region**. When some regions have no planned model bead, the button reads **No bead** and shows how many. A region is a connected area of the original section. A patch is connected plastic in the planned first layer. One patch can bridge two regions, and a foot with no plastic has no patch.

Use the **Region** arrows to visit the original areas from lowest to highest percentage covered. The card gives the area of the region, the portion covered by model beads and the remaining gap. A crosshair marks the midpoint of the widest uncovered horizontal span. If every sampled span is covered, the marker is on the region. **Fit part** returns to the comparison. On the [tapered feet](validation/everyday218/README.md#measure-planned-first-layer-contact), choose **No bead · 2 of 4**. The first two stops are the 0.2 mm strips at X 123 and 133 mm. Reducing elephant-foot compensation increases the contact on the two broad piers but leaves both narrow feet uncovered.

Try [ContactComb.obj](examples/ContactComb.obj) upright with Z up. Its twelve feet are deliberately out of order. Choose **Smallest**, then go back once to jump to the largest. The crosshair marks a sampled point on the selected footprint. **Bounds** gives the width and depth of its box. **On source** and **Outside source** divide its contact area into the portions inside and outside the original first-layer section. The patch count excludes feet with no bead at all. Look under **missing** for those.

**Prepare cutter** gives the shortest estimated distance from this footprint to the 18 × 28 mm front-left corner reserved in Prepare. Zero means the footprint touches or enters the zone. This uses the nominal model bead strips. It excludes machine shifts, nozzle travel and adhesion paths. Use **Check project** for motion checks. Preview can browse the smallest 4,096 patches per part and shows a notice if there are more.

**X1C estimate** shows how the patch sits relative to the machine after the 2 mm shift toward the front. The gold dot marks the sampled strip corner nearest the cutter. **Cutter** gives its distance to the reserved zone. **Edge** is the smallest signed distance to the machine limits. Negative values mean the estimated footprint extends past a limit. These figures cover the selected model patch. Use **Bed paths** to inspect brim, skirt or support separately.

To [compare settings](validation/everyday218/README.md#measure-planned-first-layer-contact), check the plate, change **Quality → Elephant foot**, slice and check again. The comparison with the previous checked step includes the change in model contact summed over parts. On the two-foot example, removing 0.15 mm of compensation increases estimated contact by 8.36 mm² while leaving both missing feet. Undo, slice and check to restore the control. The 0.04 mm sample spacing can miss narrow features. Coverage is an estimate of the planned shape and does not certify adhesion.

A **Missing first-layer island** warning means a positive contour’s bounding box misses every individual model bead box on that object. A long diagonal or arc can hide a gap because its box covers empty space. A missing edge distance measures something different and can be much larger than the island. Use **Check project** for a full review. The wall probe above checks outer walls only. Adhesion remains unverified.

### Inspect brim, support and skirt

In **Preview → Slicing Result → Coverage**, choose **Bed paths**. The map fits the selected object's layer-one paths. Teal shows model beads, amber shows brim, blue shows support and purple shows skirt. Choose a role to isolate it. **All paths** brings them back. **Coverage** returns to the model and source comparison. The part arrows switch objects and return to that comparison.

**Combined** measures the union of model, brim and support footprints for this object. **Beyond model** is the extra footprint from brim and support. Both ignore the skirt. Each individual row measures its own footprint, so two rows can include the same area. Measurements describe the planned line widths on the bed. They cannot tell you how strongly a brim is attached or how easily support will come away.

On an isolated role, the crosshair marks the point on the sampled strips nearest the X1C cutter zone. **Machine gaps** uses the exporter's 2 mm Y shift. **Cutter** measures the distance to the 18 × 28 mm machine corner. Zero includes overlap. **Edge** is the smallest signed margin to X 4–250 or Y 20–247 mm in machine coordinates. A negative margin means part of the planned bead footprint crosses the boundary. These estimates exclude travel, startup lines and command rounding. Use **Check project** to inspect the program.

Try [the skirted rail](validation/everyday218/README.md#compare-first-layer-speeds) to compare model and brim, or [the ledge](validation/everyday218/README.md#inspect-the-top-support-interface) to isolate support. On SuperTack you can also [combine an outer brim with standard support](#use-an-outer-brim-with-support). A missing role means that object has no measured paths of that type. If the additional paths exceed the measurement budget, the role breakdown is unavailable and the model map stays separate.

### Use an outer brim with support

For a single-spool X1C plate with the 0.4 mm nozzle, Generic PLA and SuperTack, choose **Support → Enable support** and **Others → Bed adhesion → Outer**. You can turn these on in either order. Start with a 2 mm brim and 0.10 mm object gap on the [ledge](examples/ledge.obj). A skirt can surround the model and the support base together.

**Slice plate** and inspect layer 1 under **Preview → Slicing Result → Coverage → Bed paths**. Select **All paths**, **Brim** or **Support**. When the support base interrupts a brim, the plate total tells you how many millimetres of brim path were removed. Use [Show footprint](#compare-first-layer-footprints) in a process trial to see the added and removed areas before applying the change.

The slicer gives the support base priority. It removes short, disconnected brim fragments and keeps the full brim where no support prints on the bed. A trimmed brim can have several open runs. If the outer outline cannot be formed, the brim disappears entirely or the clearance check fails, slicing stops. Inspect the base and adjust orientation, spacing or adhesion. [Case 106](validation/everyday218/README.md#check-outer-brims-with-support) covers a ledge and a post. Complex bases with multiple islands, supported contour nesting and physical adhesion still need work.

The [public example](validation/everyday218/README.md) builds a two-plate fixture. Omit the output option for an inspection without saving.

## Prepare several parts

Select one part in **Prepare**. Use the toolbar above the bed or press **R** for Rotate, **S** for Scale or **F** for Lay on face.

- **Rotate** by dragging an X, Y or Z ring. Shift snaps to 15° increments. For an exact angle, choose the axis and enter signed degrees.
- **Scale** uniformly by dragging a corner. Shift snaps to 5% increments. You can also type one final dimension in mm or a percentage and set the up axis, quarter turns and XY center.

Check the shape on the bed and the dimensions on the left. **Apply** or Return commits one undo step. **Cancel** or Escape drops the preview. An agent can show you a [proposed edit](LIVE.md#preview-a-transform-together) in these same controls.

### Reinforce a height range

Select a single unlocked, printable part in **Prepare → Process → Objects** and choose **Add height range…** below the part settings. You can also right-click the part. Set **From** and **To** in mm above the bed. Enter wall loops, sparse infill percentage or [local speeds](#change-speed-in-a-height-range). Leave a field blank or press **Part** or **Global** to inherit its current value. Review the layer numbers, then **Apply range**. Each range has **Edit** and **Remove** controls. Each change is undoable.

The range includes layer centers at or above **From** and below **To**. Adjacent ranges can meet at one boundary. On a 0.20 mm plate, 4–8 mm covers layers 21–40. In Preview, select the object and click **Show L21–40** to set both layer sliders. Check the first new inner wall and the paths underneath it. The part keeps the same schedule of layer heights.

Try [Post.obj](examples/Post.obj) Z up with four loops and 45% infill from 4 to 8 mm. The first extra wall on layer 21 crosses a gap. Choose **Reinforce layer 20 below…** to open a separate editable one-layer range with 100% infill. Apply it and slice again. On this post the isolated wall warning clears. On the [recessed rail](examples/bolt-rail.obj) even 100% infill on layer 20 leaves a warning. Review each result before deciding what to keep.

```sh
steps='[{"action":"height-range","value":"4-8:walls=4,infill=45"},{"action":"height-range","value":"3.8-4:infill=100"}]'
build/engineering-slicer export examples/Post.obj --machine x1c --plate supertack \
  --orientation z --limit-flow true --limit-wipes true --plate-actions "$steps" -o post-ranges.3mf
```

Use up to 16 nonoverlapping ranges per copy on a standard fixed-height 0.4 mm X1C SuperTack PLA plate. Z limits stay relative to the bed after transforms. Recheck them after resizing or changing orientation. Changes that leave a range above the part or without a layer center are refused. Remove ranges before cutting, splitting or merging the affected object. Build 315 or later retains ranges in editable projects, workspaces and recovery history. [Live commands](LIVE.md#edit-a-height-range) can apply several changes in one step.

### Change speed on one copy

In **Prepare → Process → Objects**, select one unlocked copy and choose **Edit part**. Set **Outer wall**, **Inner wall** or **Sparse infill** in mm/s. Choose **Apply to part** and slice again. A dot marks a copy with overrides. On a standard single-spool X1C SuperTack PLA plate, each field follows Global until you enter a value. **Use Global** restores one field. **Reset part settings** clears wall loops, infill density and all three part speeds. Height ranges stay in place.

For example, slow one copy while keeping its neighbor at the plate settings. Give the first copy a slower outer wall from 4 to 8 mm above the bed.

```sh
steps='[{"action":"object-process","value":"outer-speed=24,inner-speed=34,sparse-speed=44"},{"action":"height-range","value":"4-8:outer-speed=20.5"}]'
build/engineering-slicer export examples/Post.obj --add examples/Post.obj \
  --machine x1c --plate supertack --orientation z --limit-flow true --limit-wipes true \
  --plate-actions "$steps" -o post-speeds.3mf
```

In **Preview → Objects**, choose **Show outer wall speed** to find a move using the part setting. Use **Outer wall** under the range to find its first affected move. The part still supplies the inner wall and sparse infill targets within that band. The [two-post comparison](validation/everyday218/README.md#check-speed-overrides-on-one-copy) isolates these edits by disabling shared cooling. Leave cooling enabled for ordinary slicing.

Part speeds require Build 388 or later, project version 15 and recovery version 16. Projects without part speeds keep their previous format.

### Change speed in a height range

To slow the outer wall around a shoulder, select its object and open **Process → Objects → Add height range…**. Enter **From** and **To** in mm above the bed. Clear the suggested wall count with **Part** if you only want to change speed. Under **Speed**, set **Outer wall** and leave the other fields blank. Choose **Apply range** and slice again.

| Field | Target in mm/s |
|---|---|
| Outer wall | 5–200 |
| Inner wall | 5–300 |
| Sparse infill | 5–270 |

Each field accepts up to three decimal places. **Part** or **Global** clears the field and shows its inherited target. Keep at least one override or remove the entire range. Layer 1 uses the first-layer settings. Support, bridges and solid surfaces keep their own rules. The local targets are subject to flow limits, overhang slowdown and cooling. Minimum layer time is shared across the plate. Slowing one part can allow another part to move faster. The final wipe can also change the next layer’s cooling time.

In Preview, choose the part under **Objects**. Use **Outer wall**, **Inner wall** or **Infill** below the range to jump to its first matching extrusion. The selected move shows the height range, global speed, local target and available G-code feed. A band inside a solid shell may have no sparse infill to show. Use **Changed → Effective settings → Speed** to compare the source at different layers.

The [two-post example](validation/everyday218/README.md#check-speed-overrides-on-one-post) compares all deposits with shared cooling on and off. Editable projects with range speeds alone require version 14 and recovery histories require version 15. Build 387 reads both. Older wall and infill ranges retain their previous encoding.

### Scale several objects together

In Prepare, ⌘-drag a box around two or more parts, then press **S** or choose **Scale** above the bed. Drag a corner, hold Shift for 5% increments, or enter a percentage of the current selection. **X**, **Y** and **Z** set one overall dimension in millimeters. All three dimensions and the spacing between centers scale by the same factor. Each base stays on the bed.

Choose **Independent** to set the overall X, Y and Z dimensions separately. Drag an axis grip or enter a dimension in mm. Shift snaps a drag to 1 mm. An untouched field keeps its original precision. **Reset sizes** returns to the original dimensions. Unequal scaling can turn a circular hole into an oval.

Choose **Selection center** to keep the group centered, **Object #** to hold the first selected object's center, or **Plate center** to scale around the middle of the bed. The sidebar shows each part’s resulting scale or size and its XY center. Check the preview and press Return to apply everything in one undo step. Escape cancels.

On the [two-post example](validation/everyday218/README.md#scale-linked-posts), the original span is 72 mm. Enter **108** under X to make both posts 50% larger while keeping the separate bridge fixed. The posts keep their source link and individual wall and infill settings. A lock, insufficient spacing, excess height or a bed conflict can block the edit. Adjust the value or cancel to change the selection.

To [widen those posts without changing their depth](validation/everyday218/README.md#resize-linked-posts-independently), start from the original 72 mm span. Select **Independent**, set X to 108 and Z to 8, and leave Y untouched. The posts become 18 × 20 × 8 mm with centers at X 83 and 173. They still share a mesh. Unselected copies keep the original mesh. Rotated copies split into separate sources only when they need different changes along the source axes.

### Measure a model

In Prepare, choose **Measure** above the plate or press **U**. Click points A and B to see their 3D distance and signed changes along the plate axes. Add C to read the angle ABC at B. You can cross between objects, drag to orbit, pan and zoom between picks. **Remove last** corrects one pick. **Clear** starts over. **Done** or Escape leaves Measure without editing the plate or adding undo steps.

* **Auto** tries a vertex, midpoint or edge near the pointer and falls back to a point on the visible surface. Use **Vertex**, **Midpoint** or **Edge** to choose explicitly on the triangle under the pointer. Flat triangulation seams are excluded from edge picks.
* **Surface** shows the smaller angle between the two selected planes. For parallel faces the perpendicular separation can be shorter than the distance between your clicks.
* **Circle** fits a complete circular rim and marks its center. Click the material beside the rim. Zoom in or orbit slightly to expose the edge of a recess. Two picks show center distance. **Nearest rims** gives the shortest 3D distance between two parallel fitted circles. For concentric circles on the same face this is the shoulder width.

Try [bolt-rail.obj](examples/bolt-rail.obj) with −Z up. Look down from Top. The two outer counterbores have 8.4 mm rims with 36 mm between centers and 27.6 mm between rims. On the middle opening compare the 8.4 mm entry and the recessed 4.4 mm passage. Expect 4 mm along Z. These are model measurements. Review actual deposited paths in Preview and check printed fit separately.

[Repeat a measurement](validation/everyday218/README.md#measure-two-placed-posts) with `plan --measure` or [show it in the app](LIVE.md#measure-in-prepare).

### Set independent dimensions

Select one part and press **S**. **Uniform** keeps the proportions. Choose **Independent** to type X, Y and Z sizes in mm or drag a red, green or blue grip. Shift snaps a drag to whole millimeters. Each percentage compares the proposed dimension to the current part. An edge-on axis may have no visible grip. Orbit the view or type its size.

Check **Current** against **Preview**. **Reset sizes** restores the starting dimensions. **Apply sizes** changes only this copy, holds its XY center and seats its base on the plate. One Undo also restores the original copy links. The part retains its uniform scale setting on the resized mesh. The independent controls use the committed pose. Apply any orientation change first.

**Check holes and fit.** Changing one axis stretches every feature along it. A circular opening can become oval and drop out of the round-hole report. Re-slice and inspect the actual walls. The [linked elbow example](validation/everyday218/README.md#resize-one-linked-elbow) shows how to change the width and height while keeping the depth.

### Nest parts with a skirt or brim

Open [NestingElbow.obj](examples/NestingElbow.obj) Z up on a single-spool X1C SuperTack plate. With supports off, duplicate the elbow and select **Objects → Auto arrange**. Allow quarter turns and choose a 4 mm gap. The two 160 mm elbows fit with one turned 180°.

Try **Outer** with 2 mm width, a 0.1 mm object gap and one skirt loop at 2 mm. If the current placement is too tight, choose **Arrange & apply** to move the parts while keeping their rotations. Undo restores the previous positions and settings together. In this example the required gap between models grows to 11.4 mm. The Objects panel reports the minimum for the current settings.

Slice and inspect layer 1 in Preview. On nested plates the slicer checks the width of the generated paths against the machine limits and requires 2 mm between each part’s skirt or brim and the other parts and their adhesion paths. Auto brim size can change after sectioning. Outer brims on concave bases require a single outline and separate loops. If the check fails, increase the spacing or try fewer loops. [Reproduce the checked export](validation/everyday218/README.md#nest-elbows-with-a-skirt-and-brim).

### Arrange without separating a group

In **Prepare → Process → Objects**, select two or more parts and press **⌘G** to name them. Look for **Arrange / Keep named groups** below the selection controls. Choose a minimum gap under **Keep rotations** or **Allow 90° group turns**. This arranges the entire plate. Every named group moves as a unit. Unnamed parts can move independently, including into open space between members. Pin or lock any member to keep its whole group stationary for this operation.

The gap also applies inside each group. If the spacing is already too tight, try a smaller gap. A layout that would require separating members is refused. Undo restores the previous plate in one step. The option applies only to this edit. The ordinary Arrange commands and later manual edits can still move individual parts.

If rectangles cannot fit, the slicer tries interlocking outlines on standard single-spool SuperTack plates with supports off. Skirts and None, Auto or Outer brims are eligible. It checks the complete XY projection of each mesh, including overhangs. A post can sit inside the open corner of an L-shaped bracket. This contour pass reserves 2.5 mm extra around bed edges and the cutter for nozzle lifts. The search is bounded and can miss a layout. Check the actual paths after slicing, especially with Auto brim.

**Grouped** followed by two object numbers means the requested gap conflicts with their fixed spacing. **Fixed** identifies two objects held in place by pins or locks, possibly on other members of their groups. **No fit found** means the search did not find a verified position. Try allowing turns or moving a group to another plate. [Try two interlocking mounts](validation/everyday218/README.md#nest-two-named-mounts) or [reproduce the linked posts and bridge](validation/everyday218/README.md#recall-a-named-selection).

### Mirror and arrange

To make an opposite-hand part, clone the original and select the copy. Choose **Mirror** above the bed, then **X** for left/right or **Y** for front/back. Use **Z** to reverse top and bottom. These are plate axes even when you orbit the camera. The colored frame shows the reflection plane. Click **Show original** and **Show reflection** to compare from the same camera angle. Choose **Apply mirror** or press Return while viewing the reflection. Escape cancels. Undo restores the whole selection in one step. **Flip part** rotates the object and keeps its handedness.

For several objects, ⌘-click the members first. X and Y mirror their layout around the center of the selection bounds. Z keeps every base on the plate. Orange dots mark the previous centers of moved parts. If the reflection cannot fit, the original stays visible and you can try another axis. Unselected copies stay as they were. Check the first layer and supports again, especially after Z. Try the [linked elbow example](validation/everyday218/README.md#mirror-one-linked-elbow) or [review a live proposal](LIVE.md#preview-a-mirror).

**Objects → Clone** finds space near a part. **Grid** makes a spaced array and includes the original. **Copy + fit** duplicates and automatically rearranges the plate. The layout commands under Objects apply to the whole plate. Use **Align** above the bed to edit a selection. Each operation takes one undo step.

For **Lay on face**, select a part and press **F**. Click a face in the viewport or choose a plane by estimated contact area. The amber highlight shows visible contact patches. Check the proposed dimensions and choose **Lay flat**. Inspect the first layer after slicing. A rotation can leave very little on the bed.

Single-object Rotate and Lay on face keep the XY center and create an independent mesh for that copy. Scale and per-part process overrides stay in place. Future axis and rotation controls refer to the new mesh. Undo restores the previous mesh and links. [Reproduce the angled rail](validation/face213/README.md).

To turn several objects together on a single-spool X1C plate, ⌘-click them in Prepare or use the checkboxes under **Objects**. Press **R** or choose **Rotate** above the bed. Choose **Selection center**, the first selected object, or **Plate center** as the pivot. Drag the blue ring in 0.1° increments, hold Shift to snap to 15°, or type an angle such as `-22.5`. Use a magnitude of at least 0.001° and less than 360°. The list on the left shows the proposed centers. A blocked turn shows the original plate and keeps Apply unavailable. Return commits one edit, Escape cancels, and Undo restores the prior geometry and links.

Quarter turns keep the original meshes. Other angles create rotated meshes for the selection. Selected copies that shared a source and up axis stay linked to one another. Unselected copies keep their original source. Settings stay with each object. Each applied free rotation rounds the new mesh coordinates to 32-bit floats. For repeated adjustments, change the preview or undo the last turn first. [Try a 30° turn on two linked posts](validation/everyday218/README.md#turn-linked-posts-by-30).

In Prepare, select a part and choose **Cut**. Enter the height above the bed and choose **Lower**, **Upper** or **Both**. Red marks material to remove. With both pieces kept, green marks the lower piece and blue marks the upper. The lower stays in place and the upper moves to a free spot on the plate.

**Check cut** slices a copy. **Compare flips** tries each way the selected pieces can sit on the bed. Choose a row and use **Preview placement** to inspect it. Review the dimensions, bed faces and warnings. **Apply cut** changes only the selected copy. Slice and check the new plate. One Undo restores the original. [Try the split rail](validation/split217/README.md).

When a tip is too narrow to print, Preview can offer a cut at the last deposited Z. This shortens the model. Use it only if losing that material is acceptable. The original export hold stays in effect until you make an edit and check the result. [Try the wedge and a rail with through-holes](validation/cut216/README.md).

### Lock objects

In **Prepare → Process → Objects**, select a part and choose **Lock object**. You can also right-click the part on the bed or select several parts and choose **Lock selected**. The row says **Locked**. Use **Unlock object** or **Unlock selected** to resume editing.

A lock protects the instance's position, shape, name, print status and object settings. It prevents removal and changes to a linked mesh that would affect it. You can still select, hide or show the part, use it as an alignment reference and change global print settings. To hold a position during automatic layout while allowing manual moves, use **Pin for Arrange**. Unlocking restores any existing pin.

Locks work on standard single-spool X1C plates. Save an editable project or workspace to retain them. Build 269 or newer is required for saved locks, including locks in workspace history. Changing a lock requires a new check before export. The lock itself has no effect on printer moves. [Try aligning two objects against a locked post](validation/everyday218/README.md#lock-a-linked-post).

### Align selected objects

In **Prepare**, select a reference, then Command-click the other objects or use the checkboxes in **Objects**. Click **Align** above the bed or right-click the selection and choose **Align and distribute…**. The first selected [locked](#lock-objects) or [pinned](#keep-parts-in-place-during-arrange) part becomes the reference even when selected later. With several fixed objects, all must already agree on the chosen edge or center.

* To line up the ends of parts of different depths, choose **Y → Front**. **Y → Center** lines up their centers instead. Left and right use X. Front and back use Y. Camera rotation leaves these axes unchanged.
* To even out the gaps between three or more parts, choose **Equal gaps** along X or Y. Each end stays put. A pinned or locked object between the ends divides the row into spans, each with its own measured gap. Spacing uses the outside dimensions of each part on that axis.
* Orange dots show the old centers. The green guide marks the matching edge or centerline. Check the proposed coordinates in the sidebar. Press Return to apply or Escape to cancel. If the layout conflicts with a neighbor or the plate boundary, choose another option. Undo reverses the entire alignment.

This works on standard single-spool X1C plates. [Try it with two linked posts and a bridge](validation/everyday218/README.md#align-against-a-pinned-post) or [propose an alignment in the running app](LIVE.md#align-or-space-selected-objects).

### Keep parts in place during Arrange

In **Prepare**, right-click a part on the bed or its row in **Objects** and choose **Pin for Arrange**. To pin several, Command-click them first. Pinned rows show **Pinned**, including in Preview. Use the same menu to unpin. A mixed selection pins the remaining free members.

**Arrange** holds those positions and angles while it fits the other parts. **Add**, **Copy + fit** and the first-layer fit option also respect pins. An added copy starts free. A grid starts at its pinned object and grows toward positive X and Y. If a layout would move a pin or the search finds no fit, the plate stays as it was. Try a smaller gap, move a part or unpin it. Check actual paths after slicing.

A pin applies to automatic layout on a standard single-spool X1C plate. You can still explicitly move or turn a pinned part, shift the plate inside limits or delete the object. Save a project or workspace to retain pins. Pin changes appear in Undo and require a fresh check before export. [Try the linked posts](validation/everyday218/README.md#pin-one-linked-post).

For mixed parts, try **Objects → Auto arrange**. Pick a minimum gap and keep rotations fixed or allow turns in multiples of 90°. If rectangles cannot fit, the standard single-spool SuperTack workflow can nest projected shapes with supports off, including [skirts and outer brims](#nest-parts-with-a-skirt-or-brim). Add, Copy + fit and Arrange also try nesting with rotations fixed if ordinary rows fail. Undo restores the previous layout.

To keep the original centered, open [NestingElbow.obj](examples/NestingElbow.obj) with Z up and press **⌘D**. The copy shifts 34 mm along each axis, leaving 2 mm between the arms. In Top view, check the overlapping outlines and the **Nested parts** note. Slice and review the first layer before export. **Clone**, **Clone selection** and transfers between plates use this search without rotating objects. The same support, skirt and brim limits apply.

Try [NestingElbow.obj](examples/NestingElbow.obj) with Z up. Use **Copy + fit**, then choose **4 mm** under **Allow 90° turns**. The second elbow turns 180°. The two 160 mm shapes share a 160 × 196 mm area with 4 mm between the arms. Slice to check the actual brim and toolpaths.

```sh
build/engineering-slicer export examples/NestingElbow.obj --machine x1c --plate supertack \
  --orientation z --limit-flow true --limit-wipes true \
  --plate-actions '[{"action":"duplicate"},{"action":"auto-arrange","value":"4,rotate"}]' -o elbows.3mf
build/engineering-slicer check-project elbows.3mf --plate supertack
```

The requested gap applies to that arrangement. Later manual moves enforce the normal 2 mm part clearance. The search can miss a feasible layout. Large meshes and complex interlocking shapes can exceed the [search limits](BLOOD.md#build-240--projected-clearance).

Use **+ Add** to import several models and arrange the whole plate in one step. To keep placement when a CAD model changes, choose **Objects → Replace mesh**. Select one revised STL or OBJ for the selected part or all linked copies. The up axis, rotation, scale, center, filament and local process settings stay with each instance. Undo restores the previous geometry.

On a single-spool X1C plate, check **X1C print margins** in Prepare. **Shift inside limits** moves the group together when a translation can clear the estimated boundaries. Check brims, supports and actual moves after slicing.

If the model fits but sits close to a machine limit, **Prepare → Global** and **Objects** show **Nozzle lift** with the object number, nearest edge and space available. A circular lift can swing out beyond the model. Choose **Move all** to apply the displayed X and Y offsets in one undoable edit. All objects move together, including unselected ones. A lock or Arrange pin prevents this correction.

The 2.5 mm allowance is an estimate. The warning can appear on a job that would pass. Automatic brims, supports and actual travel still need review after slicing. See the [three-coupon example](validation/everyday218/README.md#check-lift-clearance).

### Inspect nozzle clearance in Preview

After slicing an X1C plate, look in **Slicing result**. When the model motion exceeds a limit, **Motion blocked → Show path** takes you to the first rejected command. Red shows its XY path and gold shows the machine limit. A negative margin means the replay failed. Return to **Prepare** to adjust the plate, then slice and check again. An incomplete replay cannot enable checked export.

Choose **Check project** to add the rejection to the review list. Under **Export held → Nozzle clearance**, choose **Show** to see the same path. On the [rear-edge coupons](validation/everyday218/README.md#check-lift-clearance), the layer 40 lift exceeds the back limit by 0.839 mm. Use **Prepare → Nozzle lift → Move all** to move the group forward 2.5 mm and check it again. The margin should now read 1.661 mm.

On a complete replay, turn on **Travel** for **Nearest** and, when available, **Closest lift**. The card appears automatically below 2.5 mm. The layer and printer coordinates come from the emitted model commands. At the cutter, the margin uses an axis-aligned square around the nozzle. **Conservative arc bounds** marks a bounding corner that can lie off the arc. Startup, purging and shutdown are outside this view.

### Adjust normal support

In **Prepare → Process → Global → Support**, choose **Enable support**. These controls apply to a standard single-spool X1C 0.4 mm PLA plate on SuperTack. You can edit them with support off. They take effect when enabled. Enter **0** for Auto on the threshold, top Z distance, XY distance or base spacing. For interface layers, 0 means off. For interface spacing, 0 means no nominal gap. Choose **Reset** to restore the reference value.

| Setting | Range | Effect |
|---|---|---|
| Threshold angle | 5–80° in whole degrees | Measured from horizontal. Higher thresholds include steeper slopes. Auto uses the 45° rule. |
| On build plate only | Off or On | Keep straight columns that can reach the bed through every layer. Off allows starts above the model. |
| Top Z distance | 0.08–1.2 mm | The caption shows the gap rounded up to full layers. At 0.20 mm, entering 0.31 leaves two layers or 0.40 mm. Auto leaves one layer. |
| Bottom Z distance | 0–1.2 mm | Space above an existing shelf. Positive distances round up to whole layers. The default 0 starts support directly on the shelf. |
| Support/object XY distance | 0.2–1.5 mm | Horizontal clearance between support and model. Auto follows the normal line width. |
| Base pattern spacing | 0.1–5 mm | Clear space between parallel base lines. At 0.42 mm width, 2.5 mm spacing gives 2.92 mm between centers. Auto follows three line widths. |
| Top interface layers | 0–6 whole layers | Replace sparse fill immediately under the release gap. Default 0 keeps the original sparse supports. |
| Top interface spacing | 0–2 mm | Nominal space between lines. The default 0.20 mm gives a pitch of 0.62 mm with a 0.42 mm line. |
| Bottom interface layers | 0–6 whole layers | Dense fill just above the shelf gap. Default 0 keeps sparse support. |
| Bottom interface spacing | 0–2 mm | Clear space between rows. Default 0.20 mm. Zero requests solid spacing. |

### Start support on a printed shelf

In **Prepare → Process → Support**, turn on **Enable support** and clear **On build plate only**. Set **Bottom Z distance** for the gap above the part, then set the layer count and spacing for the bottom interface. The controls apply to starts above the model. A support rising from the bed keeps its original start. On short columns, printable top interface lines take priority where the two interfaces overlap.

Open the [stepped part](examples/support-step.obj) with Z up. At 0.20 mm layer height, use a bottom distance of 0.31 mm, two layers at each end and bottom spacing of 0.10 mm. **Preview → Slicing Result → Bottom interface → Show** frames the blue lines on layer 13. **Next** shows layer 14. The [checked example](validation/everyday218/README.md#check-support-above-a-shelf) leaves layers 11 and 12 clear of support. Check the first rows carefully. A larger gap can leave the base unsupported. Release and surface finish still need physical testing.

Custom bottom settings require at least editable project version 13, recovery version 14 and preset recipe version 11. Older presets leave these settings alone. Projects without the three fields retain the original zero gap and zero bottom interface layers.

In **Preview → Slicing Result**, use **Top interface → Show** and **Next** to inspect the teal lines in Line Type view. The Support filter controls the base and interface together. The interface follows individual roof regions and respects **On build plate only**. On narrow strips it can turn along the strip. Some roofs leave room only for the support perimeter. In that case no interface lines appear. [Inspect the ledge](validation/everyday218/README.md#inspect-the-top-support-interface) to compare spacing and check the layer above the last support. Crossed lines can increase the measured support gaps. Inspect them before considering a print.

Use **On build plate only** to avoid starting support on the model. Slice and check again. **Support clipped** shows where the setting cuts back a region. **No support left** means there are no remaining support paths on the plate, even though **Enable support** is on. Choose **Show** to see the largest omitted area outlined in orange above the preceding layer. Check the overhang before exporting. [Compare three floor shapes](validation/everyday218/README.md#restrict-support-to-the-build-plate).

Explicit spacing aligns the grid through the wider first layer, where the clear space may be smaller. Auto preserves the original layer-specific pitch. Compare the [supported ledge](validation/everyday218/README.md#adjust-support-under-the-ledge) and [45° ramp](examples/SupportRamp.obj). On the ramp, compare thresholds of 30° and 60°. Inspect support paths and wall contact separately in Preview. Larger gaps can leave a roof unsupported. No setting guarantees physical removal or fit.

### Brush individual triangles

Open **Seam painting** under Quality or **Support painting** under Support. Choose **Fill** to keep the original connected surface picker, or **Fine**, **Medium** or **Wide** to drag across visible triangles on the selected copy. The highlight shows which entire triangles will change. Zoom in to pick smaller features. On a coarse model even a tiny click can cover half a wall.

Start on a side wall for seams or an underside for support. Drag from empty space to orbit. Release to commit one stroke. Escape during a stroke cancels it and leaves the tool open. Undo after a stroke restores the prior marks and exits painting. **Erase** uses the same brush size. Other visible objects shield the active one. Hide an obstructing part in Prepare before starting the tool.

Try [ledge.obj](examples/ledge.obj) with Z up and support enabled. Choose **Bottom view → Enforcers only → Fine**. Click inside one triangle of the long underside. After **Done**, slice and inspect the first support layer. Compare it with the other half in the [archive walkthrough](validation/everyday218/README.md#verify-individual-triangle-paint). For this comparison the unused half is deliberately unsupported. Keep it for preview only.

### Paint a seam on one part

Select one unlocked, printable part in **Prepare → Process → Global → Quality → Seam → Seam painting**. With **Fill**, drag to orbit. Click a side face to mark its whole connected flat surface. **Prefer** colors it cyan and **Avoid** colors it orange. Use **Erase** for one patch, **Clear seam painting** for the current copy, or **Undo** for the last click. Choose **Done** to leave the brush. For a smaller area, [paint individual triangles](#brush-individual-triangles). Slice the plate, turn on **Seam** under **Slicing Result**, and use Shift → to visit starts in print order.

Try [Post.obj](examples/Post.obj) with Z up. Choose **Front** and paint that side with **Prefer**. On layer 100 the fifth deposit should start the outer wall on the front left. The [archive check](validation/everyday218/README.md#verify-painted-seam-starts) follows all 400 layers. To compare two linked copies with opposite preferences, open the editable project produced by

```sh
build/engineering-slicer export examples/Post.obj --machine x1c --plate supertack \
  --orientation z --copies 2 --limit-flow true --limit-wipes true \
  --seam-paint '1:prefer,5;2:avoid,5' -o posts.3mf
```

The setting influences existing vertices of outside walls on layers that intersect the marked face. Avoid takes priority at a shared corner. The global start wins ties and remains in force when no better vertex exists. Inner walls and holes keep their usual starts. The brush cannot force a start halfway along a straight edge. A face rotated flat has no wall to mark.

Seam paint is per instance on standard single-spool 0.4 mm X1C PLA SuperTack plates. Marks follow the source triangles when moving, rotating, mirroring or resizing the part. [Review a replacement](#keep-support-and-seam-painting-on-a-cad-revision) to retain matching marks. Clear them before cutting or merging the marked geometry. Keep the editable project or workspace in Build 314 or later to retain the marks. These marks use Engineering Slicer metadata and do not import Studio brush strokes.

### Paint support on a part

In **Prepare**, select one object, turn on **Process → Global → Support → Enable support** and click **Support painting**. The button also appears above the plate when there is room. Drag to look underneath the part. Use **Block** (red) on a bore ceiling, **Enforce** (green) on an overhang or **Erase** to remove a mark. **Fill** marks the connected flat surface under the pointer. [Drag a brush](#brush-individual-triangles) across a curve or pick a single triangle. Use **Done** or Escape to leave painting, then slice and check the Support paths in Preview.

**Automatic** uses the threshold plus the painted changes. **Enforcers only** requests support exclusively under green surfaces on this copy. Without green marks, this setting removes all support for that part. **Clear paint and restore automatic** resets both. Turning global support off makes marks inactive and retains them. A mark requests or blocks support at a roof. It does not carve a hole through every column below it. Enforcers still respect model clearance, top distance and build-plate-only placement. A request can produce no paths.

[Try the bracket](validation/everyday218/README.md#keep-a-bore-clear). In a front view, tilt the part until you can see the ceiling of the opening. Block the flat center of that ceiling. Check layers 48–49 for an empty bore and 78–79 for the ledge interface. Blocking a surface leaves bridging to the model toolpaths. Inspect the unsupported span before using it.

Marks are local to the instance and stay with its source triangles through placement and ordinary transforms. A triangle that turns upward no longer requests support. Use [reviewed replacement](#keep-support-and-seam-painting-on-a-cad-revision) to keep matching marks. Clear them before cutting, splitting or merging. Save the editable 3MF to retain marks in Engineering Slicer. Painted projects require Build 279 or later. Studio support annotations, subtriangle painting and tree supports are outside this tool.

**Others → Bed adhesion** controls the brim, skirt, initial perimeter and fill speeds, and support switch on ordinary X1C plates with a 0.20 mm first layer. If the new margins need more room, return to Prepare. **Arrange & apply** is offered when a new layout works. This moves parts without rotating them and takes one undo step. [Reproduce the mixed plate](LIVE.md#arrange-and-check-a-mixed-plate).

If Preview flags a skipped top cut, choose **Inspect tip**. The pink line shows the skipped section over the last deposited layer. **Try nearby angles** screens 36 small rotations. **Wider angles** screens 20 rotations from 22.5° to 90° around X and Y. Both work on a selected object with multiple solid components. They rank the first and last cuts only. Choose **Check** for one rotation or **Check all** for every remaining row. Both run in the background on a copy. **Cancel comparison** discards the unfinished batch and keeps any earlier results. A missing tip holds checked export even when a taller object fills every layer. Review end gaps, openings, isolated walls and skipped loops. A held choice identifies the first layer with unresolved wall clearance when available. **Apply** uses one undo step. Slice and check again. [Try the wedge example](validation/tip214/WEDGE.md).

**Follow a hole through a rotation.** In Preview, check the plate and select a diameter in **Openings**. Choose **Wider angles** or **Try nearby angles**, then **Check** a rotation. The left panel compares estimated diameters on the same axis, even if it turns horizontal. A simple two-step opening shows separate shaft and recess rows. After **Apply**, slice and check again. Under **Rotated opening**, click either original ID to inspect its limiting move. [Try the three-hole rail](validation/everyday218/README.md#track-a-stepped-opening-through-a-rotation).

These estimates cover the sampled length of each region. Near a shoulder, a single overlapping layer can reduce the estimated recess diameter substantially. Inspect the limiting move before deciding. Physical fit and fastener access remain unverified.

**Compare bed contact before applying a rotation.** On a sliced plate, the angle panel shows **Current** and **Trial** footprints at the same scale. Teal is planned first-layer model extrusion. Red is uncovered source and purple is extrusion outside the source. Compare contact area, the fraction of the first cut covered and the number and size of separate patches. A rotation can increase contact while leaving a larger fraction uncovered. The estimates exclude supports, brims and skirts and cannot predict adhesion. After all checks finish, available choices appear first with their original numbers.

Choose **Quality → Compare layer heights** to see estimated time, material and the largest part height error for 0.16, 0.20 and 0.24 mm. The first layer stays at 0.20 mm. Requested layer counts stay fixed. A shell thickness minimum can increase the effective count. **Apply** changes the height in one undo step. Slice again and check the project before exporting. [Try the rail comparison](LIVE.md#compare-layer-heights).

Use **Strength → Compare plate settings** to try wall count, infill or supports on the current plate. Review both estimates and warnings. **Keep current** dismisses the result. **Apply trial** makes one undoable edit and requires a new slice and project check. The [offline example](LIVE.md#compare-process-settings) also works through CLI and MCP.

### Compare and share process presets

Open **Process → Global → Presets**. Choose **Save preset as…** to name a portable `.esprocess` file. Use **Open preset…** to review it on another plate. For a saved local slot choose **Compare**. Clear a checkmark to keep the plate’s current value, then choose **Apply preset**. One Undo restores the preceding process. **Back** leaves the plate unchanged.

Choose **Preset library…** to keep up to 64 named processes on this Mac. Enter a name and click **Save current**, or choose **Import…** and select one or more `.esprocess` files. Search for a name, layer height or pattern. Combine words such as `0.20 grid speeds` to find a preset with speed overrides. **Compare** shows the proposed changes, **Export…** saves the stored settings to a portable file and **Remove…** deletes only the local entry after confirmation. These controls also work before adding the first model to a new plate.

The library keeps snapshots in `~/Library/Application Support/Engineering Slicer/Processes/library.json`. It loads only when opened. A matching name, ignoring case, asks for replacement. If several names conflict, import those files separately. An invalid file stops the whole batch. Use **Refresh** after changing the library in another window. Library changes leave plates, the four numbered slots and the original files alone.

Try [Post shells](examples/Post-shells.esprocess) on the Y-up [Post](examples/Post.obj) with a standard X1C, 0.4 mm, SuperTack and PLA. Look for top and bottom thicknesses of 1.21 and 0.81 mm. The other settings already match a fresh 0.20 mm plate. [Replay with the CLI or MCP](validation/presets287/README.md).

Presets cover 18 core settings and three optional groups for general speeds, overhang speeds and acceleration. Customizing an outer wall, gap, support, interface or travel speed on the standard SuperTack process includes all five speeds in the saved preset. Review each separately. Changing overhang slowdown or one of its five targets saves that group independently. Lowering any [acceleration](#set-acceleration-limits) saves all nine limits. An older preset or one saved with a group at its defaults leaves that group alone. The printer, filament, plate, other speeds, cooling, adhesion, flow and wipe guards, object overrides and placement stay with the plate. Saving a preset leaves an unsaved project dirty. An applied preset is a snapshot. Moving or replacing the file cannot change an existing project.

#### Reuse acceleration limits

Open [Rail acceleration](examples/Rail-acceleration.esprocess) in **Presets** on the stock [rail](examples/bolt-rail.obj). Review the nine changes. Clear a checkbox to keep a current value. Choose **Apply preset** and slice. Compare the resulting **Peak M204** values in Preview. One Undo restores the previous process. Search for `accel` in the library to find presets that store acceleration.

```sh
dir=$(mktemp -d)
app=build/engineering-slicer
"$app" export examples/bolt-rail.obj --machine x1c --plate supertack \
  --orientation z --limit-flow true --limit-wipes true \
  --process-preset examples/Rail-acceleration.esprocess -o "$dir/rail.3mf"
"$app" check-project "$dir/rail.3mf" --plate supertack |
  jq '{exact, acceleration, acceleration_note}'
```

This acceleration example uses recipe version 9 inside the existing version 1 envelope. MCP takes the file contents as a JSON object in `process_preset`. An acceleration preset requires SuperTack. Omit all nine separate acceleration flags when supplying that group. Ordinary speed overrides remain independent unless the preset also supplies those.

Use **Presets** or **Others** to save up to four local presets for ordinary 0.4 mm X1C jobs. New presets save layer height, wall loops and order, infill density, pattern and direction, top and bottom layers and minimum thicknesses, support, placement and six numeric support settings. Applying an older slot leaves your current direction and wall order in place. Older presets keep saved values and default missing fields to unrestricted placement, zero interface layers and 0.20 mm interface spacing. Checked export at 0.16 and 0.24 mm requires a single spool of Generic PLA, SuperTack, Classic walls, a fixed grid with at least two complete layers and no experiments. [Studio comparisons](validation/height212/README.md) cover one rail. The window owns saving, replacing and deleting presets.

### Set minimum shell thickness

Under **Strength**, choose the number of top and bottom layers and optionally set **Top shell thickness** and **Bottom shell thickness** from 0 to 10 mm. Zero uses only the layer count. The slicer uses the larger of the requested count and the full layers needed to meet the minimum. At the bed it includes the actual first layer. A raised bottom uses regular layers. These are nominal depths. Short regions can become entirely solid.

On the standard single-spool X1C plate, try 1.21 mm above and 0.81 mm below. The 0.20 mm preset uses seven and five layers. The 0.16 mm preset uses eight above, five at the bed and six at raised bottoms. Use **Compare layer heights** to review each choice. See the [replay instructions](validation/everyday218/README.md#compare-shell-thickness).

### Choose a sparse infill pattern

Go to **Strength → Infill → Sparse infill pattern** and choose **Grid**, **Cubic**, **Zig-zag**, **Rectilinear**, **Gyroid**, **Aligned Rectilinear**, **Triangles** or **Tri-hexagon**. Search for a pattern name to jump to this control. Grid remains the default. Set the density and direction below Strength, slice, choose **Single** in Preview and step between two middle layers. On the [rail](examples/bolt-rail.obj) try layers 10 and 11 and look around the three openings. Compare the blue sparse paths at the same XY location on both layers.

**Aligned Rectilinear** keeps parallel lines at the selected angle across ordinary sparse layers. **Triangles** adds passes at +60° and +120°. All three passes meet at the same crossings. **Tri-hexagon** shifts the third pass half a pitch so only two lines cross at each node. Check for material buildup where lines cross. With a fixed density, the lines stay registered to the center of each part as its outline changes.

Try 25% infill at 0° on the rail. On layers 10 and 11 the aligned pattern has 32 sparse moves per layer, Triangles has 48 and Tri-hexagon has 46. The [archive check](validation/everyday218/README.md#compare-three-fixed-infill-patterns) measures every sparse move. Small pockets can differ from the target density. At 0% these patterns omit sparse paths. At 100% they use ordinary alternating rectilinear fill.

Gyroid follows a continuous surface through the part. Direction rotates the surface in the XY plane. Density sets a target averaged over a full repeat. A small pocket can contain more or less material. At 0% there are no sparse lines. At 100% Gyroid uses alternating straight lines. Check close curves at high density for overlap. Gyroid uses short straight segments by default.

For smaller files on the single-spool X1C with a 0.4 mm nozzle, select Gyroid and open **Quality → Precision**. Leave **Fit arcs** on and enable **Gyroid arcs**. The shared arc tolerance controls how far a fitted arc can deviate from the original segments. Uncertain runs keep their straight moves. In **Preview → Slicing Result**, choose **Show largest error** to inspect the layer and move with the largest deviation. Use **All** beside the move slider to see the rest of that layer. Changing the tolerance also affects wall fitting.

[Compare the two tolerances](validation/gyroid289/README.md). At 0.012 mm, G-code was 46% smaller for the rail and 57% smaller for Post. Printer execution and part quality remain untested.

[Reproduce the two-part evaluation](validation/gyroid288/README.md) or [use live control](LIVE.md#change-the-infill-pattern). The offline rail check still flags an isolated inner wall on layer 21. No strength or print qualification is implied.

### Adjust infill/wall overlap

In **Prepare → Process → Strength → Infill**, set **Infill/Wall overlap** between 0% and 50%. The default is 15%. A larger value extends fill toward the innermost wall. The percentage is relative to the average wall and solid fill pitch. Grid spacing, infill density and wall count have separate controls. **Changed** shows the prior value and lets you reset it.

Use a standard single-spool X1C 0.4 mm Generic PLA plate with Classic walls and SuperTack. The setting applies across the plate. Slice again and check an interior layer and the bottom surface. The final top has separate edge treatment. A larger overlap can put extra material at a boundary. Verify the result on a part before relying on its fit or strength.

On the [Post comparison](validation/everyday218/README.md#measure-infillwall-overlap), the layer 20 grid widens from 14.100 to 14.158 mm at 22.5%. Both outer walls span 15.580 mm in X. A saved nondefault value requires project version 12. Presets carrying overlap use recipe version 10 or later. A preset saved at stock overlap omits the option, as do older presets, so applying those leaves the current value alone.

### Change wall order and infill direction

In **Process → Global → Quality**, click **Order of walls** to switch between **Inner/Outer** and **Outer/Inner**. This controls which perimeter prints first. **Clockwise walls** changes the direction around a loop. A single perimeter has no second wall to reorder. An outer brim can require the outer wall first on layer 1.

In **Strength → Infill**, set **Infill direction** between −360° and 360°. The default is 45°. On a grid, 0° gives horizontal and vertical passes. Zig-zag rotates on alternate layers and cubic adds two more directions. The angle applies to sparse infill. Solid top and bottom surfaces have their own raster directions. Specialized routes that depend on diagonal grid crossings may change as well. At 0% density there are no sparse lines. Explicit experimental angle lists and load-based schedules take precedence.

Search for either setting or use **Changed** to reset them separately. Slice again, inspect an interior layer in **Single** and press **M** to compare the first few moves. See the [Post walkthrough](validation/everyday218/README.md#compare-wall-order-and-infill-direction). Recheck older projects using non-default directions before export. They can now use the fitted solid surface paths at those angles.

### Pick a path in Preview

Click a line on the active layer to inspect its move. The bottom slider stops there and the caption identifies the part, feature, command, length and endpoint. Press **←** or **→** to step. Click **All** to restore later moves before picking one of them. Drag to orbit, right-drag to pan and scroll to zoom. When lines overlap, use **Single**, zoom in or hide the other features.

Turn on **Seam** in **Slicing Result** and click a ring to select the extrusion that starts there. The arrows beneath **Seam** and **Shift ←** / **Shift →** walk the seam starts in print order. From **All**, step forward to the first or backward to the last. The search includes later moves beyond the slider, respects object and feature filters and stops at each end.

With **Travel** or **Retract** visible you can click traced X1C motion too. If commands share a position, use **E** for a specific event. The lower stack, estimated travel, first-layer coverage diagram and multicolor planning view have no selectable move numbers. See the [mixed plate exercise](validation/everyday218/README.md#pick-a-wall-and-step-through-seams).

### Step through the layer in G-code order

Slice a single-spool X1C plate with the local machine profiles available. In **Preview**, click **G-code** beside the bottom slider. This turns on Travel and Retract. Drag the thumb, scroll over it, use **−** and **+**, or press **←** and **→**. Click the count to enter a step number. The line below the slider shows the motion and commanded feed.

**Play a layer.** In G-code mode, choose **1**, **5** or **10 steps/s** just above the bottom slider. **Play** starts at the next visible motion. From **All**, it starts at the first. **Pause** or Escape holds the current step. Change speed during playback or choose **Restart** to play from the first visible motion. By default, the slider stops on the last visible command of the layer. Scrubbing, jumping, changing the layer or using another view control also pauses playback.

**Continue across layers.** Turn on **Across layers** beside the speed controls. When the next step belongs to a later layer, the vertical slider follows it. **Single** moves the lower handle too. Otherwise the lower handle stays where you put it. Playback skips layers with no visible motions and stops at the last visible command on the plate. **Restart** begins at the current layer. The arrows, wheel and direct step entry still work within one layer.

Try layer 100 of the [mixed plate](validation/everyday218/README.md#follow-the-nozzle-between-extrusions). Jump to step 16, set **1 step/s**, then choose **Play** and **Pause** to inspect the wipe at 17. The rate controls how many commands you review each second. A slow redraw can stretch the interval. It never skips a visible step to catch up. Use the feed caption for the commanded speed. Playback does not simulate firmware timing or send commands to the printer.

**Slicing Result** shows five nearby commands, or fewer on a short layer. The selected command is green. Click a row to move the slider and highlight that motion on the plate. The list keeps filtered steps in place and marks them **Hidden**. With **All** selected, the list starts at step 1. The listing keeps the emitted numbers and omits comments. When a line has no F word, look below the slider for the inherited feed in mm/min.

For example, step 17 of layer 100 on the mixed plate reads `G1 X176.99 Y102.538 E-.76`. The negative E retracts 0.76 mm of filament during the wipe. The active feed is 4,736 mm/min. In **Device → Preview paths**, use the command list in the left sidebar to check nearby steps directly from the saved file. Selecting a row there leaves the editable plate untouched.

Each step is one model motion on the current layer. The slider includes extrusions, wipes, retractions, lifts, travel and primes in file order. It skips setup, heating, comments and shutdown. The step number differs from a file line number. Filtering paths keeps the original step numbers. The arrows skip hidden steps, dragging snaps to the nearest visible step and entering a hidden number leaves the selection alone.

On the [400-layer mixed plate](validation/everyday218/README.md#follow-the-nozzle-between-extrusions), go to layer 100 and enter step 16 of 34. This is extrusion 8. Advance through a wipe at 17, the remaining retraction at 18, diagonal travel up to Z 20.4 mm at 19, a descent to Z 20 mm at 20 and a prime at 21. Extrusion resumes at 22. **All** shows the whole layer. Click **G-code** again to keep the current selection and return to separate extrusion and event controls.

### Inspect travel and retraction

Slice a single-spool X1C project with the local machine profiles available. In **Preview**, choose **Events** beside the bottom move slider. Drag the slider, use the wheel over it or press the left and right arrows. Press **E** to enter an event number. **M** still goes to an extrusion. **All** displays the complete layer. Changing layers leaves event selection. Event numbers follow the emitted program and keep their original positions when paths are hidden.

**Travel** shows blue XY moves and violet lifts, including helical rises and descents. **Retract** shows pink retractions, amber wipes and mint primes. Selecting an event enables both overlays and shows paths through that command. The right panel gives machine coordinates. The bottom line shows the G-code command, signed filament change when present and the active feed in mm/min. The overlay converts machine Y to plate Y by adding 2 mm. Unknown startup positions are left undrawn.

On the [mixed plate](validation/everyday218/README.md#follow-the-nozzle-between-extrusions), go to layer 100. Select event 9 to see the wipe after move 8. Advance to 10 for the remaining retraction, then 11 to see the diagonal travel with a simultaneous Z hop. The lead-in to a new layer can contain a wipe at the previous height. The event belongs to the new layer because the command follows its layer marker.

To inspect a saved Engineering Slicer X1C archive, run this from the source root.

```sh
build/engineering-slicer inspect plate.gcode.3mf --x1c-audit true --event-layer 100
```

Read `motion_events.events`. A page contains at most 128 commands. For another page, supply `--event-start` with the number in `motion_events.next`. Zero ends the list. The whole program counts in `x1c_audit.event_counts` cover model layers only. Startup, shutdown and feed-only commands are excluded. These are commanded movements. Actual machine motion is unmeasured. Previews without a matching trace retain estimated travel and retraction overlays.

### Inspect cooling and minimum layer time

On a single-spool X1C plate, open **Speed → Cooling**. **Minimum layer time** sets the slowdown target in seconds (0–600). Zero disables this slowdown. **Min print speed** sets the floor for the slowdown calculation (0.1–500 mm/s). A higher floor can keep a layer below the time target. Existing slower paths keep their lower speeds. The slicer adds no cooling pause. Search for “cooling” to find either setting. Changes invalidate the old slice, support Undo and persist in the editable 3MF. CLI options are `--cooling-seconds` and `--minimum-speed`.

After slicing, use **Preview → Slicing Result → Color scheme**.

* **Fan speed** and **Aux fan** show the commanded part and auxiliary fan levels during extrusion. The legend shows percent and the raw PWM value from 0 to 255. The layer buttons jump to the nearest different setting in that channel. Gray indicates a mixed or unknown command. These views require an X1C estimate and cannot measure fan RPM or airflow.
* **Slowdown** colors each extrusion by the percentage of planned speed lost to layer cooling. The cap appears in mm/s. Filter by object or feature, then choose **Largest drop** to select the first visible move with the largest reduction. The two speeds are planned rates before and after cooling. They exclude acceleration and later package adjustments.
* With timing available, compare the estimate for this layer with the target. **At speed floor** indicates that the cap has reached the configured minimum. When layers fall short, **Shortest** jumps to the shortest timed layer. Estimates and the count below target cover all parts even when the view is filtered.

On the [mixed plate](validation/everyday218/README.md#compare-cooling-on-the-post), try raising the speed floor to 37.5 mm/s. Slice and check again, inspect the shortfall and undo the edit. Both fan commands stay unchanged. Actual print quality and cooling need hardware tests.

### Why a move slowed down

In **Preview → Slicing Result**, choose **Speed**, **G-code speed**, **Flow** or **Slowdown**. Click a printed path or select **Low** or **Peak** in the G-code speeds table. The speed breakdown follows the selected extrusion as you move the bottom slider. All speeds in the breakdown are in mm/s.

Read from the requested speed down through any limits that reduced it. A wide bead can reach the volumetric limit before the wall reaches its target. The slicer can then slow down for an overhang, smooth the transition to a neighboring wall, or give the layer more time to cool. A fixed-speed path skips the cooling adjustment. The last line shows the G-code command when the single-spool X1C trace is available. A final flow correction acts on the rounded printer move. Small differences can also come from the plan using whole mm/min and the command using decimal feed values.

Choose **Show** followed by a setting name to jump to the related Process field. The selection and checked output stay intact until you edit the process. On [SpeedRamp.obj](examples/SpeedRamp.obj) with Z up and Full overhang set to 9 mm/s, **Overhang wall → Low** takes you to layer 52, move 13. **Show Full overhang** opens that setting. **Peak** on the same row locates a bridge-speed span. Blended grades and ramps link to the general overhang controls.

Hidden moves, travel events and two-slot Preview have no extrusion breakdown. Without a command trace the card shows the plan only. These speeds do not predict how fast the nozzle actually moves.

### Read the Preview colors

In **Preview → Slicing Result → Color scheme**, choose **Width**, **Height**, **Layer time** or **Object** alongside Line Type, Speed, Flow and Filament. The upper slider chooses the measured layer. In an angled view, lower layers show a sample of earlier paths for context. Use **Single** to remove that context.

* **G-code speed** shows the feed commanded by the X1C program in mm/s. Click a printed path to compare its command with the planned speed after cooling. **Speed** still shows the plan. The two values may differ when packaging adjusts motion.
* **Acceleration** shows the active M204 value in mm/s². Switch **Travel** on next to either legend to include positioning moves and lifts. The scale covers the entire plate, so it stays comparable across layers. Including travel can raise the maximum. Retracts, primes and wipes keep their event colors.
* **Print peak** selects the first fastest or highest-acceleration extrusion on the current layer that passes your filters. It checks the entire layer even if the move slider stops earlier. The feature rows below the legend navigate the whole plate. These views require a single-spool X1C motion trace. Gray means the value is unavailable. Actual speed and acceleration at the nozzle can differ from the commands.
* **Width** uses planned extrusion widths in mm, including the wider first layer. Its colors use the same scale across the plate. The range beside **Narrowest** and **Widest** covers the entire selected layer after object and feature filtering. Each button jumps to the first matching move in the original order, even if the move slider currently stops earlier.
* **Height** shows the thickness of each layer in mm. The slider shows cumulative Z. For example, layer 2 on the 0.16 mm preset is 0.16 mm thick at Z 0.36 mm after the 0.20 mm first layer.
* **Layer time** requires an X1C estimate. The bars follow print order from left to right. Each shows the longest layer in its group. Click a bar to inspect that layer or **Longest** for the slowest layer on the plate. Bar height is proportional to time above a small minimum. Colors use a square-root scale to separate short layers. Times include the entire layer even when paths are hidden. **Outside layers** accounts for machine commands before the first layer and after the last. The times come from the motion estimator.
* **Object** gives each instance a swatch. Click a row, then **Only part** to isolate it. **Show all** restores every path group. Numbers match the object list, including gaps for excluded rows.

[Reproduce the three-object comparison](validation/everyday218/README.md#compare-preview-colors-and-layer-times) with a rail, post and coupon.

The time and mass at the top of Slicing Result cover the whole plate even when some paths are hidden.

Use **[** and **]** to move the lower handle one layer. Scroll over the lower handle to move it or over the rest of the track to change the upper layer. Moving the lower handle retains the selected extrusion. Changing the upper layer clears it. The handles stop at each other and can be pulled apart again.

Choose **Only part** and **Solo** to isolate a feature, then **Show all** to restore the paths. **Single** shows only the selected layer. **Start here** sets the bottom of the visible stack. **Stack** restores the full range. Use ↑ and ↓ for layers, Shift with ↑ or ↓ to find the next visible feature, and ← and → for individual moves. Filters affect the drawing. The exported program always includes the full plate.

**Raw G-code compatibility warning.** Bambu Studio 02.08.02.61 on macOS quit unexpectedly while opening a verified Engineering Slicer .gcode copy. Use Engineering Slicer Preview for visual inspection. Keep raw copies for offline text comparison. Do not print them.

In Preview, choose **Review & Compare → Compare G-code** to compare a raw program or a sliced 3MF byte for byte. The window stays available for zoom and layer changes. **Cancel comparison** stops the job and keeps your previous report. A mismatch can take you to the first differing extrusion. The project check still determines export eligibility.

After a successful project check, open **Review & Compare → Compare wall contact** and choose G-code or a sliced 3MF of the same part in the same pose. Choose **Inspect** beside the span change to zoom to the wall endpoint. Purple marks the reference file and gold marks the preview. Both layer numbers appear because Studio can add support-only layers. If the G-code and wall reports refer to different programs, Slicing Result flags the difference and the old overlay switches off. You can show it again with **Overlay file walls**. [Try a small island on a shoulder](validation/island215/README.md).

### Choose a reference plate

Choose **Compare G-code** or **Compare wall contact** and open a sliced 3MF with several programs. Select the source number in **Choose reference plate** above the bed. A file with plates 2 and 5 offers 2 and 5, even when the current workspace has only one plate. The same picker appears for a lone program numbered other than 1.

The app reads a snapshot of the file. To use a newer version, cancel the picker and reopen it. The previous result stays visible until a new comparison succeeds. Use the source number beside each result to see which plate was compared. A matching program covers only that selection. **Verify saved archive** still checks the saved export separately.

Supported references have up to 12 numbered programs in `Metadata/plate_N.gcode` with positive IDs up to 9999. A selected program requires its matching `.md5` sidecar. Other plates can have different checksums, settings and poses. [CLI and MCP selection](LIVE.md#choose-a-reference-plate).

**Peak speed** and **Peak flow** mark the first matching maximum among visible object deposits on this layer. The legend shows planned rates after cooling. Acceleration, package adjustments and actual machine motion can differ.

## Estimate time and PLA by object

In **Preview → Slicing Result**, click **Time & PLA** or the line showing time and grams. Select a row to see its model and adhesion amounts. Objects keep their numbers from Prepare, including gaps for excluded objects. Support includes interface material. Skirts and brims count as adhesion. Each row includes its own motion and travel during the labeled object interval. **Shared** includes machine work, layer transitions outside those intervals, waits and measured calibration extrusion. Add it once to the object rows. The feature list below is another breakdown of the same estimate.

**PLA price / kg** is optional. Enter a price in your own currency to see the plate and selected part costs. The plate includes shared material. The part cost excludes the shared amount. Clear the field to hide costs. The price lasts for this window and does not change a preset, the project or the G-code.

```sh
build/engineering-slicer estimate examples/bolt-rail.obj --add examples/coupon.stl \
  --orientation z --plate supertack --limit-flow true --limit-wipes true --price-per-kg 27.50
```

Read `stats.usage` and `stats.material_cost`. Price is illustrative. The estimate uses positive deposited filament in the machine program, a 1.75 mm diameter and 1.24 g/cm³. It excludes standalone primes, unmeasured purge, power and labor. A support or adhesion amount is already in its object's total. These are predictions. Printing a single part separately changes the travel and shared costs. A time estimate on a held plate does not authorize export.

Use `check-project` for the replay result, `check-workspace` for each plate or `inspect --x1c-audit true` for a sliced file. Look for `usage.available` under the project, plate or `x1c_audit`. A sliced file lists only printed objects. Match `label_id` to the editable project when excluded rows have left gaps. The breakdown requires labeled single-spool X1C motions. [Repeat the mixed-plate check](validation/everyday218/README.md).

## Use an agent

For a visible decision before a group of edits, request a [named proposal](LIVE.md#review-a-group-of-edits). In the light native window, compare Current and Proposed at the same zoom, review estimated print time, PLA and warnings, and enter an optional PLA price per kg to see the cost. Choose **Revise steps** to change a value, skip an optional step or add a global setting. **Update preview** checks the entire group against the unchanged plate. Choose **Apply group** or **Dismiss** when ready. **Undo group** restores the previous plate in one step. Direct atomic editing is also available. Ordinary batches still keep earlier successful edits if a later one fails.

### Stop or retry proposal analysis

In **Review AI proposal**, look under **Proposed** on the right for the current stage, elapsed time and attempt number. The **Toolpaths** and **Path contact** percentages each track their own stage. Review includes a second slice of the reopened project, so toolpath progress can appear twice.

- **Stop analysis** keeps the proposed layout and any unfinished step edits. You can still compare views, revise the steps or dismiss the proposal.
- **Retry analysis** runs the last preview again after a stop or failure. Choose **Update preview** instead to use changes you made in the editor.
- **Pause** dismisses the proposal and suspends AI access. It also stops pending AI jobs from changing your plate, even if you resume immediately. Manually started jobs keep running. **Dismiss** leaves access enabled.

Only **Apply group** changes the plate. Applying without a finished analysis is allowed. Slice and check the new plate before export. A completed proposal review may include print holds.

```sh
build/engineering-slicer live status
build/engineering-slicer live inspect
build/engineering-slicer live find object-process
```

Live protocol 2 requires the current window’s `target` and `revision` for every change. A restarted window or reopened project has a new target. Upgrade the live client and app together. Connect a stdio client to `build/engineering-slicer live-mcp` for the current window. **Pause** stops live control. For an independent headless session use `build/engineering-slicer mcp --root "$PWD/examples"`. Read [live control and MCP](LIVE.md) before editing a document. Only give file access to trusted clients. A client may send tool results to its own model provider.

## Evidence and limitations

* [Everyday acceptance checks](validation/everyday218/README.md) exercise two named copies, a split rail, a held wedge, a mixed plate, a curved sensor housing and a supported ledge using public fixtures. [Live identity](LIVE.md#bind-a-command-to-the-intended-plate) covers restart and reopen behavior.
* [Two identical rails with different settings](validation/process207/README.md) illustrates shared document edits, undo, estimated material and program replay.
* [Fixed placement and Bambu Studio](validation/plate206/README.md) reports independent comparisons. Both slicers can flag or produce geometry that deserves further inspection. This project has no general byte-parity claim.
* [Blood evaluation](BLOOD.md) describes testing and timings. [Algorithm references](UPSTREAM.md) trace the Studio source used in the work.
* Multi-material and engineering experiments are incomplete. Keep them separate from the ordinary single-spool workflow.

See [Contributing](CONTRIBUTING.md). Released under the [GNU AGPL version 3 only](LICENSE). See [notices and attribution](NOTICE.md).

### Set and inspect speeds

Open **Prepare → Process → Speed** on an ordinary X1C 0.4 mm SuperTack PLA plate. First layer speed stays independent. Enter any of the following settings in mm/s.

| Field | Range | Where it applies |
|---|---|---|
| Outer wall | 5–200 | Ordinary outer walls above the bed. Overhangs have separate speed rules. |
| Gap infill | 0–250 | Perimeter gaps. Zero disables these paths. Remaining top surface gaps use the flow limit at zero. |
| Support | 5–150 or 0 | Base support after layer one. Zero follows sparse infill speed. Enable supports in Support. |
| Support interface | 5–150 or 0 | Top and bottom interfaces after layer one. Zero follows the support target. Enable at least one interface layer. |
| Overhang 10%, 25%, 50%, 75% | 5–300 or 0 | Targets for partially supported walls. Zero uses the corresponding wall speed. |
| Full overhang | 5–300 or 0 | Fully unsupported wall segments. Zero uses Bridge. |
| Travel | 10–500, whole numbers | Model transfers and lifts. A slower surface link keeps its feed. Wipes, retractions and machine scripts have separate rates. |

Slice the plate and select **Preview → Slicing Result → Color scheme → Speed**. The color scale shows planned rates for the visible layer. **G-code speeds** compares targets with the lowest and highest commanded feeds for the complete plate. Under **First layer**, walls, support, gap fill, skirt and brim use the first-layer speed setting. Fill has its own target. **Layer 2 and above** separates the support base from interface lines, and overhangs from ordinary walls. **Varies** means there is no single target for that row. Travel includes XY transfers from layer one. The rows require an X1C estimate.

Select **Low** or **Peak** to switch to the first layer and move at that rate. The [skirted rail](validation/everyday218/README.md#compare-first-layer-speeds) uses 29.125 mm/s for the skirt, brim and walls and 55.25 mm/s for fill. Travel selects a motion event. Use **All** to restore the full layer. A commanded feed is a requested rate. Short moves and acceleration can prevent the printer from reaching it. Check minimum layer time when comparing estimates.

#### Set acceleration limits

On a standard single-spool X1C 0.4 mm PLA SuperTack plate, open **Prepare → Process → Speed → Acceleration** below Travel speed. Enter a whole number in mm/s². Slice, then choose **Preview → Slicing Result → Speed** and read **Peak M204**. Each row shows the highest acceleration command in effect for those moves. The printer may reach a lower acceleration. Time and material are estimates.

| Setting | CLI and live key | Default and maximum in mm/s² |
|---|---|---:|
| Normal printing | `normal-acceleration` | 10000 |
| Travel | `travel-acceleration` | 10000 |
| Initial layer travel | `first-travel-acceleration` | 6000 |
| Initial layer | `first-acceleration` | 500 |
| Outer wall | `outer-acceleration` | 5000 |
| Inner wall | `inner-acceleration` | 10000 |
| Top surface | `top-acceleration` | 2000 |
| Sparse infill | `sparse-acceleration` | 10000 |
| Internal solid infill | `solid-acceleration` | 10000 |

**Find the move.** Choose a number in **Peak M204** to jump to the first matching move. The layer and move sliders follow the selection. Travel selects the positioning event. **Selected move** shows the acceleration in effect as you step through the trace.

**Stock behavior.** With **Enforce at defaults** off and all nine values at their defaults, the slicer keeps its original command sequence. A move can inherit a higher acceleration. For example, the narrow tip on the [wedge](examples/tapered-tip.obj) can inherit 10,000 mm/s² for an outer wall. The check lists each category above its default in **Slicing Result**. Choose **Show** on **Outer wall accel.** to see move 1 on layer 40 colored by the commanded acceleration. **Speed · Enforce at defaults** reveals the switch without changing the plate. Enable it and slice again to compare with the 5,000 mm/s² peak. The warning alone leaves export eligibility unchanged. This applies all nine ceilings without changing the numbers. Lowering any one number also activates the limits, even with the switch off. To return to stock, turn the switch off and restore all nine defaults.

[Case 93](validation/everyday218/default_limits.blood) uses the wedge with thin tips enabled. The first deposit on layer 40 reaches a commanded 10,000 mm/s² in stock motion. With enforcement on, the outer-wall peak is 5,000 mm/s². Both programs have 4,119 deposits. Use `--enforce-acceleration true` on the CLI or `"enforce_acceleration": true` in MCP. The switch belongs to the plate. Saving or applying a process preset transfers only the numeric acceleration settings.

The minimum is 1. Initial layer governs all first-layer deposition. After layer 1, Normal printing limits all deposition including supports and bridges. Outer wall also covers overhang walls and thin tips. The lower of the normal, feature and existing modal limits wins. Travel includes model hops, lifts and dry links, with a separate limit on layer 1. Short moves keep any lower limit. Wipes, purge, scan and machine scripts are outside these controls.

Try the [rail](examples/bolt-rail.obj) in a fresh directory from the source root.

```sh
dir=$(mktemp -d)
app=build/engineering-slicer
"$app" export examples/bolt-rail.obj --machine x1c --orientation z \
  --plate supertack --limit-flow true --limit-wipes true \
  --normal-acceleration 3000 --travel-acceleration 3200 \
  --first-travel-acceleration 1800 --first-acceleration 300 \
  --outer-acceleration 1200 --inner-acceleration 2400 \
  --top-acceleration 800 --sparse-acceleration 2200 \
  --solid-acceleration 1600 -o "$dir/rail.3mf"
"$app" check-project "$dir/rail.3mf" --plate supertack |
  jq '{exact, acceleration, seconds:.usage.total.seconds}'
```

[Case 91](validation/everyday218/acceleration.blood) checks the CLI and MCP project bytes, checked packaging and archive readback. Use numeric underscore keys in MCP. The [live editor](LIVE.md#acceleration-limits) uses hyphens. Customized acceleration numbers require editable project format 10. Turning on the switch requires format 11. [Save these limits in a preset](#reuse-acceleration-limits) or edit them on the plate. Keep them separate from raw motion-only `slice`, two-filament previews and Studio comparisons. With all defaults and the switch off the existing emission path stays active.

#### Adjust overhang speeds

Choose **Speed → Overhang speed** or search for **overhang speed**. The percentages describe the fraction of the extrusion width that extends past the previous layer. For example, set **Overhang 50%** to 18 mm/s for a wall with half its width unsupported. The planner interpolates between adjacent targets through 75%. A fully unsupported wall can use **Full overhang**. Spans classified as bridges keep the **Bridge** target. Wall, flow and cooling limits can lower commanded speeds. **Slow down for overhangs** lets you switch off the graded targets without losing your numbers.

To see the difference, open [SpeedRamp.obj](examples/SpeedRamp.obj) with Z up and load [Ramp overhangs](examples/Ramp-overhangs.esprocess) under **Presets**. Apply the five changes, slice and choose **Speed** in Preview. Under **Overhang wall**, **Low** selects 9 mm/s on layer 52 and **Peak** selects 50 mm/s two moves later. The isolated wall warning between them still needs review. [Reproduce the archive check](validation/everyday218/README.md#check-overhang-speeds-on-five-slopes).

Try [the ledge and rib workflow](validation/everyday218/README.md#inspect-commanded-speeds) or [the portable preset](examples/Ledge-speeds.esprocess). It enables supports and two top interface layers. Review all proposed changes and check the plate again after applying it. The sample has support and isolated wall warnings. It is an offline exercise.
