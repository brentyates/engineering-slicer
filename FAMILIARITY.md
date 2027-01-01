# Everyday UI acceptance

**A person who already slices projects in Bambu Studio should be able to prepare and review a normal plate here without learning a new layout.** This is part of Gate 1 and the Blood evaluation. Familiarity is a product requirement even if a workflow already works through commands.

Use the Mac version of Bambu Studio as the primary reference. Check shared conventions against OrcaSlicer and PrusaSlicer. Where they differ, favor the Bambu workflow for the X1 Carbon. Match the location, meaning and behavior of controls. Use our own Blood controls, artwork and visual style. Default to light mode. After the ordinary workflow is complete and the user is comfortable, compare proposed improvements against the same tasks before moving controls. Leave printer communication and unsupported features out. Keep experiments opt-in, AI activity visible, and pause, undo and confirmation available.

## Build 235 coverage

The table describes the native desktop for the first X1C workflow. **Working** means the named action is implemented for that scope. **Partial** means a common part of the task is still missing. **Missing** means there is no everyday desktop flow for it yet. Printer and material coverage is deliberately narrow. A passing offline test never qualifies hardware.

| Look here | Working | Partial | Missing from everyday use |
|---|---|---|---|
| Prepare and file controls | Open, add, replace, Save As, overwrite, dirty close prompt, undo, redo and local recovery | Selected Studio plates, bounded recovery history | Recent files, switching between multiple editable plates |
| Printer | X1C 0.4 mm Standard, independent plate choice, bed temperatures and early setup notes | Single-spool presets only | Per-setting provenance and preset management |
| Project Filaments | Slot and material display, temperature and flow details, single-spool color in Prepare and Preview | Generic PLA only | Material profile editing and checked AMS output |
| Toolbar above bed | Copy, arrange, XY move handles, uniform scale grips (S), rotation rings (R), lay on face (F), cut and temporary multi-selection | Group movement supports translation | Group transforms, pivots and persistent locks |
| Bottom left of bed | Clickable view cube, adjacent faces, reset and orientation axes in Prepare and Preview | Cube yields space to nearby Move handles | User confirmation of camera gestures and shortcuts |
| Process → Global | Five categories, local presets, search and individual resets for 19 numbers and eight choices | Changed compares with the opened plate or last applied settings | Region overrides, named portable profiles and migration |
| Process → Objects | Name a copy, restore its source label, replace one or linked meshes, flip one or linked copies, inspect effective wall loops and infill, inherited or explicit values, independent Use Global controls | Two per-object settings | Full object, part and modifier tree |
| Quality | Standard layer heights, seam settings and arc controls | Explanations for output limits | Painted seam control |
| Strength | Wall loops, top and bottom layers, sparse infill density and pattern | Independent object overrides | Local modifier volumes |
| Speed | First-layer perimeter and fill, inner wall, sparse and solid infill, top surface and bridge speeds, individual flow and wipe switches | Switches require a standard SuperTack plate. Outer wall shows its profile target | Travel, gap, support and acceleration controls |
| Support | Enable support | Additional support capabilities outside the ordinary panel | Support painting and interface controls |
| Others | Brim, skirt and adhesion tools | Adhesion depends on the plate | Full preset comparison view |
| Preview | Two right-edge layer handles, horizontal move slider, single-layer mode, direct entry for layer, range, height and move, filters, color modes and whole-plate time by type | Time breakdown needs an X1C estimate | Physical trackpad comparison and saved review history |
| Slicing Result | Review holds, unknowns and warnings below the estimate. Select Show to locate a finding. Follow a Process link, flip a flagged part or compare findings, time and PLA against the previous checked step. | One representative location per group and five Process links | Per-span navigation, comparisons across sessions and all experimental screens |
| History and AI review | Step list, Current and Proposed views, Top and Isometric, estimates, findings, Apply group, Dismiss, Undo group and Pause | Groups cover single-spool plate edits | Revise individual steps during review |
| Upper right | Slice, check, cancel a slice, comparison or check, export a verified offline archive | Review holds require inspecting the result | Printer connection and job monitoring remain outside this offline milestone |

## Compare by task

Run the same tasks in both applications with a mouse, then with a trackpad. Use a two-part plate, a single tall part and a complex mechanical assembly. Start with the same nozzle, bed and filament. Try a compact Mac window and a large display. Record the first place someone looks, actions taken, errors, unexpected camera changes and whether they needed guidance. Verify the resulting settings and paths as well as control placement.

| Task | First place to look in Engineering Slicer | What still needs proof or work |
|---|---|---|
| Open and inspect a plate | Prepare, with a whole-bed view and the active model name under the bed | Finder open and drop, recent files, camera shortcut comparison and multi-plate behavior |
| Confirm the machine | Printer, plate and nozzle at upper left, then Project Filaments | Change only the plate, then apply the complete preset. Verify scope, temperature, conflicts and Undo. Pick a filament color and inspect it in Preview. |
| Change layer height or seam | Process → Global → Quality | Search for a seam setting, edit a number, inspect Changed, then reset. Check preset picking, help and object scope. |
| Add walls and change infill | Strength → Wall loops and Sparse infill density | Verify scope and units after a preset change and reopen |
| Change speeds, supports and adhesion | Speed, Support and Others | Verify first-layer and other speeds against the preview. Support still exposes a switch. Check that a rejected brim width preserves object placement. |
| Name a copy | Prepare → Process → Objects → select one → Rename | Confirm the other name survives. Reopen, check names and try Undo before a mesh replacement. |
| Give one copy different walls | Objects → select a part → Edit part | Verify hierarchy, selection sync, context menus and override indicators with an assembly |
| Arrange and resize | Toolbar over the bed, then object settings | Command-click two parts, use Move handles and keyboard nudges, try a collision and undo. Verify keyboard behavior and toolbar icons against Studio. Try grabbing a ring edge-on and scaling a small part. Check Shift snapping and Escape. |
| Inspect a slice | Slice plate at upper right, Preview tab, Slicing Result and line-type colors on the right | Verify camera gestures, color and time breakdowns, layer-range handles, travel and seam visibility. Test bottom, top and one interior layer. |
| Inspect one extrusion | Drag the vertical layer slider, then the horizontal move slider at the bottom | Check dense layers, layer floor and single layer mode, trackpad direction and arrow keys |
| Hand control to an agent | History, visible changes and the Pause control in the footer | Interrupt an edit, reject an obsolete result, undo a proposal, then resume by hand without losing selection |
| Finish offline | Check project, review any warnings, Save project and export only after approval | Compare reopened settings, program, warnings and verified archive. A blocked export must stay blocked. No physical print is part of this walkthrough. |

## Evidence and exit decision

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
