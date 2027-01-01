# Engineering Slicer roadmap

**Destination** · A daily driver for one Apple Silicon Mac and a Bambu Lab X1 Carbon, and a credible public evaluation of Blood for production software built with AI agents. Both outcomes matter. The first supported setup is a 0.4 mm nozzle, Cool Plate SuperTack and Generic PLA on a single spool.

**Current milestone** · Make the everyday single-spool workflow dependable. Default to a light native UI with its own visual identity. Keep everyday controls where an experienced slicer user expects them, track [working, partial and missing functions](FAMILIARITY.md) and defer layout experiments until the workflows have caught up. Start with [the next four changes](#next-four-changes). Keep the ordinary path usable at every milestone. This is a living plan. Unchecked items are proposed acceptance criteria, including work on features that already have partial implementations.

## What the finished product feels like

I drop a revised bracket assembly into a native Mac window. The slicer identifies the fastener holes, shows what changed and preserves the rest of my plate. I select a bore and a mating face. I ask the agent to keep those features in tolerance, avoid supports inside the bore and give me a faster option under a material budget. It shows the rejected candidates and why, then previews the best two on my actual plate. I can turn either one over, inspect the first suspect extrusion, change a setting, pause the agent or undo its entire proposal.

I keep one version and compare it to the conventional slice. The saved project reopens with the same intent, geometry and process. The verified printer file identifies exactly which version it came from. On a two-color part I also see every swap, the tower and the material cost. I choose when to export and when to print. Later I attach measured fit, time and failure observations so the next recommendation can cite evidence from my printer.

## What counts as complete

| Gate | Demonstration | Depends on |
|---|---|---|
| Gate 1 · Everyday Mac workflow | A fresh install handles a revised multi-part plate, interrupted work, review, save, reopen and checked offline export without terminal intervention. Human and agent can trade control safely. An experienced Bambu Studio user completes the [familiarity walkthrough](FAMILIARITY.md) without needing a new control map. | A, B1–B8, C, D, E1–E6 and E9 |
| Gate 2 · Single-spool X1C | Repeated, explicitly authorized jobs satisfy declared fit and functional criteria on the target machine. A held job remains held on every surface. | Gate 1, B9–B10, E, F |
| Gate 3 · Multicolor | A two-slot PLA assembly and a part with two colors at the same height complete setup, preview, independent verification and authorized physical evaluation. | Gate 2, G1–G7 |
| Gate 4 · Engineering advantage | At least two opt-in path strategies and one constrained optimizer yield repeatable, measured benefits on functional parts through native UI, CLI and MCP. | Gate 1, H–J and the physical evidence from F |
| Gate 5 · Blood verdict | A second developer can reproduce the public correctness, performance and development study and understand where Blood succeeded or fell short. | K–L across every gate |
| 1.0 · Personal release | All five demonstrations have evidence, a reproducible Mac release, known limitations and a recovery path. | Gates 1–5 |

Gate 1 is first. Maintain the comparison harness, Blood measurements and public fixtures throughout. After Gate 1, keep advancing offline multicolor and engineering work while awaiting any physical approvals. Missing hardware evidence keeps the corresponding gate open. Full Studio feature parity, every filament and every printer are outside this finish line.

The gates are release decisions. The work list below includes planned improvements and research candidates. Use the following sequence to keep the scope of the first usable release clear.

| Increment | Required proof before moving on |
|---|---|
| First integrated batch | A1–A5, D1 and the first four public cases from the next-change table. Capture baseline timings now. |
| Everyday beta | Finish A including the familiarity walkthrough, B1–B8, C and D with E1–E6 and E9. Run the coupon, rail, wedge, mixed plate, ledge, curved housing and refusal cases from the corpus. Include a fresh-user run with no terminal. |
| Single-spool release candidate | Add B9–B10, E7–E8 and F. Publish mismatches. General byte equality with Studio is a research target, never a substitute for actual job checks. |
| Color and engineering trials | Complete G1–G7. Use H1–H4 and H7, at least two of I1–I7 with I8, and J1–J7. If choosing joint construction, also complete H5–H6. Keep the other experiments on the research backlog. |
| Release review | Complete K and L. For proposed speed targets publish the measured outcome and decide whether any miss blocks daily use. Unmet correctness or hardware gates stay open. |

## Evidence at Build 253

| Demonstrated offline | What is still open |
|---|---|
| [Recovered outer walls](validation/everyday218/README.md#inspect-the-restored-outer-wall) and [replay of all 14 converted plates](BLOOD.md#build-253-open-outer-walls). The previously failing plate now reaches all 140 layers. | Two missing-tip holds persist. Verify swept bead coverage and clearance after final motion planning. Review the isolated spans and skipped loops before considering a physical trial. |
| [Whole Studio workspaces](validation/everyday218/README.md#import-both-studio-plates) with source numbering, linked instances within each tab and optional rearrangement. [Five local conversions](BLOOD.md#build-252-studio-workspace-conversion) covered 14 plates. | Cross-plate links, profiles, the full list of omitted source attributes, and conversion of unsupported volumes. |
| [Split and merge](validation/everyday218/README.md#merge-and-split-disconnected-objects) with fixed neighboring geometry, 30-layer CLI, MCP and live agreement after reopening, and [exact undo of transformed copies](shell_objects_checks.blood). | Floating volumes, mixed per-volume overrides, a parts tree and asynchronous work on very large meshes. |
| [Slice all plates](validation/everyday218/README.md#slice-all-plates-and-reuse-checked-previews), reuse valid previews, cancel without publishing partial results, show estimates and replay [a saved workspace](README.md#slice-and-review-a-workspace) via CLI or MCP. | Frame latency and peak memory at 12 large plates, interruption during archive work, human navigation. |
| [Move or copy linked parts](validation/everyday218/README.md#move-linked-posts-between-plates) with fixed neighbors, destination settings and [paired undo after reopening](transfer_checks.blood). | Transfer to a brand new tab, empty source plates, tight shapes that require nesting and transfer of feature-specific instructions. |
| [Independent plates](validation/everyday218/plates.blood), [workspace save and reopen](plates_document_checks.blood) and [recovery](plates_recovery_checks.blood). Reopening and checking two variations reproduced both program digests. | Studio settings, multi-slot workspaces and memory profiling at the twelve-plate limit. |
| [Native Blood app](START.md), [shared commands](LIVE.md), revision checks, Pause, 48 history transitions, [local recovery](recovery_checks.blood), verified staged saves, [background slicing](LIVE.md#follow-a-background-slice) with cancellation and stale result protection | Recovery format migration and sustained responsiveness on large meshes |
| [Background comparisons](LIVE.md#follow-a-comparison) for three layer grids, process changes and six orientations. A [24-part run](validation/everyday218/heights.blood) kept the selected layer, move, zoom, checked program and review through cancellation and retry. | Deep cancellation during support and pricing, end-to-end input latency. |
| [Background reference comparisons](validation/everyday218/reference.blood) for G-code and wall contact. The Mac kept a selected deposition and zoom through cancellation and retry on an 899-layer plate. | Measure snapshot time and memory. Interrupt file reads and archive work sooner. Test multiple reference plates. |
| [Background angle checks](validation/everyday218/angles.blood) with cancel, retry, CLI agreement and Undo. Checked export catches the short part’s missing tip on a 400-layer plate. | Measure interruption on larger meshes, compare contact and openings across trials and verify actual part dimensions. |
| [Wider angles](angle_choices.blood) on compound parts. [Rebuilt wall checks](multi_wall_checks.blood) and an explicit 90° turn let both remaining, equivalent local plate selections pass offline with warnings. | The original orientations stay held. Isolated wall length differs from Studio, four loops were skipped and printed fit is unknown. |
| [Group rotation](validation/everyday218/turns.blood) in Prepare, CLI and MCP with three pivots, adjustable AI preview, placement checks and one Undo. Two linked posts kept their separate settings. An 899-layer assembly matched the CLI after dragging the ring and applying. | Temporary selection and 90° Z increments. Add persistent locks and groups, other transforms and measured user feedback. |
| [Projected clearance](projected_gap.blood) and [automatic nesting](nest_pack.blood) for ordinary X1C plates. [Two large elbows](validation/everyday218/elbows.blood) fit with a 4 mm gap, matching native, CLI and MCP results. | Locked parts, support and skirt envelopes, denser layouts, explicit distinction between an exhausted search and a geometric impossibility |
| [Studio plate choice](studio_choice_panel.blood), linked copies and [geometry receipts](studio_plate.blood). [Optional arrangement](studio_refit.blood) opened three more local plate selections. Native, CLI and offline MCP agree on both public assemblies. | Broader import reports, Studio settings and modifier support |
| [Retained history](validation/history238/README.md), [linked replacements](validation/everyday218/history.blood), step summaries, recovery from the previous build and automatic release of unreachable geometry | Broader change descriptions, peak memory under pressure, migration to a future checkpoint format |
| [Background import](LIVE.md#follow-an-import) and [cancellation](import_worker_checks.blood) with checked output preserved through failure, cancel and retry | Sustained input latency, peak memory, startup and repeated close during import |
| [Opening measurements](bore_review.blood), [part navigation](opening_panel.blood) and [paged findings](LIVE.md#large-opening-reviews). The [24-part runner](validation/everyday218/openings.blood) checked 144 regions at five page offsets. All 74 findings matched a direct exhaustive scan. | Vertical round regions only, bounded at 4,096 probes. Verify printed fit and access for support removal. Track identities across source changes. |
| [Named AI proposals](LIVE.md#review-a-group-of-edits), [atomic groups](validation/everyday218/atomic.blood), [background analysis](group_worker.blood) and one-step reversal. On a mixed plate, Pause dismissed a proposal and preserved the checked move. | Edit a proposal in place, compare more than one option and exercise interruption on large projects. |
| [Named copies](object_name.blood), [staged plate comparison](verified_save.blood) and [two-rail replay](validation/everyday218/rails.blood). A native Mac save matched the CLI archive byte for byte. Reopening reproduced 10,706 moves, one isolated wall warning and the same selected extrusion. [Skirts](skirt_checks.blood) clear the bolt recesses. | External readers can share a mesh name across instances. Older projects cannot distinguish a custom filename from an automatic one. |
| [Mixed plate replacement](mixed_revision_checks.blood), [recovery of linked names](recovery_names_checks.blood) and [turning parts over](flip_part.blood). Flipping the rear rail cleared the wall warning for a measured estimate change of +54.8 s and +0.073 g. The 22,587-move result matched on reopen. | Validate real fit and bed contact. Wider assembly and source revision coverage, geometry mapping and interrupted saves are open. |
| [Multi-selection and constrained moves](selection_checks.blood), [group clearance](group_move_checks.blood) and a [clickable orientation cube](view_cube.blood) in both workspaces. [Rotation rings and scale grips](handle_editor_checks.blood) support local adjustments and visible AI proposals. | Persistent groups, locks, multi-part transforms, real mouse and trackpad walkthrough |
| [X1C setup](printer_setup.blood), independent plate choice, compatibility notes, [single-spool project colors](spool_colour.blood) and filament preview. The original rail kept its checked program after a SuperTack to Textured PEI round trip. | Explain the origin of inherited settings, compare entire presets, cover additional material profiles and verify changes with a user. |
| [Process search and direct entry](number_editor.blood), 19 numbers and eight choices in [Changed](changed_settings.blood), two reset references and [independent object inheritance](object_inheritance_checks.blood). An isolated coupon recovered its input and program after nine global changes and three changes to object overrides. | Region settings, profile compatibility and migration, advanced speed and support controls, everyday user walkthrough |
| [Mixed objects](validation/plate206/README.md), [object overrides](validation/process207/README.md), [face placement](validation/face213/README.md), [checked cuts and flips](validation/split217/README.md) | Round-trip whole workspaces, scoped edits, import transparency, more reliable nesting and complex-model recovery |
| [Layer handles](layer_slider_checks.blood), [direct layer, range, Z and move entry](preview_jump_checks.blood), [feature times](feature_time_checks.blood), [move inspection](validation/preview208/README.md), [height trials](validation/height212/README.md), [tip inspection](validation/tip214/WEDGE.md), [wall diagnosis](validation/island215/README.md) | Full deposited-geometry coverage, cross-project comparisons and proof on physical parts |
| [Coverage](validation/everyday218/README.md#measure-planned-first-layer-contact) estimates each part’s footprint, gaps, excess and disconnected patches. The native map and checked history show how compensation changes contact. | Quantify sampling error at tangencies, inspect every patch, compare dimensional fit and adhesion in physical trials. |
| [First-layer review](validation/everyday218/README.md#inspect-two-missing-contacts) detected two interior misses, then focused each wing on a three-part plate. Native Preview and live commands retain the L1 outline over L2. | Qualify adhesion paths and exposure of the first layer to exclusion zones. |
| [Preview review](review_queue.blood) links grouped findings to verified layers and moves. The [live ledge test](validation/everyday218/review.blood) matched CLI findings and rejected stale selections after editing and slicing again. | Individual spans, complete finding coverage and cross-session comparisons |
| [Five findings](review_settings.blood) link to Process. [Historical review](review_history.blood) compares the preceding checked step. The [native motion case](validation/everyday218/motion.blood) matched independent CLI programs, enabled both limits and verified reversal on undo. | Broader process controls, persistent comparisons and navigating from global settings to object overrides |
| [Public fixture checks](validation/everyday218/README.md) now include independent archive inspection for a 320-layer curved housing and a 180-layer ledge with support. | Explain the ledge's layer 161 wall warning and support distance misses. Verify backing and removal on hardware only after authorization. |
| [Checked project replay](project_check_checks.blood) and independent Studio comparisons. Four rail cases replayed exactly internally. All twelve Studio exports differed from us on layer 1. | Raw G-code viewer compatibility is open after a Studio 02.08.02.61 crash. General Studio byte parity is unproven. Hardware qualification has not started. |
| [Two-slot rehearsal](ams_rehearsal_checks.blood), [feature intent](intent.blood), [joint probes](joint_probe.blood), [tuning](tuning.blood) | Checked multicolor output and measured engineering improvements remain open. |
| [Blood evaluation](BLOOD.md) records 1,088 passing native tests in 47.78 s with local fixtures, a 7,096-move preflight and matching program hashes in the [24-part interruption runs](validation/everyday218/README.md). | Coverage without private data, sustained memory and UI behavior, reproducible workflow comparisons and a production recommendation |

## Next four changes

Start these together against one shared definition of the current document, plate, settings and revision. Test the first integration on a real editable plate in an isolated app session.

| Order | Work that can proceed in parallel | First merge test |
|---|---|---|
| 1 | Familiar Prepare and Preview workspaces (A10–A12) | Continue the [walkthrough](FAMILIARITY.md) with side-by-side mouse and trackpad comparisons. Check Split and Merge with familiar mouse selection and compare the saved object list in Studio. Repeat the [mixed revision](validation/everyday218/README.md#revise-one-part-of-a-mixed-plate) on a complex imported assembly with a linked mesh replacement. Check whether a Studio plate number and the tab position are easy to distinguish. Verify linked edits and undo across recovery. Compare bed contact and the same shaft and recess before committing an orientation change. |
| 2 | Project continuity (A4–A5) | Qualify offline project exchange with Studio while keeping reviewed G-code unchanged. Measure memory and responsiveness on large projects with deep undo. Keep the [Build 237 checkpoint](validation/history238/README.md) readable through the first schema migration. Exercise recovery after actual interruption on complex plates. Test the [save panel protections](desktop_files_checks.blood) with actual Mac overwrite, cancellation and locked files. The doubled-extension correction has passed a native save. |
| 3 | Background comparison and interruption (A2–A3) | Repeat the [large import and retry](validation/everyday218/imports.blood) under memory pressure. Repeat the [reference comparisons](validation/everyday218/reference.blood) and [angle checks](validation/everyday218/angles.blood) during window close and reopen. Test Pause mid-analysis on a complex named proposal. Keep the current plate, selection, history and last valid preview intact. Discard results if another document opens. |
| 4 | Repeated interruption and public coverage (A3, E1, K1, L1) | Investigate [intermittent native failures](BLOOD.md#intermittent-native-acceptance-failures) around the first coupon replay and ledge edit. Automate close and reopen mid-job, measure memory and input latency, and repeat the [public runner](validation/everyday218/README.md) under load. Empty profiles and an invalid rail now have distinct tested outcomes. |

Build 218 established [live document binding](LIVE.md#bind-a-command-to-the-intended-plate) and verified staged saves. [Build 219](BLOOD.md#build-219-background-slicing) added the slice worker, cooperative cancellation and a measured native interruption case. [Build 220](BLOOD.md#build-220-background-project-checks) extended this to project replay with matching CLI approval and printer program. A2 and A3 stay open until the other jobs and lifecycle tests pass. Follow with the import report, remaining review findings and the first full Gate 1 run. Address any data-loss or incorrect-output defect first.

## A · A Mac app that can own real work

- [x] **A1** Give each session, document, plate and content revision a stable identity. Separate camera/selection changes from changes that invalidate a slice. Demonstrate both cases. [Build 218 evidence](BLOOD.md#build-218-document-identity-and-save-integrity)
- [ ] **A2** Run slicing, comparison, checking and large imports on snapshots. Show the stage, elapsed time, progress where measurable and the inputs in use. Keep orbit, zoom and Pause available. [Build 235](trial_worker.blood) adds three kinds of comparison. [Build 237](import_worker.blood) covers file open, Studio member selection, add and replacement in an existing window. [Build 243](angle_worker.blood) covers nearby and wider angle screens and candidate checks. [Build 244](reference_worker.blood) covers reference files. Startup, snapshot latency and large-job interruption remain open.
- [ ] **A3** Cancel at safe boundaries. Discard stale completions, partial files and orphaned work. Run repeated cancel, retry, supersede, close and reopen sequences without losing the last usable result.
- [x] **A4** Save atomically with archive readback, overwrite confirmation, Save As and external-change detection. Simulate a full disk, denied write, interrupted replacement and corrupted file. [Build 218 file tests](verified_save_checks.blood) passed. [Build 225](BLOOD.md#build-225-local-recovery) verified Save As, overwrite and cancel in the Mac panel.
- [ ] **A5** Recover unsaved revisions after a crash. Offer restore, inspect or discard. Keep recovery local, bounded and separate from the saved file. [Linked assets and history](recovery_checks.blood) passed. Version 1 accepts compatible build numbers and declines unknown formats. Build 238 restores a [real Build 237 checkpoint](history_fixture_checks.blood) with both stacks. A real schema migration remains open.
- [ ] **A6** Support Finder open, drag and drop, recent projects, missing references and an empty plate. Open documents with spaces and non-ASCII names from a fresh account.
- [ ] **A7** Make the main operations discoverable with Mac menus, shortcuts, focus order, accessible names, readable units and errors beside fields. Test compact and Retina windows, keyboard-only use and high contrast.
- [ ] **A8** Match expected navigation with orbit, pan, zoom about the pointer, fit plate, fit selection, presets and reset. Test a mouse and trackpad, reverse scroll, picking through a bore and a drag canceled without moving a part.
- [ ] **A9** Keep history meaningful. Group continuous gestures, show before/after values and actor, preserve clean markers and reclaim unreachable meshes. [Build 238](mesh_history.blood) passed 100 replacements, branching, undo and recovery. Expand the summaries beyond one representative change and check remaining continuous gestures.

- [ ] **A10** Default to light mode and keep a distinctive visual style. Make Bambu Studio on the Mac the primary everyday UI reference, with OrcaSlicer and PrusaSlicer as cross-checks. Match Prepare and Preview tabs, Slice plate at top right, left Printer, Project Filaments, Global and Objects controls, then Quality, Strength, Speed, Support and Others. Keep active settings and modified values recognizable.
- [ ] **A11** Put placement tools above the bed. Match selection, manipulation, view orientation, shortcuts, camera controls, layer and move sliders, visibility, color choices, time and material results. Compare actual screen captures, mouse and trackpad flows at compact and wide sizes.
- [ ] **A12** Treat familiarity as a release gate for the everyday workflow. Open a real project, place and edit two objects, set wall loops, infill, supports and adhesion, slice, inspect one layer and one move, check, save and reopen. Record each control the user had to hunt for or relearn. Keep custom tools secondary and defer deliberate divergence until the user is comfortable.

## B · From CAD files to an organized project

- [ ] **B1** Show an import report for STL, OBJ and 3MF with units, scale, transforms, object instances, plate membership, materials and unsupported attributes. Confirm destructive flattening. Reject invalid archives without touching the document.
- [ ] **B2** Read a Studio project with several plates and linked instances. List what was preserved, converted or skipped for modifiers, painted regions, custom settings and unsupported meshes. No silent fallback to defaults. [Build 241](README.md#open-one-studio-plate) covers geometry for one selected single-material plate with explicit XY and Z-turn options during import. [Build 252](README.md#open-all-studio-plates) opens all supported plates, shows placement and slot conversion and rejects unsupported geometry. Per-attribute diagnostics and an inventory of ignored settings remain open.
- [x] **B3** Save an editable, versioned multi-plate workspace. Add, duplicate, rename, reorder and move between plates. Changing plate B must preserve the geometry, settings and checked identity of A. [Build 248](README.md#work-with-several-plates) covers the single-spool X1C scope. [Build 249](README.md#transfer-parts-between-plates) adds movement of selected objects between existing plates.
- [ ] **B4** Extend [temporary multiselect](group_turn_ui.blood) with named groups, lock, hide, exclude from print and independent copies. Make visibility and participation unambiguous in Preview. Align two selected parts around a locked third part in one undo step.
- [ ] **B5** Complete numeric and direct manipulation with common pivots, snapping, mirror, drop to bed, independent dimensions with a scale warning, arbitrary rotations and measurement of distances, angles and openings.
- [ ] **B6** Reload a changed CAD export or replace linked copies. Show a geometry difference, retain valid placements and overrides, and ask for review of any displaced feature references before slicing.
- [ ] **B7** Diagnose open edges, flipped normals, zero-area triangles, nonmanifold vertices, crossings, nested shells and disconnected bodies. Highlight witness faces. Provide reversible, bounded repairs with before/after volume and hole checks.
- [x] **B8** Split disconnected shells into editable objects or parts and combine parts with preserved relative transforms. Check assembly alignment after save, reopen and undo. [Build 251](https://github.com/brentyates/engineering-slicer/commit/58ff74b2347592138c691e5fdac644e1209547e5) covers independent bed-level objects on a standard single-spool X1C plate. The two posts retain their 60 mm separation through both operations and reopening. Undo restores the original shared source.
- [ ] **B9** Nest actual footprints around locked parts with rotation options, minimum gaps, skirts, brims, supports and machine exclusions. Pack an interlocking L pair missed by rectangular bounds and explain a genuinely impossible placement. [Build 240](nest_pack_checks.blood) covers the L pair with Auto or no brim, no skirt and no supports. The search has work limits.
- [ ] **B10** Spread overflow onto additional plates by material, quantity and user priority. Preserve locked groups, identify leftovers and reproduce the arrangement from a saved plan.

## C · Ordinary slicing, preview and review

- [ ] **C1** Put printer, nozzle, bed, material and process together with the source of every setting. Show incompatible combinations before slicing. Reproduce the 0.20 mm default from a clean install.
- [ ] **C2** Add searchable, named, portable process profiles with compare, reset and migration. Distinguish plate, object, region and inherited values. A changed preset must leave an existing saved job reproducible.
- [ ] **C3** Expose common quality, strength, speed, cooling, travel, adhesion and support decisions with units and valid ranges. Every control must change a measured result on a fixture or explain why it has no effect.
- [ ] **C4** Complete top and bottom shell thickness, wall order, infill angle, patterns, overlap, seam preference, thin-wall and gap handling. Test narrow ribs, top closure, slot width and surface continuity against declared dimensions.
- [ ] **C5** Handle holes, nested islands, near-coincident contours and small terminal layers deterministically. Measure uncovered and overfilled regions from swept beads. Recover within tolerance or locate the failure and hold the affected job. [Build 242](validation/tip214/WEDGE.md) compares alternative orientations and keeps unresolved wall clearances held.
- [ ] **C6** Review travel, retraction, wipe, crossing, arc fitting, cooling, minimum layer time and volumetric flow by feature. Show the limiting move and the consequence of an approved adjustment.
- [ ] **C7** Finish ordinary support controls with placement scope, threshold, interface, release gap, XY clearance, build-plate-only mode and local blockers/enforcers. Keep a bracket bore clear and support the ledge above it.
- [ ] **C8** Let the user mark seam preferences, local process regions and layer ranges on the model. Carry markings through rigid transforms. Invalidate misplaced markings on geometry change and show the first affected path.
- [ ] **C9** Extend [first-layer inspection](island_review.blood) with patch-by-patch navigation, brim and support coverage, exclusion-zone measurements and an explanation of weak contact. Compare compensated and uncompensated measurements with physical results.
- [ ] **C10** Show paths by role, object, filament, speed, flow, width, height, cooling and time with numeric legends. Inspect exact extrusion, travel, seam and retraction events using mouse, sliders and keys. Reconcile counts to emitted G-code.
- [ ] **C11** Merge all findings into one queue with severity, source, part, feature, layer, move, measured value and limit. Jump from each finding to its geometry. Keep unknown, warning and blocked states distinct. Old results must remain visibly historical.
- [ ] **C12** Compare a baseline and a proposed change at the same world location and Z. Show time, mass, support, purge, first differing path, opening and contact deltas. Refuse misleading overlays when placements differ.
- [ ] **C13** Break estimates down by plate, part, feature, startup, purge and finish. Track estimation error against measured jobs and expose the assumptions used for cost.
- [ ] **C14** Open a sliced archive independently of its editable source. Inspect what was actually saved. Recover a reproducible review record with project, profile, warnings, G-code identity and verification result.

## D · Native shared control for people and agents

- [x] **D1** Discover active sessions and capabilities. Require the intended session, document and fresh revision for edits. Reject replay to another window even when numeric revisions match. [Build 218 single-window scope](BLOOD.md#build-218-document-identity-and-save-integrity)
- [ ] **D2** Use one typed command model for native actions, CLI and MCP. Report available operations, parameter domains, units, reasons for disabled actions, result types and version. Test examples against the actual parser.
- [ ] **D3** Ground references in persistent IDs for components, instances, faces, openings, plate regions and deposits. Support selecting by click or by agent. Flag ambiguous or obsolete IDs after replacement.
- [ ] **D4** Let the agent propose a named set of edits with a preview, geometry and setting differences, warnings and cost. The user can inspect, revise, accept or decline while keeping the original intact. [Build 234](group_preview_checks.blood) supports review, acceptance and dismissal. Revisions require a new proposal.
- [x] **D5** Add an atomic batch option alongside existing stepwise batches. A failed final placement must leave zero edits in atomic mode. A successful batch is visible and reversible with one Undo. Report which step failed and why. [Build 234](validation/everyday218/atomic.blood) rejected placement eight, committed seven valid edits as one revision and restored the original program in one Undo and a fresh slice.
- [ ] **D6** Show live progress, selected objects, view changes and actor history. Pause must stop subsequent edits and pending commits. Test a human edit, unfinished text input, crash, reconnect and cancellation during a proposal.
- [ ] **D7** Keep read-only inspection, proposed edits, applied changes and saved artifacts distinct. Preserve the user's control of saving and export in the live window. Restrict headless file access to its declared workspace and reject path escapes.
- [ ] **D8** Replay a task from a saved input, versioned settings and command log. Reproduce the selected program through native, CLI and MCP runs. Publish the first divergent state for failures.
- [ ] **D9** Demonstrate three complete requests with visible evidence. Fit six copies while leaving two locked, recover a blocked hole without changing another part, and reduce time under a specified material limit. Include an infeasible request that reports why it cannot succeed.

## E · Trust the actual printer artifact

- [ ] **E1** Define a versioned support matrix for machine, template set, nozzle, plate, polymer, wall mode, layer schedule and experiment state. Exercise every supported row and representative rejected combinations through all interfaces.
- [ ] **E2** Resolve and fingerprint local machine resources. Report missing or changed profiles and show the exact effect of a profile upgrade. Never silently swap a machine template or distribute local profiles.
- [ ] **E3** Independently decode startup, leveling, priming, layer transitions, progress, timelapse, end and parking stages. Mutate each stage in a fixture and reject missing, reordered or incompatible commands.
- [ ] **E4** Audit deposited and travel coordinates, arc extrema, tool envelopes, exclusions, layer heights, extrusion modes, flow, wipe and feed transitions against the selected setup. Check boundary values immediately inside and outside each limit.
- [ ] **E5** Verify the editable project, saved machine archive and extracted G-code independently. Detect stale settings, incorrect plate selection, altered metadata, wrong hashes, truncated archives, incomplete slices and missing layers.
- [ ] **E6** Provide explicit outcomes for unsupported, failed, incomplete, warning and checked states. Require a new check after any relevant change. No edit, CLI switch or automated action may silently turn a failed check into a pass.
- [ ] **E7** Pin Studio build, profiles, input, placement, process and reference hashes independently. For each comparison case collect at least three independent Studio exports. Keep repeat variability, first byte, first motion difference, section and path metrics separately.
- [ ] **E8** Grow the exact comparison set through named milestones for a coupon, stepped part, bored rail, mixed plate, supported ledge and color job. Track exact matches over total attempted by case and version. Preserve mismatches and explain known divergences. Only identical complete programs earn the full byte-match label.
- [ ] **E9** Keep experiments opt-in and separately identified in the UI, schema, project, report and output policy. Turning them off restores the ordinary control digest. No reference program or cached Studio path may stand in for a Blood slice.

## F · Physical single-spool evidence

**No physical print is authorized by this roadmap.** Never initiate a print without explicit authorization. Keep the operator in charge of printer preparation, job selection, start and stop. Continue with offline work whenever physical evidence is pending.

- [ ] **F1** Prepare a per-job record with exact artifact identity, printer and firmware, nozzle, plate, spool, settings, operator, environment, review findings, measurement method and planned acceptance limits. Confirm the intended job before any physical attempt.
- [ ] **F2** Qualify the offline file handoff and on-device identification. Confirm the intended plate, material, image and job are recognizable. Document rejection and recovery without automatic upload, retry or start.
- [ ] **F3** Start with a first-layer/contact coupon and an ordinary dimensional part. Then evaluate the rail, mixed plate, supported bracket and a tall complex part. Log each attempt, including cancellations and failures.
- [ ] **F4** Use matched Studio controls from the same geometry and setup. Measure outside dimensions, holes, slots, first-layer spread, surface defects, bridge sag, support removal, mass and elapsed time. Record tool resolution and avoid inferring a fit from a screen measurement.
- [ ] **F5** Set tolerances from the intended mating parts before the run. For a qualification claim, aim for three consecutive passing repeats per named critical case. Retain all attempts and report spread, anomalies and changes to the setup.
- [ ] **F6** Demonstrate an assembly that fits its mate and a functional part that completes a predefined bench task. Publish a bounded qualification statement for the tested configuration and list every untested condition.

## G · Multicolor on the X1C

- [ ] **G1** Begin with two slots of compatible PLA. Preserve slot assignments, colors, object membership and directed purge amounts through edit, reorder, duplicate, save and reopen. Reject a missing or conflicting mapping.
- [ ] **G2** Support color by object, part and layer, then region painting with fill, erase, isolation and undo. Reopen a two-color badge and an assembly without losing the region boundary.
- [ ] **G3** Determine the tool required for every deposition. Verify initial tool, same-layer changes, empty layers, asymmetric swaps, last-use masks, return paths and terminal state independently from the planner.
- [ ] **G4** Show a swap timeline and model, tower, purge and waste amounts separately. Let the user compare schedules while preserving the color of every intended path.
- [ ] **G5** Plan tower placement, foundation, walls, fill and transition clearance. Test a tight plate, a tall thin tower, one late swap and a layout where no valid tower fits. Keep the last case held.
- [ ] **G6** Extend the existing [offline rehearsal](ams_rehearsal.blood) to independently checked full-cycle programs and archive replay with negative fixtures for missing changes, wrong tool, bad purge and tower collisions. Keep ordinary checked export restricted until this evidence exists.
- [ ] **G7** Under separate authorization, evaluate two real colors with high contrast. Record contamination, boundaries, transition reliability, adhesion, tower stability, waste and time against preregistered limits and Studio controls. Publish the supported combinations.
- [ ] **G8** Extend the qualified two-slot workflow to three and four slots as a follow-on. Treat dissimilar polymers and additional AMS units as separate compatibility studies.

## H · Engineering intent and geometry

- [ ] **H1** Let a user select a bore, slot, rib, seal, boss, mating face or keep-out and state what matters in mm. Store the design reference, lower/upper bounds and measurement direction in model coordinates.
- [ ] **H2** Detect likely engineering features, show confidence and let the user correct the interpretation. A stepped fastener passage must distinguish shaft, seat, through-hole and counterbore depth. Include an intentionally ambiguous negative case.
- [ ] **H3** Measure the path envelope through the entire feature. Check tightest section, coaxiality, minimum web, local shell thickness, vertical and transverse openings and slot clearance. Expose the layer and stroke causing the limit.
- [ ] **H4** Test fit between two printed components or a printed part and a measured shaft. Include tolerance ranges on both sides, assembly direction and insertion interference. Require a physical fit ladder before applying empirical compensation.
- [ ] **H5** Extend the horizontal cutter to arbitrary planes and selectable components. Preserve disconnected material deliberately, verify cap area, volume, watertightness and bore continuity, and reject degenerate cuts without changing the source.
- [ ] **H6** Design mating pins, keyed joints and fastener layouts for split parts with explicit gap, web and edge limits. Check collisions and assembly order. Save as editable parts and test a small fit coupon before claiming fit.
- [ ] **H7** Attach service load direction, contact faces and no-cut zones to a part. Show where an orientation puts load across layers. Label geometric proxies, numerical predictions and measured loads separately.

## I · Path strategies worth printing

Each experiment needs an ordinary control, an explicit constraint, predicted change, failure example, visualized path difference, reversible application and an independently decoded result. Measure the claimed benefit under comparable material, time and setup conditions. Record adverse effects and negative findings.

- [ ] **I1** **Fastener passages.** Route continuous perimeter loops around a narrow bore and reinforce a counterbore locally. Preserve clearance while reducing unnecessary material outside the joint. Compare local reinforcement to globally adding walls.
- [ ] **I2** **Load paths.** Carry continuous strands between named bosses, avoid a seam at a high-load corner and reinforce a pull direction. Test a bracket in two load directions against ordinary infill at matched mass. Measure failure load and failure location.
- [ ] **I3** **Tolerance-aware deposition.** Apply bounded local offsets or intentionally leave drilling stock from measured calibration data. Compare fit and overfill on vertical, horizontal and oblique openings. Hold conflicting minimum-web constraints.
- [ ] **I4** **Unsupported roofs.** Choose bridge direction and anchors from actual deposited backing. Compare controlled sacrificial membranes, open passages and conventional support on the same stepped hole. Verify that the intended tool still passes after cleanup.
- [ ] **I5** **Removable support.** Route support to accessible release points. Test a bent channel, concealed cavity and impossible extraction. Show the removal direction and clearance, then measure removal effort and damage.
- [ ] **I6** **Adaptive detail.** Vary height, width and local density around curved seats, thin walls and tips while preserving shared layer transitions. Quantify missing and excess volume, minimum printable strokes, cycle overhead and surface error.
- [ ] **I7** **Joint construction.** Compare a single awkward orientation to aligned split pieces with fasteners. Include assembly effort and lost strength, then select the better option under explicit constraints.
- [ ] **I8** Promote at least two successful strategies to repeatable workflows on different functional parts. Repeat one result on an unseen part. Leave strategies without measured benefit clearly experimental.

## J · An optimizer an engineer can challenge

- [ ] **J1** Accept typed constraints for fit, protected geometry, acceptable orientation, support access, time, mass, spool availability and cost. Confirm any interpretation of natural language before modifying the plate.
- [ ] **J2** Establish the ordinary baseline, then search orientation, placement, process, support and optional local strategies. Make allowed transformations explicit. Splitting a model or removing material requires a deliberate choice.
- [ ] **J3** Separate quick screening, full slicing, independent replay and physical results. List why each excluded candidate failed. A fast estimate cannot enable export.
- [ ] **J4** Present a short set of trade-offs with cost, time, mass, fit margin, support access, waste and uncertainty. Explain why one option wins for this request and how a changed constraint would alter the choice.
- [ ] **J5** Save the search configuration, input fingerprints, trial budget, seed when used, worker count, candidate results and winning program digest. Support stopping, resuming and replaying the same study without stale results.
- [ ] **J6** Implement native review, headless CLI and MCP runs for the same study. Choose a candidate, preview its actual toolpaths, commit it in one undo step and reproduce the digest. Refuse an infeasible budget with the nearest alternatives identified.
- [ ] **J7** Benchmark against the ordinary profile, a manual Studio workflow and a transparent simple search at equal evaluation budget. Seek at least a 15% measured improvement in one chosen objective on two held-out parts without violating fit or quality limits. Publish failures too.

## K · A high-performance Blood engine

These are initial engineering targets for a recorded reference Mac. Establish the baseline before tuning. Keep raw observations even when the target changes. Avoid extrapolating speedups from microbenchmarks or agent counts.

- [ ] **K1** Version a public performance set with a small rail, 44 repeated parts, a dense mixed plate, a supported cavity, an 800-layer model and a complex curved shell. Generate redistributable surrogates in Blood where private files were used.
- [ ] **K2** Extend [benchmarking](benchmark.blood) across import, repair, sectioning, contours, infill, support, planning, emission, archive, reload, independent verification and viewport upload. Record median, p95, worst case, CPU time, peak resident memory and retained geometry.
- [ ] **K3** Run 25 timed warm samples and separate fresh-process trials at 1, 4 and 8 workers where available. Pin machine, OS, power conditions, compiler, build, settings and inputs. Separate serial archive determinism from G-code byte determinism.
- [ ] **K4** Target p95 input feedback under 100 ms, a 95th-percentile viewport frame under 33 ms on the agreed interactive set and cancellation acknowledged within 250 ms. Measure during a long slice and a live agent command.
- [ ] **K5** Target median ordinary rail slice and verification under 0.5 s and mixed-plate review under 5 s on the reference Mac. Publish results for complex jobs even if slower. Investigate a repeatable p95 regression above 10%.
- [ ] **K6** Cache reusable mesh indices, sections and local paths by dependency. Aim for a 3× median improvement for a wall edit on a 44-copy plate. Compare every cached run to a fresh slice after pose, support, profile, recipe and model changes.
- [ ] **K7** Profile memory before optimizing. Bound preview storage, retained histories and cache size. Run a two-hour session alternating open, edit, slice, cancel and undo. Report high-water marks and check for growth after warm-up.
- [ ] **K8** Optimize measured bottlenecks with deterministic scheduling, geometry indexing, allocation reuse and suitable Blood parallel primitives. Evaluate acceleration only with a portable correctness reference and a reproducible benefit.
- [ ] **K9** Compare end-to-end timings with Studio using the same placement and a declared equivalent workload. Separate startup, GUI, calculations and writing files. Publish output differences alongside speed.

## L · Blood evaluation and open-source release

- [ ] **L1** Build a public test runner with named fixture coverage. Report executed, passed, failed, skipped and unavailable separately, including tests whose prerequisites would currently cause early returns. Keep private extensions and local templates optional and clearly reported.
- [ ] **L2** Exercise clean checkout, frozen dependency fetch, native tests, packaging and first launch in a clean Mac environment. Verify the app can find its resources outside the repository. Publish release scope, source revision, signing status, checksums and rollback instructions.
- [ ] **L3** Keep the product, UI, CLI, MCP, tests and validation logic in Blood. Document platform bindings, dependency boundaries and toolchain workarounds. Keep compiler upgrades on a separate comparison run until outputs are explained.
- [ ] **L4** Measure clean and incremental builds, focused tests, full native runs and diagnosis time. Compare at least three matched changes across UI, geometry and validation. Record agent time, human decisions, merge conflicts, review effort, regressions and rework.
- [ ] **L5** Evaluate language ergonomics, compiler diagnostics, numerical reliability, concurrency, native UI integration, profiling, debugging, package management and maintainability. Include minimal reproductions of compiler or library issues and the cost of workarounds.
- [ ] **L6** Compare serial and parallel development using elapsed time to a reviewed passing change, total compute and escaped defects. Report sample size and uncertainty. Do not claim a project-wide multiplier from concurrent tasks.
- [ ] **L7** Maintain AGPL-3.0-only source, license notices, upstream provenance, redistributable fixtures, contribution instructions and release notes. Check staged files for private content, machine profiles, personal paths, printer output and credentials.
- [ ] **L8** Have another developer reproduce the key benchmarks and ordinary demo from the public repo without private models. Publish what required manual intervention and what failed.
- [ ] **L9** Deliver a Blood decision report with a supported, conditional or unsuitable verdict for each subsystem. Tie every conclusion to a benchmark, defect, implementation example or independent reproduction. Include costs and unresolved risks.

## Acceptance corpus

| Case | Exercise | Evidence required |
|---|---|---|
| Coupon and step | Default process, first layer, 60% and 70% scaled shelves, part replacement | Setup report, cap integrity, reopened identity and measured dimensions |
| Three-hole rail | Linked copies, per-part settings, 3.8 mm split, compare four poses, undo | Open passages, 3.8 and 4.2 mm pieces, placement, isolated-wall lengths and digest |
| Wedge, shoulder and narrow slots | Vanishing tip, thin walls and bore interference | Correct held state or bounded recovery, exact affected layer and no silent shortening |
| Mixed plate | Rail, post and coupon with fixed brims and skirts | Clearance, unchanged locked peers, per-part costs and checked replay |
| Ledge and enclosed duct | Shared bridge layer, trapped support and access | Nominal wall height restored, actual backing and physical removal evidence |
| Functional bracket and idler | Loaded bolt holes, mating axle and orientation trade-off | Fit ladder, mass, measured task and failure mode against controls |
| Curved housing and dense plate | Many layers, seams, overhangs and repeated components | Responsiveness, peak memory, cancellation, reopen and deterministic replay |
| Two-color badge and assembly | Within-layer changes and by-object color | Tool timeline, tower, purge, clearance, contamination and completed job |
| Disallowed input | Corrupt archives, bad profiles, stale command, impossible layout, unsafe or incomplete motion | Specific refusal, unchanged document, no checked artifact |

Some fixtures are still to be built. Keep a public, redistributable surrogate for each case. Personal functional models may provide additional evidence locally. Never publish them without authorization.

## How to use this list

1. Pick the earliest unmet gate. Identify a specific failing case and the stable IDs it exercises. Work in parallel on independent areas and share one document and result contract.
2. Test the changed behavior and a rejection case while developing. Integrate once, run the combined suite, exercise the real window and repeat affected reference comparisons. Investigate changed hashes before accepting them.
3. Check an item only with a linked commit, reproducible procedure, scope and result. For hardware claims include the authorized trial record. Record partial progress and counterexamples without checking the box.
4. Update the current milestone and next four changes after each integrated batch. Keep failed investigations in [BLOOD.md](BLOOD.md) and preserve superseded evidence in version control.
5. For 1.0 require the gate demonstrations above. Additional slot counts beyond two, non-PLA material families, direct network printer control, STEP/B-rep import, nonplanar motion and support for other machines are follow-on work. Record any scope change explicitly.
