# Everyday UI acceptance

**A person who already slices projects in Bambu Studio should be able to prepare and review a normal plate here without learning a new layout.** This is part of Gate 1 and the Blood evaluation. Familiarity is a product requirement even if a workflow already works through commands.

Use the Mac version of Bambu Studio as the primary reference. Check shared conventions against OrcaSlicer and PrusaSlicer. Where they differ, favor the Bambu workflow for the X1 Carbon. Match the location, meaning and behavior of controls. Use our own Blood controls, artwork and visual style. Default to light mode. After the ordinary workflow is complete and the user is comfortable, compare proposed improvements against the same tasks before moving controls. Leave printer communication and unsupported features out. Keep experiments opt-in, AI activity visible, and pause, undo and confirmation available.

## Build 311 coverage

The table describes the native desktop for the first X1C workflow. **Working** means the named action is implemented for that scope. **Partial** means a common part of the task is still missing. **Missing** means there is no everyday desktop flow for it yet. Printer and material coverage is deliberately narrow. A passing offline test never qualifies hardware.

| Look here | Working | Partial | Missing from everyday use |
|---|---|---|---|
| Feature guide (⌘F) | Find settings and tools by location or availability. Search “support” to compare enabled settings, limited painting and missing tree supports. | The guide describes common desktop tasks and available process fields | Full Studio inventory and profile translation |
| Device | Current plate, Slice, Check, Export, embedded thumbnail, read-only inspection of a saved file, program comparison and whole-file verification of a local copy | Offline only. [Manual handoff routes](README.md#get-a-sliced-file-for-the-x1c) need device evidence | Printer status, network transfer, direct print, AMS sync and calibration |
| Prepare and file controls | [New and empty bed](README.md#start-with-an-empty-plate), background Open, [Recent and Paste from Finder](README.md#open-recent-files-and-paste-from-finder), Add and Replace, Cancel import, Save As, overwrite, dirty close prompt, undo, redo and local recovery | Studio project, whole plate or item, one material per plate, bounded recovery history | Finder double-click, drag and drop, empty tabs in saved workspaces |
| Open → Studio project | Source units, transforms, skipped setting counts, paint and volume diagnostics, Open all plates, Arrange all and per-plate reports | Starts with PLA 1 and fresh settings. Review up to 23 global settings and apply selected changes | Object overrides, full profiles, painted regions and modifiers |
| [Local recovery](README.md#review-a-recovery-copy) | Previous and Next above the preview, Inspect history, plate names and Show changes. Restore copy (⌘R), Keep for later, Review recovery in the footer and Discard… | Whole workspace, one active tab, unsaved edits with retained history. Recheck before export. | Selective recovery of individual plates |
| Plates in the top bar | Switch tabs, add, duplicate, rename, reorder, [delete and restore](README.md#delete-or-restore-a-plate), undo list changes, save a workspace or one plate, restore history, transfer selected parts, Undo both | Single-spool X1C, up to 12 nonempty Studio plates, move leaves one or more parts behind | Drag objects between plates, restore a deleted tab after saving |
| Slice all next to Slice plate, [Slice selected](README.md#slice-and-review-a-workspace) under Plates → Results | Mark plates with +, page through results, see time and PLA totals for the selection, check warnings and export holds. Clear restores all totals. | Reuse verified previews within the same session. One job at a time. | Job scheduling |
| Printer | X1C 0.4 mm Standard, independent plate choice, bed temperatures, early setup notes and Check local setup with per-template results | Single-spool presets and a separate AMS change fingerprint | Per-setting provenance and preset management |
| Project Filaments | Slot and material display, temperature and flow details, single-spool color in Prepare and Preview | Generic PLA only | Material profile editing and checked AMS output |
| Toolbar above bed | Copy, Arrange with fixed-angle nesting, XY move handles, uniform and independent scale grips (S), rotation rings (R), lay on face (F), Mirror preview (X, Y, Z), cut and temporary multi-selection | Group translation, [uniform scaling](README.md#scale-several-objects-together) and free Z turns around selection, anchor or plate center | Group tilts, independent group dimensions and custom mirror planes |
| Measure above bed (U) | Distance, axis offsets, three-point angle, face angle, parallel plane spacing, circular rim diameter, centers and parallel rim gap | Full planar rims only, visible triangle selection for edges | Persistent dimensions, partial arcs and elliptical openings |
| [Selecting on the bed](README.md#navigate-the-bed) | ⌘-drag selects a box. ⇧⌘-drag extends it. ⌘-click toggles one part. Escape cancels. | Idle Prepare. Includes overlapping projections and skips hidden parts. | Check modifier comfort with a mouse and trackpad |
| [Bed navigation](README.md#navigate-the-bed) | Fit selection with ⇧Z, right or middle drag to pan, pointer zoom, ⇧V to reverse zoom on this Mac | Fit selection centers a fixed box. Repeat after editing the selection. | Compare hardware gestures with Studio |
| Bottom left of bed | Clickable view cube, adjacent faces, reset and orientation axes in Prepare and Preview | Cube yields space to nearby Move handles | User confirmation of camera gestures and shortcuts |
| Process → Global | Five categories, local presets, search and individual resets for 35 numbers and eleven choices | Changed compares with the opened plate or last applied settings | Region overrides and full process profiles |
| Process → Global → Presets | Save a named file, search the [preset library](README.md#compare-and-share-process-presets), import or export presets, compare, apply selected changes and undo | [18 standard settings](validation/presets287/README.md) plus five optional speeds. Find saved files in the Mac chooser. | Profile inheritance and material presets |
| Process → Quality and Strength | Order of walls beside Clockwise walls, Infill direction below Sparse infill pattern. Both appear in Changed and new presets. | Plate-wide settings. Use the first two wall starts and a middle layer to verify their effect. | Per-region angles and further wall sequences |
| Process → Objects | Hide or Show in each row, Isolate, Show all and Copy to new plate for a selection. The same actions are in the right-click menus. | Hide leaves print status alone. A new plate can contain only the selected objects. | Drag selection to another plate |
| Print status in Objects | Exclude and Include by row, selection or right-click. Stripes on the bed and an included count under the bed and in Slicing Result. | Single-spool X1C. Excluded parts still occupy space. | Multicolor exclusion and a separate parking area |
| [Clone and delete selection](README.md#clone-or-delete-a-selection) | ⌘D, multi-selection actions in Objects, Clone on the wide toolbar and right-click actions. Copies keep their relative positions and stay selected. | Standard single-spool X1C. Interlocking shapes can fit with supports and skirts off and Auto or no brim. | Automatic overflow to another plate |
| Named groups in Objects | Name group… (⌘G), Select group, Rename group… and Ungroup. Membership labels in Prepare and Preview. | Recall from any member. Regroup to change members. | Nested groups and group spacing constraints during Arrange |
| Align above the bed | Choose two or more parts, then Align or right-click → Align and distribute. The sidebar shows the reference, axes, proposed centers and gaps. | Standard single-spool X1C. A selected lock or pin takes precedence. Return applies and Escape cancels. | Arbitrary reference planes and persistent constraints |
| Lock in Objects | Lock object, Unlock object and selection variants in the sidebar and right-click menu. Locked parts can serve as alignment references. | Standard single-spool X1C. Global process changes still apply. | Independent protection for individual properties |
| Pin for Arrange | Right-click one object or a selection on the bed or in Objects. Look for Pinned in the row and use Arrange above the bed. | Single-spool X1C. Manual movement remains available. New copies start free. | Pin by axis |
| Right-click in Prepare | Object, group and plate menus on the canvas, object menu on a name, Control-click, arrow keys, Escape, drag to pan | Idle Prepare only | Compare the remaining actions and ordering with Studio |
| Split and Merge | Prepare → Process → Objects shows Split to objects for a single selection and Merge objects for a group | Bed-level solids and matching overrides on standard single-spool X1C plates | Split to parts, floating parts, per-volume settings and toolbar shortcuts |
| Process → Objects | Nest with a minimum gap and optional rotation, name a copy, restore its source label, relink a file, reload from disk, make a linked copy independent, review or replace one or linked meshes, flip one or linked copies, inspect effective wall loops and infill, inherited or explicit values, independent Use Global controls | Two per-object settings | Full object, part and modifier tree |
| Quality | Standard layer heights, seam settings and arc controls | Explanations for output limits | Painted seam control |
| Strength → Infill | Choose Grid, Cubic, Zig-zag, Rectilinear or Gyroid by name. Search, compare, reset and save the pattern. | [Gyroid](validation/gyroid288/README.md) defaults to straight chords. Density may vary across small regions. | Explicit overlap and additional fill families |
| Quality → Advanced | [Detect thin tips](README.md#check-a-missing-tip-without-rotating-the-part) below wall order. Search, Changed, Reset and Undo. | One final cut with supported convex strips. Show selects the first stroke and the layer below. | General variable width walls and physical tip evidence |
| Quality → Precision | Fit arcs, Gyroid arcs and arc tolerance. Search for Gyroid arcs or choose Gyroid to reveal it. | [Preview](validation/gyroid289/README.md) shows the move savings and jumps to the largest fit error. | Confirm the interaction with a mouse on the Mac and inspect printed infill. |
| Strength | Wall loops, top and bottom counts and minimum thicknesses, sparse infill density and pattern | Independent object overrides | Local modifier volumes |
| Speed | First layer, outer and inner walls, sparse and solid infill, top, bridge, gap, support, interface and travel. Cooling and motion limits below. | Standard X1C SuperTack. Support fields explain Auto and when a target is inactive. | Acceleration and overhang speed editing |
| Preview → Speed | [G-code speeds](validation/everyday218/README.md#inspect-commanded-speeds) groups first-layer and later feeds separately. Select Low or Peak to move both sliders. | Measured from the model commands. Travel selects an event. | Hardware timing and acceleration comparison |
| Support | Enable support, threshold angle, On build plate only, top Z distance with rounded layer count, support/object XY distance, base pattern spacing, top interface layers and spacing, Support painting with Block, Enforce, Erase and Enforcers only | Connected flat patches on standard single-spool SuperTack PLA | Freehand brushes, bottom interface and pattern controls |
| Others | Brim, skirt and adhesion tools | Adhesion depends on the plate | Speed and adhesion presets |
| Preview | Two right-edge layer handles, horizontal move slider, single-layer mode, direct entry for layer, range, height and move, filters, color modes and whole-plate time by type | Time breakdown needs an X1C estimate | Physical trackpad comparison and saved review history |
| Slicing Result → Time & PLA | [Select an object](README.md#estimate-time-and-pla-by-object), inspect model, support, adhesion and shared material, enter a price per kg, and compare time and grams by feature. | Labeled single-spool X1C estimates. The price is local to the window. | Physical calibration, energy and AMS purge costs |
| Slicing Result → Color scheme | Object swatches and selection, Width with narrowest and widest moves, Height and Layer time with clickable grouped peaks | Layer times require an X1C estimate. Previous layers in angled views are sampled. | Physical comparison of gestures |
| Preview → Plate and Seam | Click a path or ring on the current layer. Use Shift ← or Shift → to move between seam starts. The bottom slider and caption follow the selection. | Picking covers visible single-spool extrusions and traced events. Use All to restore clipped paths. | Verify dense overlapping paths by hand with both a mouse and a trackpad. |
| Preview → Events | Switch the bottom slider to emitted motion commands. Use E for direct entry and the arrow keys to step through travel, lift, wipe, retract and prime. | Single-spool X1C with a matching trace. Other previews label estimated overlays. | Multi-spool command inspection |
| Slicing Result → Fan speed, Aux fan and Slowdown | Inspect commanded fan levels, jump to changes, inspect the largest visible speed reduction and jump to the shortest layer below target | X1C single-spool Preview. Mixed or missing commands use gray. | Physical cooling and fan RPM remain unmeasured |
| Slicing Result | Review holds, unknowns and warnings including support starts, recovered sections, rebuilt skin, bridge splits, recovered outer and inner walls and skipped inner or outer loops below the estimate. Select Show to locate a finding. Follow a Process link, flip a flagged part, try wider angles for a missing tip or compare findings, time and PLA against the previous checked step. | One representative location per group and seven finding IDs with Process links | Per-span navigation, comparisons across sessions and all experimental screens |
| Slicing Result → Review & Compare | Background G-code and wall comparison, cancel, jump to a difference, purple file wall overlay, visible warning for different reference programs | One wall report and one G-code comparison at a time | Select a plate from a multi-plate reference archive |
| Slicing Result → Coverage | Compare source and planned beads by part, show gaps and excess, fit the smallest patch, compare checked plate totals | 0.04 mm horizontal samples, finite difference overlay | Per-patch navigation, adhesion testing and exclusion-zone measurements |
| Slicing Result → First layer | Fit all objects, locate missing model contact, step through islands and compare layers one and two in the same frame | Up to 64 reported locations. Bounds only for loops over 512 vertices | Adhesion prediction and physical tests |
| Slicing Result → Openings | Browse by part, inspect the smallest diameter and its layer, compare model-only clearance, fit the plate again | Vertical round regions with wall evidence | Actual fit, support removal and arbitrary hole axes |
| History and AI review | Step list with actor, before and after values and retained mesh counts, Current and Proposed views, Top and Isometric, estimates, PLA cost, findings, [Revise steps](LIVE.md#review-a-group-of-edits), Apply group, Dismiss, Undo group and Pause | **Show changes** compares a retained step with its predecessor, five fields per page. Undo and redo steps can be inspected. Groups cover single-spool plate edits | Compare multiple proposals side by side or reorder structural steps |
| Upper right | Slice, check, cancel a slice, comparison or check, export a verified offline archive | Review holds require inspecting the result | Printer connection and job monitoring remain outside this offline milestone |

## Compare by task

Run the same tasks in both applications with a mouse, then with a trackpad. Use a two-part plate, a single tall part and a complex mechanical assembly. Start with the same nozzle, bed and filament. Try a compact Mac window and a large display. Record the first place someone looks, actions taken, errors, unexpected camera changes and whether they needed guidance. Verify the resulting settings and paths as well as control placement.

| Task | First place to look in Engineering Slicer | What still needs proof or work |
|---|---|---|
| Return to a kept copy | Choose Keep for later. Edit the open plate and click Review recovery. Return to current work and save. | Inspect is available with unsaved edits. Restore becomes available after saving. Discard requires a second decision. |
| Inspect a recovery copy | Preview the other plate and compare its latest change. Restore the workspace. | Preview leaves the originally active tab and histories intact. Check the restored plates before export. |
| Nest a copy | Open the [large elbow](examples/NestingElbow.obj) with Z up. Press ⌘D and choose Top. | Original centered, second center at (162, 162) mm, 2 mm between arms. Check the nested-parts note and undo once. |
| Review an AI group | Open History and choose Show changes. Read both rails' centers and the second rail's overrides. Undo once and inspect the redo step. | Same values in both directions. Next and Back leave the document untouched. |
| Duplicate an assembly | Select a pair, name it with ⌘G and press ⌘D. Inspect the new group in Objects. Delete the selection and undo once. | Check original positions, new membership, per-object settings and active selection. |
| Frame and inspect a selection | ⌘-click two parts and choose Fit selection or ⇧Z. Orbit, zoom over a corner, pan, then choose Plate. | Try the same wheel and trackpad in Preview. Toggle ⇧V and check both directions. Verify the layer and selected move stay in place. |
| Open and inspect a plate | New, Open or Recent above Prepare. Paste a Finder selection with ⇧⌘V. | Finder double-click and drop, camera shortcut comparison and dragging parts between plates |
| Confirm the machine | Printer, plate and nozzle at upper left, then Project Filaments | Change only the plate, then apply the complete preset. Verify scope, temperature, conflicts and Undo. Run Check local setup and locate the four required rows and the optional AMS row. Pick a filament color and inspect it in Preview. |
| Change layer height or seam | Process → Global → Quality | Search for a seam setting, edit a number, inspect Changed, then reset. Check preset picking, help and object scope. |
| Add walls and change infill | Strength → Wall loops and Sparse infill density | Verify scope and units after a preset change and reopen |
| Change speeds, supports and adhesion | Speed, Support and Others | Verify first-layer and other speeds against the preview. Repeat the [supported ledge](validation/everyday218/README.md#adjust-support-under-the-ledge) with one and two layers of top clearance. Check that a rejected brim width preserves object placement. |
| Keep a pair aligned | ⌘-click the two posts → Objects → Merge objects → Split to objects | Check the [three centers](validation/everyday218/README.md#merge-and-split-disconnected-objects) after reopening, then undo both edits in the original session. |
| Separate a linked copy | Right-click a part → Make independent | Check each source count, settings, names and center. Undo and redo. Reopen and replace only the other linked copies. |
| Reconnect a moved file | Prepare → Process → Objects → Relink source… or the object’s right-click menu | Reopen a project, select the original file under a new name and press ⌘R. Check for “Source unchanged”. Try a revised mesh and confirm that the link stays unchanged. |
| Reload a CAD export | Prepare → Process → Objects → Reload from disk (⌘R) or Reload all | Save to the same file in CAD, check the revised diameter and inspect both sides. Cancel and retry. Apply once, then undo. |
| Check a CAD revision | Prepare → Process → Objects → select one → Review mesh or Review all | Compare Before and After on a revised bore. Cancel, repeat and apply. Confirm both placements, check the slice and undo once. |
| Name a copy | Prepare → Process → Objects → select one → Rename | Confirm the other name survives. Reopen, check names and try Undo before a mesh replacement. |
| Give one copy different walls | Objects → select a part → Edit part | Verify hierarchy, selection sync, context menus and override indicators with an assembly |
| Arrange and resize | Toolbar over the bed, then object settings | Command-click two parts, use Move handles and keyboard nudges, try a collision and undo. Pin a part and arrange the rest. Select it with two others and preview a shared front edge. Confirm that Undo restores both neighbors and leaves the pin. Check the original angle and XY after reopening. Verify keyboard behavior and toolbar icons against Studio. Try grabbing a ring edge-on and scaling a small part. Check Shift snapping and Escape. |
| Inspect a slice | Slice plate at upper right, Preview tab, Slicing Result and line-type colors on the right | Verify camera gestures, color and time breakdowns, layer-range handles, travel and seam visibility. Test bottom, top and one interior layer. |
| Inspect one extrusion | Drag the vertical layer slider, then the horizontal move slider at the bottom | Check dense layers, layer floor and single layer mode, trackpad direction and arrow keys |
| Hand control to an agent | History, visible changes and the Pause control in the footer | Interrupt an edit, reject an obsolete result, undo a proposal, then resume by hand without losing selection |
| Finish offline | Check project, review any warnings, Save project and export only after approval | Compare reopened settings, program, warnings and verified archive. A blocked export must stay blocked. No physical print is part of this walkthrough. |

## Build 288 walkthrough

1. Open [bolt-rail.obj](examples/bolt-rail.obj) upright along Z with SuperTack and 15% infill. Check that Strength shows Grid. Open the pattern list and press Escape. The plate should stay clean.
2. Search for Gyroid and select it. Check that **Changed** shows the new pattern and that Reset returns to Grid. Apply Gyroid again and save a process preset.
3. Slice and inspect layers 10 and 11 in Single mode. In line type colors, check the blue curves around the three openings. Check the warning on layer 21 separately. Undo the edit and slice again. Compare the restored Grid view on layer 10.
4. With Gyroid selected, leave Fit arcs on and enable Gyroid arcs in Quality. Slice and choose **Show largest error**. On the Z-up rail at 15% density and 0.012 mm, check layer 29, move 41. Turn off Gyroid arcs to restore the original segments.
5. Ask an agent to [apply Gyroid](LIVE.md#change-the-infill-pattern). Watch the change on the plate, pause control and undo. Check the placement and meaning of the selector against Studio.

Headless native clicks and Escape passed at widths of 1120 and 1440 points. The actual preview renderer reproduced the original Grid image after undo. A live person still needs to judge the menu placement, layer navigation and handoff.

## Build 287 walkthrough

1. Open [Post](examples/Post.obj) on an ordinary X1C SuperTack plate. Under **Process → Global → Presets**, open [Post shells](examples/Post-shells.esprocess). Compare the two thicknesses and clear the bottom one. Check that the summary says one change is selected.
2. Apply once. Under Strength check the top minimum and the unchanged bottom setting. Use Changed to compare against Opened plate. Undo once. Reopen the preset and apply both changes.
3. Use **Save preset as…** to give the result a new name. Cancel once, then save. Open it on another plate. Confirm the project still needs saving and object overrides remain in place.
4. For a saved slot choose **Compare**. Return with **Back**, then repeat with Apply. Check scrolling and whether the current and proposed values are clear on a compact Mac window.

Native tests used simulated Mac file dialogs with real temporary files and headless light windows at 1120 and 1440 points. A person still needs to verify the real panels and the comparison with Studio.

## Build 286 walkthrough

1. Use Device to slice and check a single-spool X1C plate. Review the embedded preview and the printer details above the export action.
2. Save a checked file, then choose **Device → Inspect a saved file**. Select that archive again. Look for an exact match and compare the two small images. Use the same control after reopening to inspect a previous job without replacing your current one.
3. Change a setting, reslice and check again. Select the prior archive. Different G-code should be visible even if the images look identical. Close Device to return to the same plate and history.

The [native tests](device_file_checks.blood) used a real temporary file, a simulated Mac file chooser and light headless scenes 1120 and 1440 points wide. They check which command a click sends, both image positions, file comparisons and the effect of dismissing a pending read. Physical card, printer and Bambu Connect checks remain open.

## Build 285 walkthrough

1. Look for Printer, Plate type, the numbered filament slot and the Global or Objects switch down the left edge. Open Presets and return to Quality. Check the initial layer height marked Profile.
2. Press ⌘F, type “top shell thickness” and choose Show. Enter 1.21 mm. Set the bottom minimum to 0.81 mm. Compare the [three heights](validation/everyday218/README.md#compare-shell-thickness).
3. Open Preview and expand Color scheme. Pick a mode, inspect the current layer counts and scrub the two rails. Open Device after checking the project and cancel the export confirmation. Confirm that the preview layer and plate remain unchanged.

The Bambu Studio reference window had a first-run wizard over the center. Placement comparisons cover the visible controls around it. A person familiar with Studio still needs to judge mouse and trackpad behavior side by side.

## Evidence and exit decision

Build 261 adds [context menus](README.md#object-shortcuts-in-prepare). In a Mac window a right-click selected a rail on the bed. A click outside on **Slice plate** dismissed the menu without starting a slice. Control-clicking the ninth object in the actuator assembly opened its menu. A concurrent agent edit was refused. After **Make independent**, the same nine objects retained their centers. The [gesture checks](context_gesture_checks.blood) cover the four-point threshold for panning. The [menu layout checks](object_menu_checks.blood) cover 1120 and 1440 point windows.

Build 260 adds [Reload from disk](README.md#reload-from-disk) beside the selected part in Objects. Native and live controls both displayed the change from 8.4 to 10.8 mm at the two ends of a rail recess. Clicking the diameter located the selected instance. After reopening a project, use [Relink source…](README.md#relink-a-moved-or-reopened-source) to choose the original again. Build 296 tests this with a memory picker and headless layouts at 1120 and 1440 points.

Build 259 keeps the direct replacement controls in **Objects** and places [review](README.md#review-a-replacement-mesh) next to them. The light window frames both linked rails and starts below the bed for the enlarged center recess. The [native checks](replacement_review_checks.blood) exercise the decision controls at 1120 and 1440 points. An experienced user's walkthrough remains open.

Build 258 adds **Measure** next to Cut. The [native toolbar check](measure_ui_checks.blood) picks three rims across the 1120 and 1440 pt layouts. Try [the rail walkthrough](README.md#measure-a-model), orbit between picks, check **Remove last**, and close with Escape. Zoom or change view if a lip hides a rim. Check that a selected shoulder's model diameter is easy to distinguish from the opening in the generated paths.

Build 257 keeps uniform scaling as the default under **Scale**. Switch to **Independent** in the left panel. Check the red X, green Y and blue Z grips, type an exact dimension and compare the current and preview sizes. Shift snaps a drag to 1 mm. Try [the linked elbows](validation/everyday218/README.md#resize-one-linked-elbow) and use Undo to rejoin the copy. [Compact and wide tests](resize_ui_checks.blood) cover controls, snapping and preview geometry. The user still needs to assess grip spacing and mode switching on a trackpad.

For **Recovered section**, use the page arrows in **Slicing Result → Review** to find the part. Select **Show**. On the [horizontal bore fixture](validation/everyday218/README.md#inspect-the-horizontal-bore-tangent), layer 13 should have paths across both halves. Step up to 14 with the right slider’s **+** and check that the gap opens. On a crowded plate choose **Only part** in the legend. Build 273 also verified this sequence in a light Mac window on an eight-part plate at layers 43 and 44.

On a **Recovered inner wall** warning, select **Show** under **Slicing Result**. The [bevel plate](validation/everyday218/README.md#inspect-the-recovered-inner-wall) jumps to the second layer. Look for both perimeters, uninterrupted solid fill and a clear hole. In Build 272 a click in a 1440 × 900 pt native window selected part 8, layer 2 of a local frame. The separate isolated-wall card opened layer 44 with the previous layer visible for comparison.

In **Preview → Slicing Result**, choose **Show** on a **Rebuilt skin** or **Bridge split** warning. Check the single layer at the highlighted object, then use **Openings** to inspect its tightest passage. Those two layers can differ. The [sloped shelf walkthrough](validation/everyday218/README.md#inspect-the-sloped-shelf) exercises both destinations. Opening estimates describe nominal paths. Physical fit remains untested.

Build 270 keeps **Mirror** beside **Lay on face** above the bed. Select one copy in **Objects** and choose Mirror. Compare the reflected mesh with the original at the same camera angle. Switch axes in the sidebar. Apply with Return or discard with Escape. Try [the linked elbows](validation/everyday218/README.md#mirror-one-linked-elbow). The [compact and wide checks](mirror_ui_checks.blood) exercise the native toolbar, axis choices, comparison, blocked placements, cancellation and Undo. The plane follows the plate axes.

Build 309 adds **Preset library…** beside the portable file controls in **Process → Global → Presets**. On a new plate, import [Post shells](examples/Post-shells.esprocess) and [Ledge and rib speeds](examples/Ledge-speeds.esprocess) together. Search for `speeds` and check that only the ledge appears. Clear the search, compare Post shells and leave the current top thickness unchanged. Apply and check that only the bottom changes to 0.81 mm. Undo once. [Headless checks](library_checks.blood) cover the compact and wide controls, the blank plate and a stale confirmation.

Build 308 adds a numeric angle and free Z rotation to **Rotate** for a selection. In the [linked posts example](validation/everyday218/README.md#turn-linked-posts-by-30), enter 30° around **Selection center**. Check that the bridge stays still. Hold Shift while dragging for 15° steps. Cancel and confirm that the original links remain. Repeat with Apply and check Undo. Headless tests cover the draft and geometry. The Mac gesture walkthrough remains open.

Build 245 adds group turns to **Rotate** above the bed and **R** in Prepare. Select the [linked posts](validation/everyday218/README.md#turn-two-linked-posts-together) in order 2, 1. Choose **Plate center** and +90°. The bridge blocks the turn. Choose **Selection center** and check the two proposed centers. Drag the blue ring to another quarter turn and back. Return should apply exactly one edit. Undo should restore both posts. The same panel opens when an agent proposes a group turn. [Compact and wide window checks](group_turn_ui_checks.blood)

Build 244 keeps file comparisons under **Review & Compare** in the right sidebar. Open a checked single-spool preview. Compare its sliced 3MF, then choose **Compare wall contact** with the same reference. Zoom and cancel from the top right. Retry and choose **Overlay file walls**. Purple indicates the reference, with **Hide** beside its key. Repeat the G-code comparison using another program. Confirm the overlay disappears and **Different references** appears above the review findings. [Native regression](validation/everyday218/reference.blood)

Build 255 tracks the opening selected in the right-hand **Openings** browser. Check a trial on the left before leaving the original Preview. The [rail walkthrough](validation/everyday218/README.md#track-a-stepped-opening-through-a-rotation) compares the same shaft and recess. After Apply, slice and check, then choose either entry under **Rotated opening** above the regular opening list. The original IDs still work when the hole is horizontal.

In a 1440 × 900 pt Mac window, a synthesized click on **Apply** turned the rail 90° around X. A live command selected shaft #6 at L35 move 13. A click on recess #3 selected L25 move 26. On an eight-object plate both links selected moves on the fifth object. Undo and replay restored all 16 vertical regions. Test a larger list, a shallow recess and a support-filled bore with a human operator.

Build 254 adds a first-layer comparison to **Check all**. Select a part with a skipped top cut, run **Wider angles**, then **Check all**. Compare the two footprints in the left panel while Preview stays on the skipped tip. Apply a checked choice, slice, open **Coverage** and check that the model area, coverage and patch count match the trial. Undo should restore the original part. Slice again to confirm the original hold.

In a 1440 × 900 pt light-mode Mac window, live controls focused part 2 on the second tab and checked four candidates. The first available result retained its original number 3. A synthesized click on **Apply** selected X 90°. **Slice all** reused the checked first plate, and **Coverage** confirmed one patch and 38.62 mm² on part 2. A live Undo and repeat restored the hold. [Compact and wide checks](angle_footprint_checks.blood) also exercise the image bounds and button target. Human comparison with Bambu Studio remains open.

Build 243 adds **Check all** beside **Keep current angle** in the left sidebar. Start with a missing-tip warning in **Slicing Result**. Choose **Wider angles**, then **Check all**. The sidebar shows the part, current row, progress and who started the work. Zoom while it runs and use **Cancel comparison** at the top right. Retry and look for **Apply** only on available rows. The original plate stays visible until you choose one. The [mixed-plate test](validation/everyday218/angles.blood) holds export for the short part at layer 39 even with toolpaths on all 400 plate layers.

Build 242 keeps **Wider angles** beside **Try nearby angles** under the missing-tip warning on the right. Open the [wedge](validation/tip214/WEDGE.md), slice, check and choose **Show L39**. Choose **Wider angles** and check X 90° in the left sidebar. The original warning remains visible until you apply the trial. Compare the gaps against the nearby Y 0.25° option before deciding. Switching lists clears trial results. After Apply, slice and check again. Undo once restores the original input.

Build 241 adds **Open & arrange** beside **Open whole plate** in the light workspace. Try the [overlapping example](validation/everyday218/README.md). The usual button leaves the previous document and the chooser in place. Choose **Open & arrange**. Check **Process → Objects** for three items, two meshes, one move and zero turns. Slice and check the project. For a real plate with a missing first-layer island, choose **Show L1** in the right-hand review list to see the gap and affected part.

Build 240 keeps **Copy + fit** and **Auto arrange** in **Objects**. Open the [large elbow](examples/NestingElbow.obj) with Z up and duplicate it. Two ordinary bounding boxes would span 320 mm. Check that the arms now fit together. Under **Allow 90° turns**, choose **4 mm**. Look for the half turn in the selected part's settings, two distinct gaps in Top view and the nested-parts note above the list. Undo once restores the first placement. Undo again restores one part.

Build 239 keeps the chooser beneath the top bar. Open the [two-plate example](validation/everyday218/README.md) from Prepare. Check the slot conversion, choose **Open whole plate** and look in **Process → Objects** for two posts and a bridge. Select a post to see the linked copies. Slice and inspect the result on the right. The [light window checks](studio_choice_panel_checks.blood) exercise both rows and the import summary at 1120 × 720 and 1440 × 900.

Build 238 keeps **History** in the top bar. The left panel shows the current step, Undo and Redo destinations, the last saved or initial step when retained, and how many meshes the prior and future steps still need. In a Mac window, two linked instances changed from 9 to 12 mm high without a filename change. The panel identified both copies and showed the height change. A history jump restored 9 mm and **Shift-Command-Z** restored both 12 mm parts. A new wall setting at step 3 dropped the later geometry and reduced three retained meshes to one. A separate [hundred-edit run](validation/everyday218/README.md#replace-linked-meshes-and-branch-from-retained-history) exercised both ends of the 48-step history.

Build 237 keeps the selected warning and layer visible during import. The light workspace shows the filename and progress under Process, **Cancel import** in the usual upper-right job position and elapsed time in the footer. In a Mac window with three parts on the plate, cancelling a seven-file Add restored **Export 3MF** with the wall warning still focused on layer 21, move 93. The [native retry case](validation/everyday218/imports.blood) also zooms during Open and checks that an invalid file preserves the last checked result.

Build 236 [adds an opening navigator](opening_panel.blood). On the Mac, choosing Openings → Last located rail 24. Choosing #141 showed the support inside the recess on layer 2. Choosing #144 showed the shaft on layer 22. Both views retained the same checked program. [Compact and wide tests](opening_panel_checks.blood) cover part changes, paging within a part, Fit plate and unverified measurements.

Build 235 shows the active height, process or orientation comparison in the left panel, **Cancel comparison** at upper right and elapsed time in the footer. With 24 rails, the current warning list stayed visible while the second grid ran. Cancelling and starting again preserved the preview at layers 5–10 and move 2. A [native scene test](trial_worker_checks.blood) presses the cancel button at 1120 and 1440 points.

Build 234 opens a [named proposal](LIVE.md#review-a-group-of-edits) over the checked mixed plate. In the light Mac window, switching to Current and Top changed only the comparison. Pause returned to the isolated wall at layer 21, move 93. After Resume, applying a fresh proposal showed Select #2 and Flip #2 in one History entry. Undo group and a fresh slice recovered the original program digest. The controls use the same left list, central bed, right result, top right actions and footer as the everyday workspace.

Build 233 [revises a three-part plate](mixed_revision_checks.blood). In the light Mac window, replacing Datum block detached one copy and left the other two parts in place. The save panel proposed one extension and corrected an intentionally doubled one. On reopen, Show selected the same inner wall on Rear rail at L21, move 93. Flip part #2 returned to Prepare in a single undoable edit. Check project cleared the warning and the comparison showed +55 s and +0.07 g PLA. A second pass through live MCP reproduced those values and Undo restored the old input. A real printer and a human familiarity walkthrough are still outstanding.

Build 232 opens in light mode. The [compact scene](object_name_checks.blood) exercises Rename, typing, Apply, Cancel and exclusion of concurrent edits. In a 1440 × 900 pt Mac window the [two-rail exercise](validation/everyday218/README.md#edit-and-reopen-two-rails) showed both names and the selected copy's overrides in Objects. Save project opened the macOS panel. Saving to a new name produced the same bytes as the CLI control. On reopening, Changed reset to zero and Review located the same inner wall on rail 2 at layer 21, move 145. The [dialog test](everyday_plate_checks.blood) also covers export and verification using simulated dialog answers and real temporary files. Human mouse and trackpad comparisons remain open.

Build 231 adds [Changed](changed_settings.blood) beside Global and Objects. The [compact test](changed_settings_checks.blood) switches comparison references, resets one motion switch and opens the object with an explicit 0% infill. The [public coupon test](validation/everyday218/changes.blood) checks all eight choices and one number against the input after every edit. Ask a person to find a global value that a copy overrides, restore inheritance for only that field and explain why the document can still be unsaved after Changed reaches zero.

Build 230 adds [links to Process](review_settings.blood) from five findings. In the [compact scene](review_history_checks.blood) a flow hold opens Speed, one click applies both caps and a read-only panel shows earlier findings. Verify that a person can distinguish the two caps from sparse infill speed, understand when measurements are unavailable, and use Undo to return to the previous plate.

Build 229 shows the supported ledge's wall and support findings together on the right. The [compact scene test](review_queue_checks.blood) clicks both at 1120 × 720. The [Mac runner](validation/everyday218/README.md#review-the-supported-ledge) confirms the same selections through live commands. Verify that a user can distinguish the red gap start, selected extrusion and checked export decision.

Build 228 places **Go to…** above the right slider and makes the move count under the plate clickable. The [scene test](preview_jump_checks.blood) covers focus at compact and standard sizes. In a native Mac window, the [320-layer housing](validation/everyday218/README.md#reproduce-the-curved-housing) retained its checked program when jumping forward and back, typing an invalid layer and switching to Single. Test the first place a person looks for a jump control, and whether the result at a height between layers is clear.

In Build 227, a Mac window running in light mode accepted R, a Shift drag to 75° around Z, Return, S and a Shift drag to 130%. The dimensions and preview changed before each commit. Two undos restored the original input. Escape dismissed separate scale and rotation proposals from live MCP without changing the part. These were synthesized mouse and key events. A walkthrough with a person using both a mouse and a trackpad remains open.

The [native scene test](studio_workspace_checks.blood) checks navigation, process categories, object access and slider input at several widths. A [compact layout test](printer_setup_checks.blood) opens the printer and filament controls and selects a bed and display color. The [numeric field test](number_editor_checks.blood) types a search, opens Wall loops, applies a value and resets it through Changed. The [public acceptance runner](validation/everyday218/README.md) verifies the review program and intervening edits. Neither proves a human found the controls naturally.

In a 1200 × 800 isolated Bambu Studio 02.08.02.61 window, Prepare showed the printer, filaments and process stack at left, placement tools over the bed, Slice plate at top right and the orientation control at bottom left. The first-run wizard was open. This was a visual layout check of the underlying Prepare window only. Engineering Slicer moved its cube to the lower left after this check. A [native input test](selection_checks.blood) clicks the cube, exercises multi-selection and arrow movement, and verifies text entry still works. The later Preview check below covers control placement. A human walkthrough and a physical mouse and trackpad comparison remain open.

In the same Studio version, a two-rail Studio file showed Preview with the vertical slider at the far right, the move slider below the plate and a single-layer control at the bottom right. The setup wizard obscured the center. Build 226 moved the vertical slider outside Slicing Result. In 1120 × 720 and 1440 × 900 native windows, both endpoints stayed reachable and [the checked plate retained its program](BLOOD.md#build-226-preview-controls-and-timing). The [native drag tests](layer_slider_checks.blood) also exercise a 2560-point workspace. Studio compatibility with raw G-code from Engineering Slicer remains unresolved.

For each walkthrough, keep the reference version, fixture, display size, input device, first unexpected action, affected control, correction and repeat result. Keep personal screenshots and projects private. Treat any lost edit, incorrect scope, accidental action or misleading export state as a blocker. Fix repeated search or relearning in the ordinary path before treating this gate as passed. Ask the user to evaluate a runnable milestone before making deliberate changes to the layout. The user walkthrough is still open.

## First-layer inspection

Build 246 opened in light mode on macOS. In a 1440 × 900 pt window, live review focused the missing triangle on part 2 of a three-part assembly. A synthesized click on L2 showed model paths around the same triangle. The back arrow selected part 1 on L1. **First layer** fitted both pins and the third part. The checked program and undo depth stayed unchanged. Repeat with the [public tapered feet](validation/everyday218/README.md#inspect-two-missing-contacts), then compare with a mouse and trackpad on a real project.

Build 247 adds **Coverage** in the same row. The native window showed the uncovered feet on the [test bridge](validation/everyday218/README.md#measure-planned-first-layer-contact). Clicking **Smallest** fitted the full 43.71 mm² patch. A live change to elephant foot compensation appeared in Quality, the coverage map and the comparison below Review. Undo and recheck restored both the areas and program. On a three-part plate, **Inspect patch** fitted the second wing’s contact. The right arrow opened the third part, showing the unfilled openings and material around them. The UI checks used synthetic clicks and live MCP.


## Work with two plates

In the light workspace choose **Plates** and **Duplicate plate**. Rename the copy, change Elephant foot and check it. Move it left. Click the original and verify the earlier layer, camera, compensation and checked output. Save the project and reopen it. Expect both names in order and an independent history on each plate. Slice and check each again.

The Build 248 Mac run used a 1440 × 900 pt window, live commands and synthesized clicks for tab selection and Save. The [layout checks](plates_ui_checks.blood) cover 1120, 1280, 1440 and 1660 pt widths, including long names and the rename field. Compare tab discovery and switching with a human using the familiar slicer before revising placement.


## Move a selection between plates

In Prepare choose the two posts under **Objects**, open **Plates → Transfer…** and check the destination and remaining object count. Escape should keep the same selection. Choose **Move here**. The new tab should show the transferred objects selected. Save, close and reopen. Check **Undo both**, then **Redo both**. Compare the original and combined plates using the [linked post fixture](validation/everyday218/README.md#move-linked-posts-between-plates).

Build 249 passed this round trip in a 1440 × 900 pt light Mac window using live selection and synthesized clicks for Transfer, Move here, Save, Undo both and Redo both. The chooser held off an AI settings edit. Compact and wide headless checks covered paging, cancellation and long names. Direct drag between beds and human discoverability remain open.


## Slice and review all plates

Click **Slice all** in the upper right. Follow the current plate and stage in the top strip. Verify the estimates and select a plate with a hold. Confirm the sidebar points to the affected object and layer and that Export is unavailable. Return to a checked plate and compare its previous layer. Choose **Manage plates** to return to the tab tools.

Build 250 used the light 1440 × 900 pt Mac window. A synthesized click ran both plates in a reopened workspace. The four-plate run later showed separate clear, warning and blocked outcomes. Clicking the held tab revealed the missing tip on object 2 at layer 97. The [native acceptance case](validation/everyday218/README.md#slice-all-plates-and-reuse-checked-previews) compares three tabs with independent CLI controls. Compact and wide layouts have headless coverage. Human comparisons remain open.

## Split to objects and Merge objects

Build 251 opened the linked posts in a 1440 × 900 pt Mac window in light mode. With both posts selected, a click on **Merge objects** left one 72 × 20 × 6 mm object and the bridge. After checking the plate, a click on **Split to objects** in Prepare selected both posts again. Two live undo actions restored the clean document. Both buttons also received input at 1120 × 720 and 1660 × 900 in the headless UI test.

For a human comparison, start from the same three items in Studio. Compare where you look for Split and Merge, how the selection changes, and how easily you can identify the independent objects after reopening. The app still lacks a volume tree and a separate Split to parts command.

## Open a Studio project

Build 291 adds [Review Studio project settings](README.md#review-studio-project-settings) in **Process → Global → Presets** and in the whole-plate receipt under **Objects**. The [native tests](studio_review_process_checks.blood) click through the selection and cancellation controls at 1120 and 1440 points in light mode. They also check that a live edit is visible and reversible. The [offline case](validation/everyday218/README.md#check-studio-import-diagnostics) compares a selective import with a manual wall edit. A physical mouse walkthrough of this new review remains open.

Open the [two-plate fixture](validation/everyday218/README.md#import-both-studio-plates). Check the project-wide buttons above the choices for one plate and one item. Open all plates, save and run Slice all. Check that tab 1 says Plate 2 and tab 2 says Plate 5. Repeat with the overlapping file. The previous document must stay visible after a failed import. Choose Arrange all and inspect the movement count on each tab.

Build 252 passed these clicks and native Save in a 1440 × 900 pt window. The project row also has compact and wide headless tests. A real three-tab assembly reopened with the same checked programs. An agent changed the second part on tab two. Only that tab needed a recheck. Undo restored all three programs. Human feedback on the choice labels and source numbering is still open.

Build 262 exercised the [import report](README.md#review-a-studio-import) in the native 1440 × 900 pt Mac window using simulated clicks. One 12-plate source had five conflicting volumes across plates 7 and 8. Plate 7 offered no conversion. Plate 9 opened separately with one item from slot 4, now in PLA slot 1. The native check and independent CLI conversion agreed on all 50 layers' program bytes and the warning about four skipped wall loops starting at layer 40. Cancel on a separate file with paint, a modifier and a disabled item preserved the original input. [Headless checks](studio_report_checks.blood) cover compact and wide layouts. Human review and actual mouse and trackpad use remain open.

## Inspect a skipped loop

From the checked Slicing Result, select Show and follow the highlighted cross with Next. Verify the [inner and outer examples](validation/everyday218/README.md#compare-skipped-inner-and-outer-loops). A pink cross marks a discarded centerline vertex. It does not by itself indicate a hole in the model.

Build 263 used simulated clicks on a 1440 × 900 pt Mac window. A real converted plate showed four second-wall markers. Next visited layers 40, 40, 41 and 41 and returned to the first mark. All four boxes were covered. The thin-spur control showed a 6.889 mm gap to the nearest planned model bead on layer 3. An agent can show the same location in the window using the current target and revision. Check legibility and the distinction between skipped paths and missing material with a human user.

## Adjust support and inspect the gap

Build 284 ran the [Post exercise](validation/everyday218/README.md#compare-wall-order-and-infill-direction) in a 1440 × 900 pt light window. A synthesized click changed the order from Preview, and typing 0 under Strength changed the grid. Changed showed both settings. Clicking Reset on Order of walls retained the 0° grid. Undoing the reset and both edits restored the clean checked program. Repeat with a human using a bracket that has narrow ribs and an outer brim.

Build 283 opened in light mode at 1440 × 900 pt. On [Post at layer 100](validation/everyday218/README.md#pick-a-wall-and-step-through-seams), a synthesized click selected inner wall move 4. Shift → showed seam 2 at move 5. The sidebar arrow selected seam 1. Clicking the outer ring recovered move 5 and clicking a helical lift switched the bottom slider to event 4. The checked input, program and empty undo stack stayed intact. Human pointing accuracy at normal working zoom remains open.

Build 282 adds [motion event inspection](README.md#inspect-travel-and-retraction). On the mixed plate at 0.16 mm choose layer 46 and **Stack**, then press E and enter 346. Check that the highlighted travel crosses from the post to the rail at Z 7.8 mm after extrusion 425. Try **All**, then jump to layer 100 and compare events 9–11 to the saved file.

Build 281 adds [cooling inspection](README.md#inspect-cooling-and-minimum-layer-time). On the 0.16 mm plate, use **Fan speed** on layer 2 to jump to layer 1. The command changes from 100% to 0%. On layer 100 select the post, **Slowdown** and **Largest drop**. Raise Min print speed to 37.5 mm/s and slice again. The target stays at 8 s. Click **Shortest** and compare the selected layer with the chart. Undo and check the plate again.

Build 280 keeps the color controls in Slicing Result. On the [mixed plate](validation/everyday218/README.md#compare-preview-colors-and-layer-times) at 0.16 mm, inspect layer 2 in Width. Choose Widest, return to the complete layer and check Height. At layer 40 in Layer time, click the second bar to reach layer 46. In Object, click the post and then Only part. The test window showed 21 of 695 moves and kept the same checked program. Compare the slider, chart and legend side by side with Studio.

Build 279 puts **Support painting** on the Prepare toolbar and in **Process → Global → Support**. On the [bracket](validation/everyday218/README.md#keep-a-bore-clear), select the part and enable support. Use Fit part, Front and a short upward drag to see both undersides. In a 1440 × 900 pt Mac window, clicking the bore ceiling marked its two triangles red. Enforcing the ledge marked two more green. Done returned to Prepare. Two live Undo steps restored the exact original input. Repeat on a curved bore and check how easy it is to identify the separate patches.

Build 278 adds **Top interface layers** and **Top interface spacing** after **Base pattern spacing**. On the [supported ledge](validation/everyday218/README.md#inspect-the-top-support-interface), set two layers and slice. In **Slicing Result**, choose **Show L158** beside the teal swatch. **Next L159** should turn the lines through 90°. Select move 5 on layer 158 and check the feature label. A simulated click, live navigation and Undo were verified in a light 1440 × 900 pt Mac window. Editing the last row was also tested at 1120 × 720. A human walkthrough remains open.

Build 277 puts **On build plate only** below **Threshold angle** in **Process → Global → Support**. Compare [three floor shapes](validation/everyday218/README.md#restrict-support-to-the-build-plate). Verify **Changed**, **Reset** and Undo. In a light 1440 × 900 pt Mac window a simulated click changed the placement on an eight-part plate. **Slicing Result → No support left → Show** outlined 21.991 mm² on part 2, layer 51, with layer 50 visible. The live command reproduced the same input and program. A human walkthrough remains open.

On the [short floor](validation/everyday218/README.md#inspect-the-support-start), choose **Slicing Result → Support start → Show**. Check the red cross against the layer below, then choose **Support settings** to reveal **Process → Global → Support**. The two layer handles, move marker and checked result should stay put. Build 276 tested Show with a simulated click and opened the settings by live command on an eight-part plate in a 1440 × 900 pt light Mac window. The longest unexplained run began on part 8, layer 23, move 459. Browsing every start and a human comparison with Studio remain open.

Choose **Support** in the Global process tabs. On the [supported ledge](validation/everyday218/README.md#adjust-support-under-the-ledge), try 0.31 mm for **Top Z distance** on a 0.20 mm plate. The caption should show two layers at 0.40 mm. Check the paths on layers 158 and 159. In **Changed** select the field and reset it. A live grouped edit of all four settings should appear once in History. Undo and check again.

Build 275 verified these controls in a light 1440 × 900 pt Mac window. Typing into the field prevented an AI edit. On an eight-object plate a draft of 0.41 mm showed three layers at 0.60 mm. Cancel kept the previous value. **Support gaps → Show** focused part 4 on layer 45, move 292 after the revised slice.

## Inspect a recovered wall

On the [faceted rails](validation/everyday218/README.md#inspect-the-faceted-rails), use **Show L2** in **Slicing Result → Recovered wall**. Look for an outer and inner wall on both rails. The gap above their shared base should remain open. Build 274 also verified a 140-layer belt in light mode. **Recovered walls × 3** opened layer 43. **Isolated walls** selected move 1,743 on layer 128. **Skipped wall loops** focused the fourth mark on layer 123. All three views kept the same checked program and clean document.

1. Open the [relief strip project](validation/everyday218/README.md#inspect-the-restored-outer-wall) in Prepare. Slice and check the plate.
2. In Preview, find **Recovered walls × 9** below the estimate. Click **Show L2**. The right slider should show only layer 2. Inspect the relief and step to the layer above and below it.
3. Confirm the original project stays clean and the check remains available.

Build 253 opened a four-plate project in light mode at 1440 × 900 pt. After a live **Slice all**, a synthesized click on **Show L92** switched to a top view at 18.4 mm. The four checked tabs, program digest and undo depth stayed unchanged. The finding identifies a complete layer. It does not identify an exact point where the original inset failed. A human walkthrough remains open.

### Pin for Arrange on an eight-part plate

Build 264 opened in light mode on macOS at 1440 × 900 pt. A simulated right-click on a mount opened the object menu. **Pin for Arrange** marked its Objects row. **Arrange** above the bed moved seven neighbors and held the pinned mount at the same XY and angle. Live Slice and Check reported an isolated outer wall on layer 44. Two Undo steps restored the clean input and the original program on recheck. The [linked-post exercise](validation/everyday218/README.md#pin-one-linked-post) checks reopening, selection order and a failed layout. Hand testing against Studio with a mouse and trackpad is still open.

### Review and adjust an alignment

In Build 265 a native light-mode window at 1440 × 900 pt received an AI proposal to center three mounts on Y. One selected mount was pinned. The two orange marks showed the original positions of the other two. A second live edit was refused while the proposal was visible. A simulated click changed Center to Front. The different part depths produced different center coordinates and one common front edge at 124.381 mm. Apply moved only objects 2 and 5. Undo restored the original placements and kept the pin on object 4.

In another run the sidebar showed three intervals of 23.995 mm for four objects of different sizes. After applying, all three edge gaps agreed with the readout. The [window tests](alignment_ui_checks.blood) exercise the toolbar and Return at 1120 × 720 and 1440 × 900 pt. Physical pointing devices and a side-by-side check against Studio remain open.

### From eight objects to a three-part plate

In the light-mode Mac window, select parts 2, 1 and 6 on an eight-object project. Use **Isolate** above the object list. The bed should show three objects, with a reminder that Slice plate still includes all eight. Switch to Preview and check for eight objects. Return to Prepare, select the same three again and choose **Copy to new plate**. Check the new tab and use **Slice plate**. Expect just three objects. **Undo plate change** should return to the original plate with five objects still hidden. Use **Show all** under the bed.

Build 266 passed this walkthrough at 1440 × 900 pt using live commands and simulated mouse clicks. A separate right-click on the second name opened its menu and Isolate left only that part visible. The [window tests](object_visibility_checks.blood) check row and recovery controls at 1120 and 1440 pt, plus a secondary click on the name. Manual comparison with Studio remains open.

## Recall a selection after reopening

1. In Prepare, open **Process → Objects**. Select two or more rows and press ⌘G. Cancel with Escape once, then enter a name and press Return.
2. Select an unrelated part. Hide one member. Use **Select group** from a visible member. Check that the hidden member reappears and that the member you clicked is the anchor.
3. Move the selection one millimeter. Check that linked copies outside it stay put. Undo. Use **Rename group…**, then **Ungroup**. Undo once to restore the name.
4. Save and reopen the editable project. Check the name under each member and recall them in one step. Slice the plate. Check the object count in Preview. Naming a group should leave the print program unchanged.

Check the right-click menu beside a long name and the keyboard shortcut at a compact window size. Compare with the user's usual Mac workflow before closing the familiarity gate.

Build 267 reproduced the naming, recall and Undo flow on an eight-object plate in light mode. Simulated typing in a 1440 × 900 pt Mac window and live MCP produced the same saved input identity. The group labels appeared under objects 1, 2 and 6 in Preview and the result still showed eight objects. [Case 43](validation/everyday218/README.md#recall-a-named-selection) covers reopen, nudge and Undo on a three-object project.

## Exclude objects from print

In Prepare choose **Process → Objects** and select several rows. Click **Exclude selected**. Confirm the count under the bed, diagonal stripes on the excluded models and **Include** beside their names. Try Hide and Show on one of them. Its print status should survive both actions.

Slice the plate. Check the included count in Slicing Result, the missing paths and the excluded labels. Inspect Coverage for a later included object. Undo in Prepare and slice the full plate again. Save and reopen an editable project with exclusions and compare the rows. Try to exclude the last printable object.

Build 268 exercised a simulated multi-row button click and a separate live command on an eight-object project in a 1440 × 900 pt light window. Both paths selected the same printable layout. The original selection coloring was ambiguous, so the final build stripes excluded parts. Coverage showed part 6 as part 6 after rows 3–5 were excluded. The linked-post case covers reopening and refusal of an empty print selection. Human mouse and trackpad confirmation remains open.

## Lock a reference and watch an AI alignment

In the light Prepare window, go to **Process → Objects**. Pick the reference and click **Lock object** next to **Select all**. Check the Locked label and the **Unlock object** button. Select two more parts. Ask for a front alignment preview. The sidebar should name the locked reference and show the two proposed centers. Orange dots on the bed show the previous centers. Apply, inspect Preview, then Undo once. Both neighbors should return and the reference should stay locked.

Build 269 exercised this in a 1440 × 900 pt Mac window with a simulated click and a live MCP proposal. The [light layout checks](edit_lock_ui_checks.blood) cover 1120 and 1440 pt widths. A first attempt placed Lock on its own row and pushed a reset control outside the compact window's clickable area. The single-part action now shares the selection row. A user's side-by-side walkthrough with Studio remains open.
