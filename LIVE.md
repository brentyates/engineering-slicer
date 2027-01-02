# Work in the open Engineering Slicer window

Open `build/Engineering Slicer.app` from the local checkout. A single native Blood window owns the document. AI and manual commands share settings, undo, the camera, the selected layer and the review result. Each successful action updates the view. Mouse gestures change the revision without filling the activity list. Fresh slices and project checks run in a background worker. The footer shows the job, input step, stage and elapsed time. Layer height, process and six-axis comparisons use the same background job slot. Open, Add and Replace in an existing window also run in the background. Combined edits with rechecks and some comparisons still run on the window thread.

Read `dirty` to check for unsaved edits. The status field `save_in_place` indicates that the person at the Mac has chosen a destination and saved successfully in this document session. It does not disclose the path. Save checks the file again before replacing it. A first save, a change of file format or a conflict can require the file panel. Only the person at the window can save, choose Save As, save an individual plate or discard on close. The `unsaved_prompt` field reports `new-project`, `open`, `experiment`, `recent`, `finder` or `close` while the window is waiting for a decision. Otherwise it is empty. The selected file stays private. Wait for the user to decide and inspect the target and revision again before editing.

**Pause AI** immediately retires queued and running AI jobs in the window, including replies waiting for the next poll. Resume allows new requests. It cannot revive an earlier job. A retired job reports `superseded` unless cancellation is already in progress. The worker may still need time to reach a stop point. Manual jobs continue. Inspect again after Resume and use the latest target and revision for a fresh request.

While `unsaved_prompt` is `close`, treat a queued or running `slice_job` as awaiting a local decision. Progress can stay unchanged even if computation finishes. Canceling the prompt lets the window check the result against the current input. Pause cancels held AI work even if the user resumes access before dismissing the prompt. After a disconnect, inspect the new target before sending any command.

[Case 95](validation/everyday218/save_permissions.blood) submits ten local save or discard actions to a private test session and verifies the file, unsaved changes and Undo history remain intact.

For STL and OBJ jobs, check `slice_job.phase` after the worker runs. A value of `review` means the person at the Mac must choose units or approve combining geometry. The original plate is still active. Read `slice_job.files` for basenames, digests, units, sizes and attribute counts. During review, sizes use the initial millimeter assumption. After import, sizes use the chosen conversion. For a linked selection, `reload.units` and `reload.receipt` retain the conversion and report while the link is present. No directory or material library paths appear in those records.

During an OBJ review, each entry in `slice_job.files` reports `partition` (`combined`, `objects` or `groups`), `object_parts`, `group_parts` and `ambiguous_groups`. These counts describe sections with faces. Group counting stops at 65 or an ambiguous membership. Read the updated objects after the worker commits. Component meshes have separate source identities and no Reload path. Only the person at the window can set `import-parts` or `import-layout`. For a separated OBJ, `keep_layout` on the file row records an explicit request to retain XY spacing on a shared base. A failed layout leaves the plate and undo stack unchanged. Switching back to one object clears the request. Offline `obj_layout` takes `keep` or `arrange` with `obj_parts`. See [Keep an OBJ layout](README.md#keep-an-obj-layout). Offline `obj_parts` applies to the primary model, before plate actions. See [the clamp example](README.md#import-separate-obj-objects).

For a revised STL or OBJ, watch for `review` before the normal replacement comparison. A nonmillimeter source or detected loss requires a local decision. A scripted replacement of an ordinary millimeter mesh keeps the millimeter default even for a small part. Check `replacement.units` alongside the proposed dimensions and affected copies. Only the person at the Mac can select a relink file, confirm a suggested unit, or change the local **Revision units** preference. Reload retains the linked conversion.

Offline tools that import raw meshes accept an explicit `model_units` string and, when adding files, an ordered `add_units` array. See [source unit options](README.md#set-source-units-in-scripts). These fields belong to offline job inputs. A live request cannot supply unit approval.

Wait for a decision and inspect again. A confirmed import can return to `queued` with the same job ID. Check the new target after Open. A canceled import leaves the old target in place. [Case 96](validation/everyday218/import_units.blood) verifies that five attempted live decisions leave an edited plate and the import prompt unchanged.

A new empty project reports `parts: 0`, `selected: 0`, an empty selection and no part name. Set global process values first, then use `add-start` with an absolute mesh path or `add-many-start` with a JSON array of paths. The first batch is one undoable action on the same target. Use `open-start` to replace the document. Only the person at the Mac can start a New project. Always inspect again after the target changes.

The [acceptance runner](validation/everyday218/README.md#native-review-and-interruption) uses temporary homes for `--headless`. It requires `headless: true` from the child before live edits. Normal windows report false. The same revision and target checks apply.

When `file_picker` is true, the person at the Mac is choosing a recent file or reviewing a Finder selection. Status and inspection remain available while live access is enabled. Wait for the picker to close and inspect the target and revision again before editing. The list, search and pasted paths stay outside live responses. A successful replacement changes the target. Use the existing file actions for explicit paths.

From the checkout, inspect the current document first.

```sh
build/engineering-slicer live status
build/engineering-slicer live inspect
build/engineering-slicer live find orientation
```

## Respect the feature guide and Device

Search the same labels as **⌘F** with `feature-search`. Read status first and verify the document. For example, run the following with its current revision and target.

```sh
build/engineering-slicer live feature-search "wall loops" "$revision" "$target"
build/engineering-slicer live feature-search "multiply" "$revision" "$target"
```

With `slicer_live`, send the same action, the search text in `value` and both identifiers. Use a nonblank query up to 96 UTF-8 bytes. The result includes `target`, `revision` and a ranked `results` array. Each match gives the desktop `area`, `name`, `detail`, coverage `status`, local `button` label and any `blocked` reason. A supported tool can still require an unlocked object or Prepare mode. A missing feature has no button. An empty array means there was no guide match.

The lookup leaves the local search, selection and plate unchanged. For actions and argument syntax, use `slicer_find_commands` or `live find`. When `state.feature_guide` is true, status, inspect and feature search remain available. Wait for the user to return to the workspace and read the target and revision again. Saving a checked archive and verifying a transferred copy are local window actions. The live interface cannot send a job or change printer settings.

The active project's `handoff` record in live inspect shows the archive identity and hashes checked during project replay. An open Device file is local to the person using the window. Its path, name and pixels are excluded from live inspection. To check an archive independently, call offline MCP `inspect` with `{"model":"plate.gcode.3mf","handoff":true}` under the authorized root. Read `handoff.checked` and `x1c_audit.program_sha256`. This operation does not confer an export approval.

For the same data as **Device → Preview paths**, include `"archive_layer":2` and optionally `"archive_move":11` in that offline request. Read `archive_preview` for layer Z, counts, total motions, selected move, G-code line, label ID and deposition feature. Moves include travel, retract, wipe, prime, lift and deposit in file order. Layers and moves start at one. Only use endpoints for drawing when `motion.known` is true. The offline call reads the named file afresh. Compare the program hash before stepping between requests. It does not steer the open window.

## Recover a saved printed plate

Use the offline MCP tool `recover_project` with `{"model":"plate.gcode.3mf"}` under the approved root. This first call is read-only. Review `plate`, `embedded_project_exact`, `review.findings`, `export_note`, `program_sha256` and `archive_sha256`. The result tracks the current replay of the printed objects. Excluded objects, other plates, edit locks and history cannot be reconstructed. A matching program does not establish authorship or physical fit.

When a new editable copy is requested, call the same tool with the reviewed archive digest as `expect_archive_sha256` and a new relative `output` ending in `.3mf`. A changed archive or existing destination fails. Verify `saved` and the project digest. This operation never changes the live document. Use the usual Open and Check project workflow for later edits.

## Respect an open object menu

Status reports `context_menu` as `object`, `selection`, `plate` or an empty string. Right-clicking another part can change the selection. While a menu is open, only status and inspection are available to live clients. Read the current target, revision and selected parts again after it closes.

To separate a linked copy, select it and check `objects[].source_instances` in the corresponding inspection page. Send `make-independent` with its number. The equivalent offline `plate_actions` sequence is `[{"action":"select","value":"2"},{"action":"make-independent","value":"2"}]`. The operation rejects an unlinked mesh, a mismatched number or a multiselection. The session reload link still points to the same file until another replacement is applied.

## Inspect a layer interval

After slicing, send `layer-view` with `range=5,10` and the latest target and revision. Status includes `layer_floor`, `layer` and `layer_single`. Both endpoints are positive, one-based integers. A range with equal endpoints keeps both handles available. Only `single` locks them together. Set `deposit` to a move number. Changing just the lower bound retains this marker. A different top layer clears it. During a user drag, read status and wait until the gesture ends before editing. Refresh the revision.

The user can jump to a layer or interval with G, a height with Z or a move with M. Status reports `jump_mode` as `layer`, `z` or `move` while that field is open. Typed text is private to the window. Status and inspection remain available. Wait until `jump_mode` is empty, then read the current target, revision and selection before editing. The equivalent live commands are `layer`, `layer-view` with `range=110,290` or `z=43.1`, and `deposit`.

For **Time & PLA** check `usage.available` in live inspection. Read `usage.objects` by original one-based part number, plus `usage.shared` once. `usage.total` covers the full machine estimate regardless of visibility. `preparation_seconds`, `finishing_seconds` and `wait_seconds` describe shared work. Object times include travel inside the labeled interval. Deposits count object moves. Machine calibration contributes mass separately. [See the accounting rules](README.md#estimate-time-and-pla-by-object).

With the current Preview target and revision, `{"action":"material-price","value":"27.50"}` reveals the panel and updates the price for this window. Read `material_cost` in a fresh inspection. Pass `clear` to remove it. This leaves undo, the project and checked program intact. In offline MCP use the numeric argument `price_per_kg` on `estimate` and read `stats.material_cost`. No price is assumed.

Inspection includes `feature_seconds` for the entire estimated X1C program. Each row has a feature name, unrounded seconds and grams. An empty array means no breakdown is available. Compare with `stats.feature_seconds` from the CLI estimate. These timings do not measure hardware performance.

The offline `viewer_copy` tool verifies a raw machine program against the saved archive. Inspect it as text only. Bambu Studio 02.08.02.61 quit while opening a verified test copy on macOS.

## Check local templates

Use the live `preflight` action with the current target and revision. Inspect page 1 and read `last_preflight` on the active plate. A null value means there is no retained check. Run the action again after changing the Studio installation. The standalone CLI and MCP `preflight` run a fresh check in their own environment.

Read `passed` for the whole coupon, `resources.single_spool` for the four required templates and `resources.ams_change` for the optional common filament change routine. In `resources.templates`, each entry identifies its role, file basename, field, required flag, status and expected and observed SHA-256. The observed digest stays empty without usable text. A changed digest blocks the corresponding template. Neither a match nor a coupon pass authorizes a print.

## Inspect a project check

After the check completes, read `review_status`, `review_count` and `review_focus` in status. The current review can be `unchecked`, `blocked`, `unknown`, `warning` or `clear`. Use `checked_export_available` for the offline export decision. Never infer permission to export from the status or the absence of warnings.

Inspection, CLI `check-project` and headless MCP `check_project` return `review.findings`. Each entry gives its ID, source, severity, feature, description, count and available measurements. The layer, part and deposit are one-based. Zero indicates that the check did not establish that location. A missing limit is distinct from a zero threshold.

A rejected X1C model move returns `stage="motion"` and `nozzle_block` with the command, kind, layer, number of prior deposits on that layer (`after`), edge, signed margin in mm and conservative corner flag. CLI exits 1 with JSON. MCP sets `isError` and retains the report in `structuredContent`. The matching workspace row carries the finding in `issues`. Keep export held.

For the current Preview, send `review-focus` with value `nozzle-nearest` from the blocked finding. Confirm `state.review_focus`, `nozzle_focus="nearest"` and `nozzle_paths.blocked`. Inspect `nozzle_paths.nearest` for the XY path. A zero finding deposit leaves the playback cursor unset. After a placement change, slice and check again.

For a `walls` finding, send `review-focus` with value `walls`. Read `walls.opening_step` in live inspection or `check-project`. A non-null value identifies a wider opening below the longest isolated span. Match `walls.part` and `opening_step.axis` to the bore zones. The fields `below_mm` and `above_mm` are minimum clear diameters over those two runs. A null value leaves the cause unresolved. The checked trace stays in the desktop scene. Focusing preserves approval and history. Flipping one or more parts changes the document and requires a fresh slice and check.

For a missing final section, search for `missing tip` or use `{"action":"set","value":"thin-tips=on"}` in Prepare on a [supported plate](README.md#check-a-missing-tip-without-rotating-the-part). Slice and check again. Read `thin_tips` in inspection or a full project check. Require `verified`, nonzero `lines` and equal `checked_lines` before reporting recovered strokes. Review `min_coverage` as a fraction, `max_gap_mm` and `uncovered_mm2`. `review-focus thin-tips` selects the first verified deposit with its backing layer. `review-setting thin-tips` opens Quality. Undo or set `thin-tips=off` to return to ordinary walls.

Read `wall_checks.swept` separately. These are layer numbers for swept boundary repairs, including those made without thin tips. `review-focus swept-wall` selects the first layer. Check `wall_checks.unresolved` even on a narrow tip hold. A warning on a verified program is still a request for human inspection.

For an outer inset recovered after a partial or empty boundary walk, read `wall_checks.restored` on the full check. Entries give the one-based part and layer, nominal width, minimum centerline clearance from the source boundary in mm and vertex count before seam placement. Review groups these by part and focuses the tightest layer. Pass the returned ID to `review-focus`, for example `restored-1-2` on the [relief strip](validation/everyday218/README.md#inspect-the-restored-outer-wall). In `probe_walls`, a cut's optional `restored` value describes the inset before fill checks. A probe alone cannot establish export eligibility. On the [faceted rails](validation/everyday218/README.md#inspect-the-faceted-rails), verify that layer 2 has two loops in both `source_mm` and `nominal_mm`. If `wall_checks.unresolved` lists a layer, export remains held even if some toolpaths are visible.

Read `section_repairs` on a checked project or `layers[].section_repair` in `probe-walls` for a cut tangent to a bore. `loops` counts ambiguous rings, `prior_mm2` is the original signed section area and `recovered_mm2` is the area verified against the triangle cuts. Review shows the largest absolute correction per part, earliest on ties. Pass the reported ID to `review-focus`, for example `tangent-1-13` on the [horizontal bore fixture](validation/everyday218/README.md#inspect-the-horizontal-bore-tangent). Inspect both adjacent layers before using the program.

For a recovered inner perimeter, read `wall_checks.inner_restored`. Each entry identifies the one-based part, layer and wall (outer is 1), the signed area left by the open walk in `prior_mm2` and the net area inside the verified inset in `recovered_mm2`. Review groups by part and selects the largest recovered area, with ties going to the earliest layer. Use the returned ID, such as `inner-1-2`, with `review-focus`. A focused `probe-walls` run includes `layers[].inner_restored` before fill and seam checks. Inspect `inner_checked` and `unresolved` before using the probe. Always recheck the entire plate before export.

For rebuilt solid fill, read `skin_repairs` in the full project check. Each entry identifies the part, layer and split (`bridge_split`). Areas are signed mm². The residual equals `parent_mm2 - removed_mm2 - core_adjustment_mm2 - recovered_mm2`. A nonzero core adjustment records a joint repair of the ordinary sparse core and skin. Bridge masks stay fixed. Review groups successful repairs by part and split. The largest initial area error determines the layer, with ties going to the earliest. Use the returned ID, such as `skin-1-4`, with `review-focus`. An unverifiable partition stops the slice.

For a checked plate with elevated support starts, read `support.start` in `check_project` or `support_start` in live inspection. Require `checked` before interpreting the totals. `model_mm` and `unexplained_mm` partition `support.separate_mm` at 0.40 mm XY distance, with a 0.005 mm Z tolerance and zero vertical gap. The lengths exclude paired support. `longest_mm` describes one continuous unexplained run. Use `review-focus support-separate` to show its first move and the layer beneath. With no unexplained samples it selects the first start. A zero deposit means only layer focus is available. The finding remains unknown. `review-setting support-separate` reveals the Support tab without editing. Check the target and revision again before making a change.

To inspect a finding in the window, read the current target and revision. Choose an ID from the result with a positive layer. Send a live step such as `{"action":"review-focus","value":"support"}`. Inspect again for `state.review_focus`, the layer range and `deposit_detail`. Focusing resets path filters and shows the relevant material, including the previous layer for wall and support contact. For `wipe`, read `motion_events.event` for the matching retraction. The finding's layer refers to the last deposition. The wipe can follow the change to the next layer with `after=0`. While selected, `state.deposit` counts completed extrusions and `deposit_detail` is empty. With no verified event, focus shows the source layer alone. The tip view marks a skipped section above the last deposited layer. The command only changes the view. A new edit, project or slice invalidates earlier findings. Always repeat inspection after a check.

For isolated walls, read `state.wall_spans` after a checked Preview. Send `{"action":"wall-span","value":"2"}` with the current revision and target, or use `live wall-span 2 REVISION TARGET`. Numbers run from 1 through `available` in print order. If `total` exceeds 4,096, the first 4,095 and either the next or the longest remaining span are available, keeping the overall longest in the list.

Read `selected` (zero outside wall review), `length_mm`, `role` and `highlighted` alongside the current layer and deposit. A cross alone indicates the gap start when the line exceeds the drawing budget. A zero deposit means there is no verified move or part for this span. Use `review-focus walls` to return to `longest`. The check report and its opening measurements always refer to that longest span.

For an exact stock check, `acceleration_note` describes the first excess. Read `review.findings` for each `acceleration-<role>` warning. The suffix uses the keys from `acceleration.locations`. For example, send `{"action":"review-focus","value":"acceleration-outer"}` to select the audited peak in the acceleration color scheme. Check `selected_acceleration_mm_s2` against `measured`. For travel, `deposit` counts preceding extrusions and can be zero. Inspect the selected travel or lift under `motion_events.event`. Use `review-setting` with the same ID to reveal `enforce-acceleration`. Changing the switch requires a separate edit and a new check. A missing replacement measurement puts the prior warning in `review_delta.unavailable`.

Use `{"action":"review-setting","value":"flow"}` to reveal the Speed controls. The IDs `wipe`, `support`, `support-separate`, `support-placement`, `walls` and `tip` also have Process destinations. Use IDs from current findings only. Read `state.review_setting` for the displayed setting key. A navigation step advances the live revision and preserves the checked input, selected move and undo history.

On the standard X1C SuperTack setup in Prepare, use `{"action":"motion-limit","value":"flow=on"}` or `wipe=on` to enable an individual cap. Use `flow=off` or `wipe=off` to disable one. Requests for the current value are refused. Check `limit_flow` and `limit_wipes` in inspection first. In Preview, `apply-motion-limits` still enables both and rechecks when `can_apply_limits` is true.

Inspection includes `review_delta`. A status of `none` means there is no earlier report for comparison. After an edit, `unchecked` means the last report in `before` is historical. A failed or incomplete check can yield `incomparable`. Only `compared` includes a comparison of group IDs, export eligibility and applicable peak readings. Read `unavailable` for groups lacking fresh evidence. Even a group in `removed` describes a change in reporting, without establishing physical quality. A new check on the same history step refreshes the current result. Opening another document clears the stored comparison. Use only the current `state.checked_export_available` for current eligibility, and leave the export to the person at the window.

## Check recovery status

Read `recovery` on the live state. During `pending` or `invalid` the app accepts only status for that window. Its target still belongs to the startup plate. The person at the window can preview other recovered plates and inspect step details. Changing this preview never changes the active tab in the file, the live target or its revision. Even read-only `slicer_history` waits for a recovery decision. The recovery preview and its decisions stay in the native window. When `recovery` is `deferred`, the kept copy is protected and new recovery writes are paused. Only the person at the window can reopen it with **Review recovery**. Opening the prompt advances the window revision. A dirty current document blocks restore. The person at the window can [save a single recovered plate](README.md#review-a-recovery-copy) to a new workspace while inspecting a kept copy. That action is local only. The recovery prompt stays open and the live document, target and revision do not change. Wait for the recovery decision before editing. `recovery_interrupted` reports that the app found an unfinished write in this session. It cannot establish exactly which actions were lost. Read status again after a decision. Restoring creates a fresh document target and invalidates prior checks and export permissions.

The person at the window can also [add recovered tabs](README.md#review-a-recovery-copy) to a project with unsaved edits. The previewed tab becomes active with a new plate key. Inspect the new target, revision, plate numbers and check status. Moves in either direction of history keep all linked plates together. Existing checked plates retain their results and the added plates need new checks. A successful addition keeps recovery `deferred` even after a workspace save. These choices are local to the window. There is no Live or MCP command for adding or discarding a recovery copy.

`ready` is idle. `saving` includes queued edits. Only `protected` confirms a checkpoint for the current committed input. `clearing` can appear after a save. `failed`, `unavailable`, `off`, `deferred` and `unsupported` give no assurance about current changes. A previous copy can remain on disk. Always let the user decide when and where to save.

## Bind a command to the intended plate

Build 218 introduces live protocol 2. Use a matching client and window. Read status before editing and confirm the intended model and selection. In **History**, compare the window prefix and document number with the status result. This app supports one live window per build and up to 12 editable plates in a [workspace](README.md#work-with-several-plates).

Read `plate_number` and the ordered `plates` array for selection, names, changed flags, part and layer counts, undo and redo depth, checks and program digests. Positions follow the tab order. The target stays with a given plate through reordering. A batch may use `plate-empty`, `plate-multiply`, `plate-from-selection`, `plate-copy`, `plate-select`, `plate-delete`, `plate-undo`, `plate-move` or `plate-send` only as its last step. Reinspect before acting on the resulting selection. Saving an entire workspace or making an individual 3MF copy requires the native file dialog.

Send `plate-empty` with no value to append a tab with the active process. The new tab reports zero parts, zero selected objects and no checked output. Inspect the new target and revision before adding models. Empty tabs and blank steps in Undo or Redo survive workspace saves and recovery on Build 370 or later.

The person at the Mac can [transfer parts](README.md#transfer-parts-between-plates) by dragging an object name or using Move on the bed. During a drag the top strip exposes every existing destination, including numbered targets for tabs outside the visible range. Wait for the drag to end before editing. A successful move or copy switches the active plate. Inspect the new target, revision and selection. Use `plate-move` or `plate-send` for the corresponding live operation.

For a requested removal, inspect `plate_delete_problem` and the plate name. Use `plate-delete` with the exact current `plate_number` as a string, plus the target and revision. This edits the live workspace immediately. Confirm `deleted_plates` increased and inspect the new target. When `undo_plate_deletion` is true, `plate-undo` restores the removed plate and switches to its original target. A durable workspace save clears the list history. The numeric suffix of a target can exceed 12 even though there are at most 12 tabs. Never derive a target from a position.

* `target` is the opaque address of the open plate. Copy it exactly. `session_id` changes on launch, `document_id` changes on open and `plate_id` identifies the current plate. Reopening the same file creates a different target.
* `revision` changes on interactions including camera gestures and selection. Use the latest reply for the next step. Stop and inspect on any conflict. Never automatically retarget a queued edit.
* `content_revision` is the active plate's undo step. `input_sha256` fingerprints active meshes, instance placements, process settings and effective slice overrides. It excludes the view and inactive undo assets. Undo may restore an earlier fingerprint. These fields do not authorize a command or identify a checked printer program.
* Read-only `status` and `inspect` need no target. Supply both fields for consistent paging. `find` searches local commands without connecting. Read `can_*`, pending states and selection in inspection to check availability. Pause denies live access.

Use `live ACTION VALUE REVISION TARGET` for every action that touches the window. Pass an empty value where needed. This example starts on an unedited sample coupon. Each following command depends on the previous reply.

```sh
set -e
app=build/engineering-slicer
state=$("$app" live status)
target=$(printf '%s' "$state" | jq -er 'select(.protocol==2 and .model=="coupon.stl" and .revision==1 and (.dirty|not)) | .target')
state=$("$app" live set walls=3 1 "$target")
revision=$(printf '%s' "$state" | jq -er .revision)
state=$("$app" live slice '' "$revision" "$target")
revision=$(printf '%s' "$state" | jq -er .revision)
"$app" live layer 21 "$revision" "$target"
```

For a restart check, copy the target at revision 1, close the clean window, then reopen the same file. An edit with the old target and revision 1 must fail. Read status and confirm the new session is still clean at revision 1. Repeat after opening the same file in that window, using its new revision with the prior target. Confirm both attempts leave the timeline unchanged.

## Inspect mesh topology

In offline MCP, call `mesh_check` with `{"model":"part.obj"}` under the configured root. It returns the same [read-only report](README.md#inspect-a-rejected-mesh) as `mesh-check MODEL`. An issue is a result. If `checked` is false, the detailed scan did not run. Check `source_sha256` before referring to retained face numbers. Each example carries the triangle's three source coordinates. The edge runs from `a` to `b`, or `a` identifies a split vertex. A nonzero `other_face` identifies one related triangle.

For the selected object in the running document, inspect the current target and revision and use `slicer_live` with `action` set to `mesh-check-start` and `value` set to its one-based object number as a string. Poll status for the same target and job ID. The completed job exposes `slice_job.mesh_check`. Use `mesh-check-cancel` with a fresh target and revision to stop it. A change of selection or content supersedes the job. An agent start leaves the user in the current view with **Mesh report** in the footer. A manual start opens the review directly.

For a checked mesh, `geometry_sha256` identifies the ordered resource coordinates at project precision. A plate check leaves `source_sha256` empty because no disk file is read. A completed job can report an incomplete scan. Inspect `checked` and `topology_ok` for the local edge checks. Read `spatial.pairs_checked` before treating crossing and contact counts as complete and `spatial.orientation_checked` before using depth and signed volumes. The [surface limits](README.md#check-an-object-on-the-plate) apply to every interface. For a crossing or contact, `mate` holds the other triangle's three vertices.

When an ordinary STL or OBJ import fails topology validation, read `slice_job.mesh_check` on the matching failed job. Use `file_index` and `value` for the one-based file position and basename. Cancelled and superseded results are discarded. A subsequent job replaces the report. While the user reviews **Mesh issues**, wait before editing and inspect the target and revision again on return. Pause still stops live access.

## Apply a reviewed winding correction

For one unlocked object in Prepare, run `mesh-check-start` and wait for the matching completed job. Read `slice_job.mesh_check.repair`. If present, compare the changed face and surface counts, the coherent before and after volumes, through holes and cavity counts. An absent proposal means there is no verified change to apply. See [scope and restrictions](README.md#fix-reversed-faces).

To edit the running document, use `slicer_live` with `action` set to `apply-winding`. Form the string `value` by joining the decimal job ID, decimal part number and full `repaired_geometry` digest with colons. Supply the current target and revision. This detaches the selected copy from linked instances and its disk source. The original asset remains available to Undo. An open manual review blocks live edits. A new check, changed selection or intervening edit can invalidate the request. Inspect again before acting. The live command never writes a file.

Offline MCP offers `repair_winding` for an explicitly requested new STL copy. Send the same relative `model` used with `mesh_check`, its `source_sha256` and a new relative `output` ending in `.stl`. A stale digest, an existing destination or a missing correction fails the request. Compare the returned `stl_sha256` with the new file and the reported `repair.repaired_geometry` with its `geometry_sha256`.

## Follow an import

Use the local live CLI to choose files. `open`, `add`, `add-many`, `plate-add-many`, `preview-replace`, `preview-replace-source`, `replace` and `replace-source` wait in the client while the window works. Append `-start` to return the queued job immediately. With either form, send the current revision and target. Only the user can confirm replacing unsaved work. An AI open on a dirty plate is refused.

```sh
build/engineering-slicer live open-start "examples/bolt-rail.obj" "$revision" "$target"
build/engineering-slicer live status
```

If a source moved or the project reopened without a link, the user can choose [Relink source…](README.md#relink-a-moved-or-reopened-source) in Objects. Linking and unlinking are local window actions. Live callers cannot supply the new path. Wait for any `slice_job.kind="relink"` import to finish, then read the target, revision and `state.reload` again. The window revision advances even when the content revision and slice input stay the same.

To revisit a known file, inspect `state.reload` on the selected object. `available` means a session link exists. It does not check that the file still exists. The other fields give the basename and linked instance count. In Prepare, send `reload` for just the selected instance or `reload-source` for all linked copies on this plate. The local CLI and live MCP accept these commands without a path. Use them as the last step of a batch. For example, after reading the current target and revision, run the following command.

```sh
build/engineering-slicer live reload-source "" "$revision" "$target"
```

Both commands also support `-start` and `import-cancel`. An identical source returns `Source unchanged` without an edit. A changed source stages `replacement.pending` with `replacement.reload` set. Check `replacement.rims` for horizontal circle counts, up to 12 rows of center coordinates and before/after diameters in mm. A zero diameter denotes an absent rim. `compared=false` means the fit comparison was unavailable. A nonzero `replacement.focus` identifies the one-based row selected by the user. Keep waiting until the user resolves the comparison.

For a user decision, select the instance first and refresh both identifiers. Run `live preview-replace-source revised.obj "$revision" "$target"` to propose replacing all linked copies on the active plate. Use `preview-replace` for one copy. The local CLI and native picker handle paths. MCP can inspect the proposal.

For a painted source, use the review actions. Direct replacement refuses to change marked copies. Inspect `replacement.paint` for `objects`, `support_kept`, `seam_kept`, `support_lost`, `seam_lost` and `renumbered`. Counts are per original assignment across affected copies. `renumbered` counts exact triangles that changed index. `remeshed_from` counts kept assignments on uniformly painted, axis-aligned regions with identical directed boundaries and `remeshed_to` counts their replacement assignments. The new total for the affected copies is `support_kept + seam_kept - remeshed_from + remeshed_to`. Check `limited` for an adjacency or paint budget hold. Missing faces are tracked separately per tool and per instance. `manual_without_enforcers` counts objects left in manual mode without a green face. Those objects will receive no support. Inspect `paint_view` and `drop_unmatched` on the replacement itself. Only the person in the window can accept losing unmatched assignments or apply a reviewed candidate. Wait for that decision and read the updated object pages before using any face number again.

When the job completes, check `replacement.pending`. While true, read `replacement.file` (basename), `part`, `ai`, `candidate` (After is visible) and `diff`. The dimensions in `before` and `after` are millimetres. `copies` counts affected instances. For `compared=true`, `removed`, `added` and `matched` count triangles on the active instance and `from_below` records the starting camera choice. Live inspection still describes the original plate. Wait for the human decision and inspect again. All live edits are blocked during review. Pause dismisses a pending AI replacement.

Follow the same session and `slice_job.id`. The job records the original target, input digest, basename in `value`, one-based `file_index`, `file_count`, stage and elapsed milliseconds. After Open, read status without binding to the previous target. A completed open can either present a Studio choice on the old plate or load a new document. Inspect again before editing. The window reads the selected member from the same archive it indexed.

Use `import-cancel` with the latest revision and target while the intended job is active. Live MCP can inspect and cancel an import. File selection stays with the local CLI and window. Cancellation is cooperative. An input edit, changing the selected replacement part or pausing an AI job discards the pending result. Export resumes on the original checked plate after cancellation or failure. A successful Add or Replace invalidates the previous check and commits one undo step.

### Studio import inventory

The standalone `studio-parts` CLI and `studio_parts` MCP tool return `attributes`, `settings` and `items[].reason`. In the native app read `state.studio_choice` from inspect or `studio_choice` from status. Its `item_block`, `whole_plate_block` and `all_plates_block` describe separate choices. A successful whole-plate import retains the source-wide inventory in the session's `studio_import`. Placement data belongs to that plate only.

* `attributes` counts XML declarations once per model file. `instances` includes disabled root build items. `transformed` counts explicit nonempty root transforms, including identities. Component transforms are counted separately. `unit_mm` is zero for unknown or incompatible units. `triangles` counts source faces before expansion. `color`, `supports`, `seam`, `fuzzy` and `properties` can overlap. A nonempty `reason` blocks ordinary geometry conversion across the archive.
* `attributes.marked_faces` counts distinct marked source faces. `attributes.locations` contains the union of the first eight examples in each category, in XML encounter order. Inspect `marks`, `model_path` (archive entry, empty above 256 bytes), `model_file` (one-based among model entries), `object_number` (declaration order in that entry), `object_id` and `face` (one-based in that mesh). The three `vertices` retain zero-based XML indices when readable. An unknown object ID is zero. `local_center_mm` is the triangle centroid before component or instance placement. It is null if a coordinate cannot be resolved or the units are incompatible. Do not use this point as a bed coordinate. The window's `studio_choice.shown_location` is a one-based index, or zero when no examples exist. Re-read the revision after the user browses the examples.
* For each sampled face, read `use_count` and `uses` in listing order. The count covers each occurrence under the listed items, including repeated components within one item. The first eight uses include `source_plate`, `item`, `root_id`, zero-based `instance_id` and `saved_center_mm`. This point includes component and build transforms in the original virtual layout. Never send it as a physical printer coordinate. An unavailable center is null. A nonempty `attributes.placement_issue` means the placement list could not be resolved and all counts have been cleared. The original marked faces remain available. A valid zero count means no listed item references that mesh.
* In the native chooser, `studio_choice.shown_use` is one-based within the shown face, or zero without a placement. Browsing another face resets it. Choosing **Show plate … · Item …** updates the selected Studio member. Neither browsing nor selecting changes the loaded project. Read the latest revision before further work.
* Read `studio_choice.mesh_available`, `viewing_mesh` and `focused_face` to follow the native **Show source mesh** and **Focus face** controls. `mesh_faces` gives the source mesh count and `context_faces` gives the number retained for display. The highlighted face always uses its original vertices. The camera is local to the chooser. The user controls this review, and no mesh geometry is added to the live JSON. Standalone `studio-parts` and `studio_parts` retain the existing location report without building a display mesh.
* `settings.project_present` distinguishes an absent profile from an unreadable one. `project_readable` requires a JSON object within 2 MiB and 16,384 unique top-level fields. Duplicate keys, read errors or malformed JSON leave the count unavailable. `object_keys` and `part_keys` count metadata occurrences once per definition, excluding structural fields listed in [the reader](studio_settings_inventory.blood). Unknown extensions can contribute to the count. Only recognized names appear in `examples`. `process` carries only recognized, validated global values and fixed reasons for exclusions.
* `modifiers` counts nonempty part subtypes other than normal parts. `mixed_volumes` counts parts with a nonzero slot different from the enclosing object's final slot. Inspect the member's reason to locate an affected object.

### Open a Studio plate without paint

In the native chooser, `studio_choice.can_drop_paint` reports eligibility for review and `reviewing_drop_paint` indicates a pending local decision. Wait for the user to decide and inspect the document again. The live agent cannot approve this operation. On success, read `studio_import.note` and `studio_import.attributes` before editing. The counts refer to the whole source archive. Reopened saved copies contain the resulting geometry without those marks or the import report.

Offline, first list the file using `studio_parts`. Only use `drop_paint` after the user agrees to lose seam and support marks in a new plate. Pass a boolean, the listed `source_sha256`, `source_plate` and `whole_plate: true`. Omit `item`, `pose`, `all_plates`, `refit`, `studio_objects` and `studio_settings`. Leave out `output` to inspect the result before writing a new editable file. The equivalent CLI flag is `--drop-paint true`. See the [reproduction steps](validation/everyday218/README.md#check-studio-import-diagnostics).

Review `plate_import.note` and the original `plate_import.attributes` including the regular import refusal. Check the copied project separately. Verify seam and support choices before export.

### Select Studio process values

The native chooser stays with the user. After conversion, inspect the new target and revision. Read `studio_import.settings.process` on the active plate. This works for single items too. Use `studio-process review` in Prepare, then inspect `preset_review.changes`. The review starts with all differences selected. Use `studio-process toggle-walls` to exclude or restore the wall count. Other keys use the same `toggle-KEY` form. Check `keep`, `effective` and `problem`. Apply with `recipe reviewed` or discard with `studio-process cancel`. Every action takes the current target and revision. Inspect again after each change. Pause, stale commands and Undo work as for other process edits. Saving and export remain with the user.

For offline CLI or MCP, list the file first. Each `settings.process` entry has a fixed Studio `source`, an editor `key`, a normalized `value` and a `problem`. Infill uses percentage points. A nonempty problem excludes the field. `process_changes` compares available globals to fresh X1C defaults. The live preview compares them to the active plate instead. Unknown fields contribute to the inventory only.

Pass the reviewed `source_sha256` and a comma-separated list of distinct available keys as `--studio-settings walls,infill` or the `studio_parts` string argument `studio_settings`. Choose one item, a whole plate or all plates. The same selection applies to every converted tab with `all_plates`. Any stale digest, missing key, rejected key or incompatible plate stops conversion before publishing a file. `selected_settings` echoes the selection. `applied_changes` lists the actual differences, omitting already matching values. With no selection both arrays are empty. Check the resulting project or workspace separately.

### Select Studio object values

List with `studio-parts` or MCP `studio_parts`. Read each nullable `items[].strength` by source plate and object ID. In this listing, `walls: 0` and `infill_percent: -1` are absent or unavailable. Check `walls_problem` and `infill_problem`. Explicit zero infill is valid. Per-volume changes cannot be applied across an entire object.

Inspect `items[].strength.speeds` for Studio object overrides. Each entry gives a known Studio `source`, part control `key`, canonical decimal `value` in mm/s and `problem`. A rejected field has an empty value. Missing entries carry no override. Volume settings, duplicates, relative values and unsupported speeds cannot become part speeds. See the [limits and review controls](README.md#review-studio-object-settings).

| `--studio-objects` or MCP `studio_objects` | Fields requested |
|---|---|
| `walls`, `infill` | Wall count or sparse infill density |
| `both` | Wall count and sparse infill density |
| `outer-speed`, `inner-speed`, `sparse-speed` | One corresponding part speed |
| `speeds` | All three part speeds |
| `all` | All five object fields |

Supply the listed `source_sha256` with the chosen mode. This selection is independent of global `studio_settings`. It works with one item, one plate or all plates, including refit. Missing fields inherit. A selection with no matching changes, a stale digest or a problem on any requested field fails before publication. Check `selected_object_settings` and `applied_objects`. Each changed instance has a source plate, one-based destination part, object ID, nullable strength values and a `speeds` list of the fields actually copied. Recheck the output before export.

For live control inspect `objects[].studio_strength` and `objects[].process` after the user opens the project. Read `objects[].studio_strength.speeds` and send `studio-objects` with one mode from the table in Prepare using the current target and revision. The edit covers only the active plate and has one Undo. Locked changes and conflicting custom values block the batch. To change one instance, select it and use `object-process` with the reviewed value. Inspect again between actions. Only applied overrides survive a save and reopen.

### When a Studio archive needs a choice

Check `studio_choice` after Open. If present, the previous document is still active. The user can browse plate and item numbers in the window. A nonempty `whole_plate_block` explains a known constraint. An empty value still requires the geometry checks. A failed whole-plate conversion leaves the chooser available for another selection. Read status again after the user acts. Accept a new document only after checking its new target and revision.

For several plates, `studio_choice.all_plates_block` reports known eligibility issues. The user chooses **Open all plates** or **Arrange all** in the window. A nonempty block can still leave one plate or one item available. The background job is `studio-all` or `studio-all-refit`. Its `plate_index` counts tabs in file order. Cancellation keeps the previous project. After success inspect the new target, `plates` and `studio_import`. Use the one-based tab position for `plate-select`, even when the source plate numbers are discontinuous. Each tab has its own receipt until you reopen the saved workspace.

For headless MCP, call `studio_parts` with a project-relative `model`. Review `items` and `all_plates_block`. Send the same model, `all_plates: true` and the reviewed `source_sha256`, optionally with a new `.esplates` output. Omit `item`, `source_plate`, `whole_plate` and `pose`. Use `refit: true` only when changes to placement are intended. Check each entry in `plate_imports` and use `check_workspace` on the saved file. A converted plate may still fail slicing or review.

After **Open whole plate** or **Open & arrange**, inspect `studio_import` for the initial conversion. A positive instance count identifies a receipt. Each placement includes the original root transform, object and instance IDs, one-based mesh number and converted center and size. This receipt describes the import. Use current object state for subsequent changes. Saved and recovered projects omit the receipt.

The chooser leaves rearrangement to the person at the window. When `refit` is true, inspect `layout`, `moved` and `turned`. Compare `original_x_mm` and `original_y_mm` after initial group centering with `center_x_mm` and `center_y_mm` after placement. Each `rotation_deg` is an additional turn about Z. The source matrix is unchanged.

For offline inspection use the separate `studio_parts` MCP tool. List the archive, then supply the listed `source_sha256`, `source_plate` and `whole_plate: true` with no `item` or `pose`. Include `refit: true` only when a different layout is wanted. Read `plate_import`. A new editable `.3mf` output is optional. This operation leaves the running window alone.

Use offline `probe_walls` on a saved fixed-height Classic project with a single spool. Pass a project-relative `model`, a one-based `part` from Objects (required for multiple parts) and `layers` as an increasing comma-separated string of up to 32 layer numbers. Each cut includes up to 32 source contours and an omitted count. The probe measures outer bounds and can also check inner wall insets. The full review also checks other model deposits. For an uncovered island, `outline.locations[].span_upper_mm` describes its width and `short_mm` describes the gap between model and bead extremes.

### Skipped wall measurements

Use `probe_walls` or `probe-walls` to inspect selected cuts. The historical `folded_loops` count remains outer-only. Read `skipped_loops` and check `inner_checked` before interpreting the absence of a second-wall mark. The quick inner pass uses Classic fixed layers for the ordinary 0.4 mm X1C profile. First layers, unresolved or rebuilt shells, unsupported features and work limits can leave it unavailable. The probe reports skipped centerlines before fill and seam placement. It cannot establish bead coverage.

In a checked slice, read `outline.skipped_inner`, `outline.skipped_outer` and `outline.locations[].skipped`. For a checked window use `review-focus loops` to open the first finding and `outline-point N` with the one-based location number to focus a specific mark. Refresh target and revision before the next action. These are view changes. The two numbers in the card's navigator count skipped loops only. The location numbers also include other geometry findings.

* `wall` counts from 1 at the outside. `inset_mm` is cumulative. `point_mm` is one actual rejected vertex. `bounds_mm` encloses the candidate in plate coordinates.
* `coverage` and `box_coverage` are independently reported as `covered`, `gap` or `unknown`. Unknown includes limited work and inconclusive subdivision. A gap at one point does not establish that a complete feature is missing.
* For a known point result, `inside` means strictly inside the cut and `boundary_mm` gives the distance to its closest boundary. For a gap, `gap_mm` and `nearest_mm` locate the nearest nominal model bead edge. `uncovered_radius_mm` bounds a disk about an uncovered interior point that fits inside the source but misses planned beads. A zero radius or an unknown result proves no gap.

## Follow a background slice

Build 219 adds `desktop_build` and `slice_job` to live status. For interactive use, send `slice-start` with the current revision and target. Poll `live status` and follow the same target and job ID. A job moves from `queued` to `running`. Check `stage`, `elapsed_ms` and `input_sha256`. Orbit and zoom can change the window revision without changing the input. To cancel, verify the active job and pass the current revision and target to `slice-cancel`. Wait for `cancelled` after `cancelling`. An edit can leave the job `superseded`. Pause invalidates work started by an agent. After `failed` or a changed target, inspect the document again. Only `completed` installs the new preview.

Build 220 uses the same job slot for project checks. After slicing, use `check-start` and follow `slice_job.kind` (`check` or `slice`), ID and target. Use `check-cancel` to stop a check. A completed check can still hold export. Read `check_passed`, `checked_export_available`, `review_warning` and `program_sha256` together. Export stays unavailable during the job. Cancelling a recheck retains the prior report for an unchanged preview. Prepare clears the report and supersedes an in-flight check.

For an X1C review, `stage` can progress through Reading printer program, Path contact, Replaying motion, Checking printer metadata, Locating review findings and Checking clearance. Path contact reports the fraction of layers processed on the reopened program. The checker handles cancellation between layers. A short stage can finish between polls. Wait for the terminal phase and check the result even after a stage reaches 100%. The same stages appear in proposal analysis.

### Follow a workspace slice

For [a flip trial](README.md#compare-a-flip-on-a-second-plate), select one part in Prepare, or focus the exact `walls` finding with `review-focus` in Preview. Use `plate-flip` or `plate-flip-linked`. Check the new target and the two numbers in `marked_plates`. Send them as a comma-separated value to `slice-plates-start`. A still-current checked preview can be reused. Before editing the trial or saving, `plate-undo` removes the trial and restores the previous marks.

For exactly two marked plates with checked, exact programs and complete estimates, live state includes `plate_comparison`. Offline `check-workspace` and MCP `check_workspace` use the two requested plates. The `first` and `second` fields follow tab order. Read `delta_seconds` and `delta_grams` as second minus first. `first_span_mm`, `second_span_mm` and `delta_span_mm` describe the longest isolated wall on each plate when both are measured. They may refer to different parts or layers. Missing comparisons are null. Always check each row's review and export fields separately.

To check a subset, send `slice-plates-start` with `value` such as `"3,1"`, a fresh revision and the current target. Use `slice-plates` to wait. Numbers refer to the current one-based tab order, even if an imported tab has a name like “Plate 5”. Duplicate or missing numbers are rejected. A completed run marks the requested rows in Results. `marked_plates` lists the current marks, which can also be changed locally. `plate_number` at the top level still identifies the active tab.

In `slice_job`, `plate_numbers` is the requested list in tab order. `plate_index` counts progress within that list, `plate_count` is its size and `plate_number` is the workspace tab being processed. For example, if tab 1 was reused and 3 needs checking, the job starts on tab 3 at position 2 of 2. The active tab can be outside this list and stay in Prepare. Previous results remain visible until the whole batch finishes.

Use `slice-all-start` with a fresh revision and target on a supported multi-plate document. Empty tabs are skipped. The active tab may be empty. Explicitly requesting an empty tab or slicing an entirely empty workspace fails. Poll the same job ID and target. The window remains on the selected plate. Read `slice_job.plate_index`, `plate_count`, `value` (tab name), `plate_input_sha256`, `stage` and `elapsed_ms`. The ordinary `input_sha256` remains the selected plate's input. `reused` counts verified previews reused across all tabs. Their layer selections and previous receipts stay intact. A queued job with every plate reused can finish on the next frame. Use `slice-cancel` to stop the entire run. Pause supersedes an AI run.

Use `slice-all` for the same operation with a client-side wait. Prefer polling for long runs. The job advances the revision once at start and once at completion unless the user interacts. Cancellation, a stale input or a failed worker drops staged results. `completed` means the results are available. A blocked replay can still be among them. Inspect `plates` by position, including `checked`, `review`, `findings`, `export_available`, `program_sha256`, `estimated_seconds` and `grams`. Zero estimates mean unavailable. Use `plate-select`, read its new target and inspect the actual findings. Export eligibility in the table describes the last published checks. Export requires an idle job and the native window.

For a separate read-only replay of a saved file under the headless MCP root use `check_workspace` with `{"model":"Project.esplates"}`. To check two specific tabs, pass `{"model":"Project.esplates","plates":"1,3"}`. Each plate uses its saved settings. Read `empty_plates` for skipped tabs and `requested_plates` for checked tabs. Any skipped tab keeps `whole_workspace` and `all_export_available` false. The returned `workspace_sha256` identifies the file. Preserve `structuredContent` even on `isError` to report each plate's outcome. See the [workspace guide](README.md#slice-and-review-a-workspace).

### Follow a comparison

Use `compare-heights-start`, `compare-process-start` or `compare-axes-start` to return immediately. Only the process command needs a value, for example `walls=4,infill=30`. Read the current window and revision first. Verify the returned job ID, target, input and kind (`compare-heights`, `compare-process` or `compare-axes`). Poll status and compare these fields on each reply.

* `candidate` starts at zero during setup. The one-based candidate number and `candidates` give the current trial and total. They describe the sequence of trials. Individual trials may take different amounts of time. `value` records the requested process change.
* `compare-cancel` uses the latest revision and target. Check that the intended job is still running before cancelling it. Pause supersedes AI jobs. A changed input supersedes a pending result. An in-flight comparison temporarily withholds export while keeping the original review.
* Wait for **completed** on the same job, then read `comparison_height`, `comparison_process` or `axes` with `slicer_inspect`. A prior result may survive cancellation or failure. Applying a result remains a separate action.
* For ordered operations, the existing commands without `-start` wait on the client. A change to the live revision can interrupt that wait even when the window can safely finish comparing unchanged inputs.

For ordered CLI and MCP batches, `slice` waits for the preview or returns a cached one and `check-project` waits for the review. The client stops the batch if another interaction changes the revision during the wait. A 180-second client timeout leaves the window in control. Inspect status before retrying.

A processed request does not imply that project checks passed.

| Action | Value or behavior |
|---|---|
| status | Read the current state without changing the revision |
| inspect | Optional page number starting at 1. Shows object dimensions, estimated material and time, review findings, openings and any orientation comparison. |
| find | Optional keyword query. Searches live command names, descriptions and arguments without contacting the window. |
| slice-start | Queue a fresh slice and return its job ID immediately. |
| slice-cancel | Request cooperative cancellation of the active slice. |
| bottom-interface-layer | Frame the next occupied bottom interface in Preview. No value required. |
| interface-layer | Frame the next occupied top interface in Preview. No value required. |
| wall-span | Inspect one isolated wall span by its one-based number. Requires the latest revision. |
| review-focus | Select a locatable finding ID from the current review. Use `nozzle-nearest` for a rejected path. Requires the latest revision. |
| review-setting | Reveal the related Process settings for a current finding ID. |
| motion-limit | In Prepare set one flow or wipe limit on or off. |
| check-start | Queue replay of the current preview. |
| check-cancel | Cancel the active check and keep the preview. |
| compare-heights-start, compare-process-start, compare-axes-start | Start a [background comparison](#follow-a-comparison) with the same inputs as the corresponding comparison below. |
| compare-cancel | Cancel the active comparison. Preserve the checked preview. |
| history-jump | Restore a retained step using its number from `timeline.steps` and the current window revision. Step 0 is the original plate when retained. View changes do not create steps. |
| object-lock | In Prepare send `on:1` or `off:2,1` with the current target and revision. Match `selected_parts` in order. Inspect `objects[].edit_locked`. Unlock before editing that instance or changing its linked source. Locks protect against unintended edits. Anyone with edit access can explicitly unlock. Each change enters history and clears the previous check. |
| arrange-pin | In Prepare send `on:1` or `off:2,1` with the current target and revision. The explicit list must equal `selected_parts` in order. Read `objects[].arrange_fixed` afterward. A pin holds an instance through automatic Arrange, Add, Copy + fit and first-layer fit. Explicit movement still works. A pin-only edit changes input identity and clears the previous check. |
| auto-arrange | In Prepare, use `8,fixed` or `4,rotate` for minimum gap in mm and rotation policy. Accepts 2–250 mm. Rotation permits multiples of 90°. Only free objects can turn. The requested gap applies to all pairs, including pins, for this operation. Skirts or brims can require larger gaps. Add `,groups` to keep all named groups together. |
| adhesion | Apply first-layer settings, holding positions fixed. Example `brim=outer,width=4,gap=0.15,skirts=1,distance=3,first-speed=35,first-fill=50,supports=off`. Use only the fields you want to change. Inspect `adhesion`. |
| fit-adhesion | In Prepare, use the same settings on a multi-part plate and let the app arrange the parts for those margins. Fixed rotations. Undo restores both the settings and positions. |
| line-width, layer-height, layer-time, object-color | Choose a Preview color scheme. Requires the current target and revision. Time needs a complete X1C estimate. |
| fan-speed, aux-fan | Color by commanded part or auxiliary fan PWM during extrusion. Requires single-spool X1C timing. |
| object-speed | In Preview, supply `outer`, `inner` or `sparse` to jump to the first extrusion using that part override. |
| range-speed | In Preview, jump to the first matching extrusion on the selected copy. Supply the range number and feature, e.g. `1,outer`, `1,inner` or `1,sparse`. |
| speed-setting | Reveal the related Process field or open Objects for a height range on the currently visible extrusion. Requires a current revision and target. No value. |
| slowdown | Color visible paths by the percentage of planned speed lost to layer cooling on a single-spool X1C plate. |
| slowest-layer | Switch to Layer time and show the first layer with the highest estimated duration. Clears the move cursor and keeps the visibility filters. |
| peak-move | In Preview, choose `speed`, `flow`, `narrowest`, `widest` or `slowdown`. The selected move keeps its original extrusion number. Read `path_metrics` for ranges, units, peak move numbers and the selected move. |
| compare-axes | Estimate six orientations for one eligible X1C part while keeping the current slice and review. |
| apply-axis | Supply z, -z, x, -x, y or -y after comparing. Applies the estimate, slices and rechecks. If axes_apply_limits is true, the comparison includes flow and wipe limits. |
| import-cancel | Stop a [background file import](#follow-an-import) and keep the current plate. |
| slice-plates, slice-plates-start | Check one or more tabs in a multi-plate workspace. Use a comma-separated value such as `1,3`. Cancel with `slice-cancel`. |
| slice-all, slice-all-start | Slice and replay every supported plate, reusing unchanged successful checks. Follow one job ID. Cancel with `slice-cancel`. |
| object-visibility | Prepare only. Send `hide:2,1` or `only:2,1` in the exact order of `selected_parts`. Use `show:1,3` or `all` to reveal. Hiding never excludes an instance from the slice. |
| fit-plan, fit-copies | Preview or add copies on this plate with `3:1` or `3:1:rotate`. The latter allows quarter turns. Match the current target, revision and ordered selection. |
| plate-plan | Read-only. Preview `3:2,1` for three sets or `3,8:2,1` for three of #2 and eight of #1. Supply the current target, revision and exact ordered selection. |
| plate-multiply | Apply the same request with the same target and revision. The source stays in place. Read the new target and marked plates before slicing. |
| plate-from-selection | In Prepare, copy the exact ordered selection to a new independent plate with `2,1`. Read the new target before the next edit. |
| plate-empty | With no value, reserve a new tab using the current process. Inspect the new target before adding models. |
| plate-move, plate-send | In Prepare move or copy the exact selection. Use `2:1,3` for parts 1 and 3 in that order to plate 2 or `new:1,3` to create a tab. Both switch to the destination. Undoing the first transfer into a blank tab restores the blank state. |
| plate-flip, plate-flip-linked | Copy the active plate and flip one part or all its same-pose linked copies. No value. End the batch here and refresh target and revision. |
| plate-select, plate-copy | Switch by one-based position or duplicate the current plate. Read the returned target before further edits. |
| plate-order, plate-rename | Move the current plate to a one-based position or give it a name of 1–64 UTF-8 bytes. Rename also works in a one-tab workspace. |
| plate-delete | Remove the active workspace plate by current one-based position. The last remaining plate and plates with locked objects are protected. |
| plate-undo | Undo the most recent unsaved plate list change if `can_undo_plate`. Check `undo_with_plate` and `redo_with_plate` before undo or redo. |
| open, add, plate-add | Local CLI only. Pass a file path. Open accepts .esplates and refuses to replace unsaved edits. Use plate-add for a separate model or 3MF tab. Studio multi-plate choice stays with the user. |
| make-independent | Select a single linked instance in Prepare first. Supply its current one-based object number as the value. This forks that mesh in one undo step. Recheck after applying. |
| reload, reload-source | Review a bound STL or OBJ from this session. No value or path. Select one instance first. Append -start to queue without waiting. |
| preview-replace, preview-replace-source | Local CLI only. Stage the single or linked mesh revision for review in the window. The import finishing does not apply the edit. |
| replace, replace-source | Local CLI only. In Prepare, supply an STL or OBJ path and the current revision. Replace one instance or every instance of the same source. Check `objects[].source_instances`. |
| plate-add-many | Local CLI only. Supply a JSON array of paths to append independent tabs. See [workspace assembly](#assemble-independent-files). |
| add-many | Local CLI only. Supply a JSON array of model paths and the revision. Rearranges the whole plate. All files succeed or none are added. |
| compare-file, compare-file-start | Local CLI only. Pass a raw G-code or sliced 3MF path while previewing a single-spool X1C plate. The comparison does not change export eligibility. |
| reference-plate-start | Choose one ID from `reference_plates` after a local file choice. End the batch here and follow the new job. |
| reference-dismiss | Close a pending reference selection and keep earlier reports. No value. |
| compare-walls, compare-walls-start | Local CLI only. Pass a raw G-code or sliced 3MF path after a successful check-project. |
| reference-walls | Toggle the purple wall centerlines when overlay_available is true. |
| wall-extent, wall-increase | Focus the farther wall endpoint on the layer with the largest span change, or jump to the greatest increase in isolated wall length. Both require a paired target and a passing placement check. |
| contact-map | Show estimated coverage for one part using its one-based number from outline.contacts. |
| contact-role | Fit one part’s first-layer paths using `part,all` or a measured role such as `2,brim` or `1,support`. |
| contact-patch | Fit the smallest measured patch with `part` or a specific one with `part,rank`. |
| first-island | Focus a numbered missing first-layer contour and switch to layer one in Preview. |
| outline-point | Use a one-based outline.locations number to focus that part, layer and XY location when known. |
| difference-layer | Show the first differing deposit layer in top view when comparison.can_focus is true. Mark the corresponding preview move when comparison.can_mark is true. |
| event | One-based non-deposit command on the current layer. Selects the event and enables Travel and Retract. |
| pick-path | Send `x,y` on the 1440 × 1080 Preview canvas. Pick a visible current-layer move, seam ring or traced event. |
| seam-prev, seam-next | Select a filtered seam start in print order, showing the seam overlay. No value. |
| event-prev, event-next | Step between visible events, skipping filtered paths. From the complete layer, start at the last or first event respectively. |
| event-clear | Show the complete layer and keep the enabled overlays. |
| deposit | One-based extrusion move in this preview layer. Use the current revision. |
| deposit-prev, deposit-next | Step one extrusion backward or forward. From the full layer, next starts at the first move and prev backs up from the end. |
| full-layer | Remove the move marker and restore every path on this layer. |
| setup-view | printer, filament or close in Prepare. Read setup and setup_panel from inspection. |
| build-plate | supertack or textured-pei. Changes the bed and its temperature together while keeping the process. |
| x1c-preset | supertack or textured-pei. Replaces global settings with X1 Carbon, 0.4 mm, Generic PLA and 0.20 mm Standard. |
| tower-gap | Select a measured object path by ID in [tower clearance](#edit-project-filaments). |
| filament-change | Select the incoming object move for a change number in a matched two-slot preview. |
| filaments | Edit [two project PLA slots](#edit-project-filaments) in Prepare with a fresh revision. Slot 2 is preview only. |
| spool-color | Six RGB hex digits without a leading # for the single-spool project display color |
| filament | No value. Show the sliced paths by filament in Preview. |
| wall-order | Use `inner-first` or `outer-first` for an explicit choice. Omit the value to toggle. Read `inner_first` in the status. |
| set | Use pattern=gyroid or a numeric assignment in displayed units such as walls=3, infill=25, height=0.20 or inner-speed=60. Inspect infill_patterns and process_fields. |
| process-changes | `show` or `hide` Changed. Use [`effective`](#inspect-the-effective-process) for the active object and Preview layer. |
| process-reference | Choose `opened` or `applied` when both are available. Opens the comparison and changes the reset source. |
| reset-setting | Restore one changed global key from the selected comparison. Adds one undo step. |
| increase, decrease | One process step or toggle. Examples include height, walls, infill, pattern, supports, brim, skirts, arcs and seam. |
| flip-object, flip-linked | From Prepare or the focused `walls` finding in Preview, turn over the selected instance or all linked copies with the same up axis. No value. Use the current revision and target. A linked flip requires at least two copies and rejects mixed up axes. One undo restores all affected copies. Slice and check again. |
| reset-object-name | Restore the selected instance's source label when `objects[].source_label` is nonempty. No value. Requires Prepare and the current revision and target. |
| rename-object | Set one selected copy's name in Prepare. Send the current revision and target. Use 1–96 UTF-8 bytes on one line without path separators, control characters or surrounding spaces. |
| height-range | Set `4-8:walls=4,infill=45` on one selected copy. Replace range 1 with `1:3-6:walls=3`, remove it with `delete,1` or remove all with `clear`. |
| object-process | Patch one selected copy with any of `walls=4,infill=32.5,outer-speed=24,inner-speed=34,sparse-speed=44`. Omitted fields stay unchanged. Use `outer-speed=plate` to inherit one setting or `plate` to reset all five. |
| split-objects | Use the single selected object number in Prepare. Selects all the resulting objects. |
| merge-objects | Send the exact ordered selection, such as `2,1`. Leaves the combined object selected. |
| preview-mirror | Use `x,2` or `y,2,1` in Prepare. Supply the exact ordered selection, current revision and target. Inspect `mirror_targets` and leave Apply or Cancel to the user. |
| mirror | Reflect one or several meshes in Prepare. Use `x,2`, `y,2,1` or `z,all`. The first object becomes active. X and Y mirror the group around its bounds center. Z reflects each object through its own mid-height. Requires the current target and revision. Adds a mesh, so use one ordinary action outside atomic edit groups. |
| align-parts | [Align or space selected objects](#align-or-space-selected-objects) in Prepare. Use `front,2,1,3` or `space-x,2,1,3`. The list must match `selected_parts` in order. One undo step. |
| preview-align-parts | Same value. Open the alignment draft for the user to adjust and apply or cancel. Read `alignment_pending`, `alignment_problem` and `alignment_targets` in inspection. |
| scale-parts | [Resize a selection](#scale-several-objects-together) with `150,center,2,1`, `x=108,center,2,1` or `size=108:keep:8,center,2,1`. |
| preview-scale-parts | Same values. Show a draft in Prepare for the user to adjust, apply or cancel. |
| turn-parts | Rotate 2–64 objects together around Z. Use `90,center,2,1` for a quarter turn about the selection center. |
| preview-turn-parts | Same value. Start an adjustable [group rotation](#turn-several-objects-together) in the window. |
| select-parts | Set a temporary selection in Prepare. Use `all` or distinct part numbers, such as `1,3`. The first is the anchor. A [box drawn in Prepare](README.md#navigate-the-bed) lists hits in Objects order. Extending it appends new rows after the existing selection. Read `selected_parts` again if the revision changes. |
| move-mode | `on` opens top-down Move with visible X/Y handles. `off` finishes Move. |
| place-selection | Enter the anchor center in plate millimeters, for example `78.25,72.75`. Move all selected parts by the same distance. |
| nudge | Use `x+`, `x-`, `y+` or `y-` for 1 mm in plate coordinates. Add `fine-` for 0.1 mm, such as `fine-x+`. |
| iso, top, bottom, front, rear, side-left, side-right | Standard camera views in Prepare and Preview. The old left and right actions orbit by a step. |
| fit-selection | Keep the viewing angle and frame the selected parts in Prepare or the active part in Preview. No value. Finish Move or a pending edit first. The returned `camera_frame.center` and `camera_frame.span` describe the framing box in plate mm. The camera stays centered on this box during orbit. Use `bed` to reset it. |
| fit-object | Center the top view on the selected part. Select another part to move the focus. |
| show-infill | After slicing, jump to the layer with the largest volume of sparse fill for that instance. Requires a nonzero sparse path. |
| tip | Focus a skipped plane in Preview. Use the first ID in `tips.parts` or 0 to hide it. |
| check-cut | Try one placement, such as `lower,7.8`, `upper,3.8` or `both-upper,3.8`, on a copy. |
| compare-cuts | Compare flips at one height. Read `cut_options` and the initial `cut_review`. |
| review-cut | Select an exact `cut_options[].value`. An active placement preview follows the new selection if available. |
| cut-placement | Toggle the checked placement in Prepare. Read `cut_placement_visible`. |
| apply-cut | Use the exact `cut_review.value` with the latest revision. Commits one undoable change. |
| dismiss-cut | Leave the original geometry intact and clear the trial. |
| nearby-angles, wider-angles | Screen the current part. Read `angle_review.wide` and `angle_review.candidates`. |
| check-angle | Supply a one-based pending row number. A completed check can report `available=false`. Read the candidate's message. |
| check-angles | Check all pending rows and publish the results together. |
| angle-limit | Show the limiting extrusion after applying a rotation and rechecking. Use a source ID from `angle_limits`. |
| nearby-angles-start, wider-angles-start, check-angle-start, check-angles-start | Queue the corresponding action and return immediately. Use `compare-cancel` to cancel. |
| apply-angle | Supply a checked number. One undo restores the previous mesh. Re-slice and check the program. |
| paint-seam | In Prepare, send `prefer,5`, `avoid,9`, `erase,5` or `clear` on one selected printable object. Face numbers are one-based. |
| paint-support | In Prepare with support enabled, send `block,45`, `enforce,33` or `erase,46` using a one-based source face on the selected object. Use `manual`, `auto` or `clear` for that instance. |
| list-faces | In Prepare, show supporting planes for the selected part. Read `face_review.choices` and keep the current revision. |
| highlight-face | Supply a one-based mesh triangle number. Read `face_review.pick`, `size_mm` and `warning`. The plate stays unchanged. |
| lay-flat | Place a supporting face on the bed using a one-based triangle number. One undo restores the previous mesh. |
| dismiss-faces | Leave the face panel without changing geometry. A manual selection must be completed in the window. |
| preview-rotate | Stage a rotation such as `x,-22.5` for the user to review. Requires the current revision. |
| measure | Show two or three exact placed vertices in Prepare, for example `1:3:2,1:3:1,1:4:3`. |
| measure-pick | Append a visible pick, for example `surface,720,540`. Use auto, vertex, midpoint, edge, surface or circle. |
| measure-clear | Finish the agent's measurement and return to editing. |
| resize | Set absolute dimensions of the active part in plate mm, e.g. `x=50,z=2.4`. Omitted axes retain full precision. Detaches the selected copy and can distort holes. Use in Prepare with a single selection and current target and revision. |
| preview-resize | Stage the same dimensions in **Scale → Independent**. The user can adjust, apply or cancel in the window. |
| preview-transform | Stage a transform such as `percent=130` for the user to review. Requires the current revision. |
| rotate-part | Use a plate axis and signed degrees, e.g. `z,-22.5`. Magnitude must be at least 0.001° and below 360°. |
| transform | In Prepare, one uniform size such as `size-y=60` or `percent=110`. Optionally include `rotate=90`, `up=z`, and center `x=128,y=120`. Dimensions describe the final orientation. |
| shift-inside | In Prepare, translate all parts together when `clearance.can_shift` is true. Read signed margins and `dx_mm`, `dy_mm` first. |
| nozzle-path | In Preview, send `nearest` or `lift` with the current target and revision. Inspect `nozzle_focus` and `nozzle_paths`. On a blocked replay only `nearest` is available. The view changes without an edit or an export approval. |
| shift-lifts | With the current target and revision in Prepare, send this without a value when `clearance.lift.can_shift` is true. Apply `dx_mm` and `dy_mm` to the entire plate and retain the current selection. Slice and check again. |
| compare-heights | No value. Supply the current revision. Read `comparison_height` in inspection. |
| apply-height | Supply a measured choice such as `0.16` or `0.24` and the current revision. |
| process-path | Use `show`, [`footprint`](#compare-first-layer-footprints) or `hide` with the current target and revision. Inspect `can_show_process_path` and `can_show_footprint` before choosing a view. |
| compare-process | Supply one or more of `walls=4,infill=30,supports=on` and the current revision. Read `comparison_process` in inspection. |
| apply-process-choice | Apply the measured trial with the latest revision. Slice and check again. |
| grid | Columns, rows and edge gap in mm. `3,2,8` gives six parts including the selected original. Existing overrides are copied. |
| object-order | Send the first final row, a colon and the exact ordered `selected_parts`. For example, `1:3,1` moves those two rows to the front in list order and keeps original #3 as the anchor. |
| clone-selection | Supply the exact ordered `selected_parts`, for example `3,2`. Copy the selection together on this plate. The first new object becomes active and the new rows are selected. |
| delete-selection | Supply the same exact order. Delete all selected unlocked rows while retaining at least one printable object. Inspect again for the new row numbers. |
| clone-near | Add a copy without moving existing parts. The older duplicate action rearranges the entire plate. |
| layout | All parts. Use center, row, column, align-left, align-right, align-bottom, align-top, align-x, align-y, space-x or space-y. Spacing equalizes edge gaps. |
| recipe | Apply a saved slot from 1 to 4 using `recipes.entries`, or use `reviewed` for the displayed `preset_review`. Preserves object overrides. |
| layer-view | In Preview, use `range=5,10` for an inclusive interval in one revision, or `single`, `stack`, `floor=8`, `z=2.4`, `next=visible` or `prev=bridges`. Supply the revision. Height selects the first layer ending at or above the requested mm. Searches respect visibility and instance isolation. |
| visibility | In Preview, `object` toggles isolation, `all` resets, `toggle=walls` and `solo=infill` filter groups. Other groups are skin, bridges, support, adhesion and other. Read `visibility_counts` for current-layer moves and hidden markers. |
| place | In Prepare, set the selected part’s absolute center in plate mm. Supply X,Y as a single string and the current revision. |
| select, layer, bore | One-based index. Slice before choosing layers. Check the project before inspecting measured bores. |
| turn, orient, larger, smaller, east, west, north, south | Transform the selected part |
| duplicate, remove, arrange, reset, undo, redo | Edit the plate or restore a prior edit |
| prepare, slice, prepare-project, check-project, apply-motion-limits, preflight | Prepare, preview or review the plate |
| fit, bed, top, front, left, right, zin, zout | Camera controls |
| next, prev, type, flow, speed, seams, travel, retract, contact, wall-layer, outline-layer | Inspect toolpaths and available warnings |

In a single-spool preview, read `state.deposits` for the number of extrusion moves on the current layer. A value of zero means stepping is unavailable. `state.deposit` is zero for a full layer or the one-based selected move. Supply a revision for all move actions. `slicer_inspect` also returns `deposit_detail` with the part number, feature, motion, seam flag, planned endpoints, length and width in mm. The moving part may differ from the selected object. Endpoint coordinates use the plate frame. X1C G-code Y is 2 mm lower. Selecting a move changes the view and revision, leaving undo and export approval alone. [Example and validation](validation/preview208/README.md).

Read `objects[].process` in `slicer_inspect` for the effective wall count, infill percentage and per-field override flags. The short status always shows plate defaults. When `process_pending` is true, allow the user to finish editing in the window. A committed change consumes one undo step, invalidates the slice and clears the prior review. After slicing, `objects[].usage` reports planned material volumes and peak infill layer. A missing usage record means no current measurements. `focused_object` is one-based or zero for a general camera view. See the [two-rail example](validation/process207/README.md).

For a placement, inspect `objects` to verify the part number and current `center_x_mm` and `center_y_mm`. If `placement_pending` is true the user has a drag or coordinate entry in progress. Reads still describe the last committed position. Wait for the user to finish. In Prepare, after selecting the target and obtaining a fresh revision, run `build/engineering-slicer live place 86.25,92.75 REVISION` or send `{"action":"place","value":"86.25,92.75","revision":3}` to `slicer_live` with the actual revision. Read the resulting position with `slicer_inspect`. The fields `dx` and `dy` in status are offsets. A successful move uses one undo step and invalidates the previous slice. Check again after arranging, changing geometry or adding objects because these can shift the automatic layout.

After **Compare wall contact**, read `wall_reference`. The two layer numbers can differ when support adds layers. Check `aligned` and `placement_warning` before interpreting lengths. Use `reference_visible` and `reference_segments` to confirm what the current layer shows. The overlay omits the bed plane and is unavailable above 500,000 reference wall segments. A pose warning disables the overlay and comparison jumps. A matching envelope cannot prove model identity. File selection stays outside live MCP.

After a wall comparison, inspect `wall_reference.extent_layer` and `extent_reference_layer`. These layers cover the same Z interval. `max_extent_change_mm` compares total X or Y span. `extent_gap_mm` compares the two extrema on the more displaced side of that axis. `extent_side`, `extent_farther` and `extent_point` identify the outermost centerline endpoint in plate XY. The opposite path can be at a different transverse position. The view command `wall-extent` also enables the file overlay when available. A matching span can hide a missing internal feature.

### Estimate first-layer coverage

After slicing a standard single-spool X1C plate, read `outline.contacts` in live inspection or in the CLI and headless MCP project check. A complete row reports `source_mm2`, `model_mm2`, their intersection `covered_mm2`, and the two differences `missing_mm2` and `excess_mm2`. Divide the intersection by a positive source area for coverage. `patches` counts connected model deposits in the sampled footprint. The smallest has an area, a point on a sampled interval and bounds in plate coordinates. Patches belong to individual objects. No partial scan contributes a total.

For the [bed paths](README.md#inspect-brim-support-and-skirt) view, read `outline.contacts[].bed_paths`. Use the row's part number, including when earlier objects have been excluded. Each entry in `roles` reports `role`, `strokes`, `area_mm2`, plate `bounds`, `nearest_plate_mm`, `machine_cutter_gap_mm` and signed `machine_edge_gap_mm`. The two gaps use the X1C Y shift. A zero cutter distance includes overlap. The point is the closest sampled strip corner in plate coordinates. Per-part `combined_mm2` measures model, brim and support together, counting overlap once. `added_mm2` subtracts the model. Both exclude skirt. A null `bed_paths` means there is no measured breakdown. The original model summary can remain complete.

Send `contact-role` with `"1,all"` to fit all these paths on part 1, then inspect again and use `"1,skirt"` if the skirt row exists. Check `contact_part` and `contact_role` in live inspection. Absent roles and stale commands leave the view unchanged. Use `contact-map` to restore the model comparison. Outside the bed paths view `contact_role` is empty.

For a complete row, `source_regions` counts connected areas of the original section and `missed_regions` counts those with zero model overlap. Read `region_details` for up to eight, ordered by increasing covered fraction with ties in scan order. Each has `rank`, `source_mm2`, `covered_mm2`, `missing_mm2`, `bounds`, `widest_missing_x_mm` and `at`. The point is on a sampled row, in the middle of the widest horizontal gap when one exists. Divide covered area by source area to get the fraction. Horizontal span depends on orientation. It does not measure minimum printable width.

Send `contact-region` with value `"1"` to visit the least covered region of part 1, then `"1,2"` for its second region. Check `focused_region` in the next inspection. It is null outside that view. Reinspect before each edit and use ranks through `navigable_regions` (at most 4096). When there are more regions, totals include all of them. `contact-map` restores the part. `contact-patch` addresses a separate ranking of deposited footprints.

Read `patch_details` for the first eight footprints in order of increasing area. Exact ties follow the first sampled row and then X. Each has a one-based `rank`, an `at` point on a model interval, `bounds`, `area_mm2`, `covered_mm2`, `excess_mm2` and `cutter_gap_mm`. The gap uses sampled strips and the 18 × 28 mm Prepare exclusion, without nozzle offsets or adhesion paths. A zero gap includes contact and overlap. Full totals include all patches even when the compact list ends.

On an X1C, each model patch also includes `machine.cutter_gap_mm`, signed `machine.edge_gap_mm` and `machine.nearest_plate_mm`. The first two use the same shift as Bed paths. The nearest strip corner is reported in plate coordinates. A negative edge gap indicates nominal bead overrun. The machine record is null outside the X1C workflow. These estimates exclude nozzle travel and auxiliary paths.

To inspect rank 9 on part 1 of [ContactComb.obj](examples/ContactComb.obj), send `contact-patch` with value `"1,9"`. Read `focused_patch` from the next live inspection. It is null outside patch focus. Ranks run through `navigable_patches` (up to 4096 per part). Fetch them again after slicing. A rank only identifies a footprint in that slice.

Send `contact-map` with value `"2"` for the second part. Check `contact_part` and `contact_patch`. Use `contact-patch` with the same number to fit the smallest patch. Pan and zoom stay in this view. Switching layers, selecting a move or choosing a path color scheme exits the map. The controls preserve the program, check, dirty state and undo history. `complete=false` means measurements are unavailable. `map_ready=false` leaves model paths alone in the viewport. The full report can still be available when the overlay exceeds its storage limit. After two comparable checked steps, compare the plate sums in `review_delta.before.contact` and `review_delta.after_contact` when present. Changing orientation can change the source itself.

Use `contact` for the first-layer plan view on single-spool plates. Read `outline.island_total` and `outline.island_unchecked` from `inspect`. The scan checks positive source contours against individual model stroke bounds, padded by half the planned width. It omits dry moves, supports, brim and skirt. A missed contour can be inside the combined footprint. Intersecting boxes leave contact unresolved. At most 1,048,576 stroke visits per object are tested. The full count of detected misses can exceed `island_rows`, which is capped at 64.

On a nonempty page of `outline.islands`, add the zero-based row offset to `island_start` for the one-based `first-island` value. The first page starts at 1. Read `island_focus` after the action. Use `layer` with value `2` on a multi-layer job for the same frame with the original first-layer outline. Pan and zoom retain alignment. Use `fit` to exit. A missing contour already represented by the worst edge links through `review-focus` with `outline`. Otherwise use the `islands` finding when present. Always use the current target and revision.

Use `outline-layer` for the worst missing edge or first finding. Check `outline_focus` and `outline_total` after navigating. A skipped loop marker identifies a vertex of the loop. A missing edge reports a projected extent along one axis. These controls change only the view. A new slice can change the numbering.

Local file comparisons use the same job slot as [other comparisons](#follow-a-comparison). The local CLI waits for `compare-file` or `compare-walls`. Append `-start` to return as soon as the job queues. The window loads and compares the reference on a worker. Read the matching job ID, `stage`, `elapsed_ms` and `phase`. File paths stay out of `slice_job.value` and both file selection commands stay outside live MCP. Use `compare-cancel` with the current revision and target. A failed or cancelled attempt preserves the last completed report.

### Choose a reference plate

After the first job completes, check `reference_plates` and `reference_kind` in status. A nonempty list means the file is ready for a choice. Any comparison still displayed comes from a previous job. Select by source number using the current target and revision. Live MCP can choose among the numbers the user opened locally. It cannot specify a reference path. Follow the second job and inspect `comparison.source_plate` for G-code or `wall_reference.source_plate` for contact. A zero means there was no explicit selection. Cancelling, leaving Preview or changing tabs releases a pending choice.

For offline inspection, list the reference first. Then supply both the source number and a raw G-code or single-plate candidate.

```sh
build/engineering-slicer reference-plates Reference.3mf
build/engineering-slicer reference-plates Reference.3mf --source-plate 5 \
    --candidate Current.gcode.3mf --compare-walls true
```

In offline MCP use `reference_plates` with `model`, then add `source_plate`, `candidate` and optional `compare_walls`. Both paths are relative to the MCP root. Listing returns the source numbers without verifying every checksum. Selection checks the chosen member and reports `program.exact`, the two program hashes and the first differing byte. A byte mismatch returns CLI status 1. Read `walls.aligned` and `walls.placement_warning` separately. Use `verify` to compare every named program. The single-plate `compare-walls` command refuses multi-plate input.

Read `comparison.reference_sha256` for a single reference program. When both reports exist, `reference_pair` is `same`, `different` or `unknown` according to the reference programs. An empty string means at least one report is absent. An uncertain or different reference hides any active wall overlay. Inspect `reference_visible` and `overlay_available` before using `reference-walls` to change visibility. An exact match against one reference cannot certify a different program.

After **Compare G-code** or `live compare-file`, inspect `comparison` using `live inspect` or `slicer_inspect`. An empty status means there is no comparison for this preview. Check `status` for byte equality (`exact`) before looking at layer and deposit. Decimal strings preserve small extrusion differences. Missing axis words stay blank. The locator uses positive XY extrusion moves in marked relative-extrusion layers. It can miss changes in unmarked programs. MCP never receives the reference file path, feature comments or raw reference lines. The optional G-code listing comes only from the active slicer output. A slice-changing edit clears the result. Switching tabs without editing preserves it.

After a manual export or verification, `slicer_inspect` and `live inspect` show the latest `file_check`. The status is empty before any check, `archive` for the exact 3MF saved from this review, `program` for matching G-code without a confirmed archive match, and `failed` for rejected files. Inspect the hashes and `viewer_verified` separately. These results describe the last readback. Later changes on disk require another check. Review geometry warnings even when the saved file matches. File destinations and confirmation stay in the window.

## Measure in Prepare

Read the current target and revision first. The live `measure` action and the `measure` string on the headless MCP `plan` tool accept the same one-based `part:triangle:corner` references as the CLI. Corners 1–3 follow the mesh triangle order. Verify the same input and placement before replaying references. Reloading or editing a mesh may renumber its triangles.

```sh
build/engineering-slicer plan examples/Post.obj --orientation z --plate supertack \
  --measure '1:3:2,1:3:1,1:4:3' | jq .measurement
```

For on-screen picks, send `measure-pick` with a mode, X and Y on the 1440 × 1080 model canvas, measured from the top left. The next pick after C restarts at A. Coordinates depend on the camera. Use **Circle** near a visible circular edge, on the material side. Read `state.measurement` in inspection. It contains the placed coordinates, snap kind and triangle for each point, B minus A in `delta_mm`, A–B distance, angle at B, parallel plane spacing or angle, and the nearest gap for parallel circles when available. Each circle has a fitted `diameter_mm`. The geometry describes the model before extrusion.

Measure advances the window revision and leaves the document history intact. The agent can finish its own measurement with `measure-clear`. A manual pick or mode change hands the measurement to the person at the window. Wait for them to finish before editing. Pause and the usual target and revision checks still apply.

## Preview a mirror

Select the visible, unlocked objects in Prepare. With `selected_parts` equal to `[2,1]`, end a live batch with `{"action":"preview-mirror","value":"x,2,1"}`. Use the actual numbers even when every object is selected. A wrong order or a collision rejects the proposal. Direct `mirror` remains available for immediate edits and offline replay.

Check `mirror_pending` in status. In inspection, read `mirror_proposed`, `mirror_axis`, `mirror_original`, `mirror_problem` and `mirror_targets`. Targets are paged with the object list. Match each target by `number` to compare its `center_x_mm` and `center_y_mm` with the current object. A single reflected object keeps its center. Z reflections also preserve XY.

The user can orbit, compare views and switch axes. Choosing a different axis makes it a manual draft. The live connection can inspect but cannot apply, cancel, undo or modify the plate during review. After the user applies or cancels, refresh the target and revision. Apply changes the editable input and needs a fresh slice. Cancel leaves the document and history intact.

## Preview a transform together

Select one part in Prepare. Read its target and current revision. To show a proposal, end a live batch with `{"action":"preview-rotate","value":"z,75"}` or `{"action":"preview-transform","value":"percent=130"}`. The preview actions use the same input formats as the immediate edits `rotate-part` and `transform`. Keep the immediate actions for changes you intend to commit directly.

With **Objects** open, a successful `select`, `select-parts`, `select-group`, `clone-selection` or `object-order` brings the active name into view once on the next layout. A new revision, document switch or ongoing drag cancels that request. Scrolling alone leaves the revision and selection unchanged.

For [reordering](README.md#reorder-objects), use a proper subset of unlocked, visible objects. The destination counts rows after removing the selection. In a three-part list, `1:3,1` produces original rows `[1,3,2]` and returns selected parts `[2,1]`. A live request needs the current target and revision. Inspect again before using any row numbers. Headless plate actions take explicit members and leave the first supplied member active. Unchanged order is refused. Reordering invalidates the last check.

For [selection copies](README.md#clone-or-delete-a-selection), read the current target, revision and `selected_parts` after selecting the originals. Send `clone-selection` with the numbers joined by commas. Read the returned `selected_parts` before deleting or moving copies. Stale revisions, reversed selection order and the shorthand `all` are rejected. Headless plate actions instead take explicit one-based rows from the preceding step. For example, on a three-object plate `[{"action":"clone-selection","value":"3,2"},{"action":"delete-selection","value":"4,5"}]` creates two copies and then removes them.

To change dimensions independently, use `{"action":"preview-resize","value":"x=50,z=2.4"}`. The proposal uses the committed plate orientation. For example, Y stays exact even if the field rounds its displayed value. The live tool is `resize`. The direct action `resize` creates a new mesh for the selected copy and cannot join an atomic edit group. Each requested dimension must be 5–1000% of its current size and satisfy bed, height and clearance checks. Review fit after applying, since the round-hole analysis can omit stretched features.

Read `state.handle_preview` in inspection for the tool, proposed flag, drag state, value, dimensions in mm and any warning. The ordinary object list still describes the committed plate. A proposal advances the window revision while leaving the document and its history intact. The user can adjust it and choose Apply or Cancel in the window. The app rejects further live edits until the user finishes. Read the current state again before proceeding.

## Replay plate edits offline

For CLI plan and export, use `--plate-actions` with a JSON array of up to 32 ordered steps. For the equivalent headless MCP tools, supply the array as `plate_actions`. Start on part 1. Available actions are duplicate, arrange, select, filaments, rename-object, reset-object-name, flip-object, flip-linked, transform, resize, mirror, turn-parts, align-parts, place, merge-objects, split-objects, object-process, grid, clone-near, clone-selection, delete-selection, object-order, layout, shift-inside, shift-lifts, group-objects, ungroup-objects, print-objects, object-lock, arrange-pin, auto-arrange, adhesion, fit-adhesion and remove. Headless `object-lock`, `arrange-pin` and `align-parts` take explicit object numbers independent of selection. The first member of `align-parts` becomes active. For an atomic live edit, select one object and pin its number before arranging. Invalid edits reject the job. A live batch keeps successful earlier steps. Check `mirror_pending`, `transform_pending`, `alignment_pending`, `grid_pending` and `recipes.pending` in live inspection and let the user finish those edits.

When `clearance.inside` is true, read `clearance.lift` for a separate estimate of space for a circular nozzle lift. On `attention`, report the one-based `part`, `edge`, available `margin_mm` and `shortfall_mm` against the 2.5 mm reserve. A positive `blocked_by` identifies a locked or pinned object. Keep those constraints in place. If the user wants the suggested correction, use [shift-lifts](validation/everyday218/README.md#check-lift-clearance) once. Preview, experimental jobs and plates that need rearranging have no automatic correction. Only motion replay can check the generated paths.

After slicing, read `nozzle_paths` in live inspection. When `blocked` is true, `nearest` describes the command that stopped the model replay. When `complete` is true, `nearest` covers all model moves and `lift` covers circular lifts if `circular_lifts` is positive. If both flags are false there is no result. A completed replay alone does not authorize export. Check `state.checked_export_available` separately.

Each site reports one-based `layer`, completed deposits on that layer in `after`, command, endpoints and I/J offset in printer XY millimetres, `edge`, signed `margin_mm` and `point_mm`. When `corner_box` is true the point is the conservative arc bound used for the cutter test. A unique matching motion event can be selected on a complete trace. Offline X1C archive inspection recomputes `x1c_audit.motion.nozzle` from G-code.

```sh
steps='[{"action":"transform","value":"rotate=90,size-y=60"},{"action":"object-process","value":"walls=4,infill=32.5"},{"action":"grid","value":"3,2,8"},{"action":"select","value":"5"},{"action":"object-process","value":"plate"}]'
build/engineering-slicer plan examples/bolt-rail.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --plate-actions "$steps" --measure-paths true
```

### Check nested parts

Use `clone-selection` with `1` on the single centered Z-up elbow. Inspect the original at (128, 128) and the linked copy at (162, 162) mm. Expect `clearance.projected_pairs` of 1. The same fallback applies to `clone-near`, `plate-send` and `plate-move` on a standard single-spool SuperTack plate with supports off. Skirts and None, Auto or Outer brims are eligible. The search tries a single translation for the entire selection. It can miss a fit. Undo before trying the rotating example.

On the [large elbow](examples/NestingElbow.obj), use `duplicate`, then `auto-arrange` with `4,rotate`. Inspect `objects` for centers (128, 110) and (128, 146) mm and two quarter turns on the second elbow. `clearance.projected_pairs` counts pairs whose spacing needed a projected check. It is a count, independent of the requested gap. The normal 2 mm floor still applies to later moves. For this pair, placing the selected second part at (128, 143.99) must fail without a revision change. Slice and check the actual toolpaths before export.

For a wider first layer, request `adhesion` with `brim=outer,width=2,gap=0.1,skirts=1,distance=2` on the compact pair in Prepare. The unchanged positions are too close. To allow movement, use `fit-adhesion` with that same value and the current revision and target. Inspect `clearance.projected_pairs` and `clearance.projected_gap_mm`. Expect one pair and an 11.4 mm process minimum. This field reports the model spacing required by the settings. The generated skirt and brim paths are checked separately. Undo restores both the settings and layout.

## Arrange and check a mixed plate

Use a new temporary directory for the editable project. This exercise needs the local X1C profiles.

```sh
app=build/engineering-slicer
out=$(mktemp -d)
steps='[{"action":"fit-adhesion","value":"brim=none,skirts=1,distance=3,first-speed=35,first-fill=50,supports=off"},{"action":"select","value":"2"},{"action":"object-process","value":"walls=4,infill=30"}]'
"$app" export examples/bolt-rail.obj --machine x1c --orientation z --add examples/coupon.stl --add examples/Post.obj --plate supertack --limit-flow true --limit-wipes true --plate-actions "$steps" -o "$out/mixed.3mf"
"$app" check-project "$out/mixed.3mf" --plate supertack
```

For headless MCP `plan`, use the same model, `add` array and `plate_actions`. Set `compare_process` to `walls=3` to inspect the original program in `comparison_process.baseline`. For the native window, open the editable project, then slice, check, choose layer 1 and press **Peak flow**. The marker and filtered extrema cover the entire selected layer independent of the scrubber. Travel moves and tower paths are excluded.

Adhesion dimensions use mm. Brim choices are `none`, `auto` and `outer`. Outer requires a convex contact outline, supports off and a width of at least 1 mm. The maximum width is 30 mm. Gap is 0–3 mm. Skirts accept 0–10 loops at a distance of 0–20 mm. Initial speed is 5–50 mm/s and initial fill is 5–105 mm/s. The standard support switch takes `on` or `off`.

Live status includes `active_sources` for distinct meshes used by the current plate, `mesh_sources` for the entire retained pool including the current plate, and `retained_faces` for the total faces in that pool. Two linked parts use the same mesh. Undo keeps sources that a redo could need. A committed branch releases any source that no retained step can reach. Use the input digest for identity. Source positions within the pool can change.

In `inspect`, pair `timeline.changes` with `timeline.steps` by step number. Each summary describes one representative difference from its retained predecessor. An empty summary means there is no predecessor or no supported difference. Use the step label for authorship and the edits list for groups. A mesh dimension refers to the source bounding box in millimetres. Instance scale, rotation and bed placement are separate. XY offsets refer to the arranged or imported position.

For a detailed comparison, use `live history-detail STEP REVISION TARGET` or the read-only MCP tool `slicer_history`. Supply a positive step from the timeline with a retained predecessor. The response includes `previous`, `step`, the actor label, `target`, `revision` and `fields`. Each field has a key, label, unit, before and after strings, and a one-based object number or zero for plate-wide settings. The direction stays the same after undo. This request does not move the history cursor.

With fixed up axes, `center` gives XY bed coordinates in millimeters. If either layout uses automatic orientation, `offset` gives the saved XY shift instead. Mesh numbers refer only to the retained pool. When `inventory` is true the order or membership changed or the two lists need separate review. A full permutation such as `[2,1]` records a reorder. For a tracked change, `from_rows` lists one previous row number per resulting object, in order. A zero means a new object. In `[2,0]` the old second object became #1, the new #2 was added and the old #1 was removed. The `removed` field uses the previous number. The `added` and `row` fields and the survivor's setting changes use the resulting number. A clone always counts as new. For an older inventory with an empty map, read `prior-row` and `next-row` independently. An ordinary edit with unchanged membership has `inventory: false` and an empty map. Treat each map as local to one transition on one plate. Support paint reports counts, and mesh comparisons report changed sources, bounds and face counts. This view does not describe every triangle, intermediate action or experimental setting.

The live `timeline` lists retained plate steps, the current number and the last clean step. Creating an edit from an older step drops the redo branch. The latest window `revision` is still required after a jump. History is local to the open document. A saved 3MF stores the current plate. The live interface cannot confirm closing, save files or discard the document.

## Cut one copy horizontally

In `live inspect`, check `can_cut` and the selected part. When `cut_pending` is true, let the user finish entering the height. The plane is an absolute height in mm above the plate. Use plain decimal notation with up to three fractional digits. Keep one piece with `lower` or `upper`. Append `-flip` for a half turn around plate X. Each retained piece sits on the bed with its own XY center preserved. To split into two objects, use `both`, `both-lower`, `both-upper` or `both-flip` to flip neither, just the lower, just the upper, or both. The lower retains its part number. The upper is appended at a free location. Its number, size and center are in `second_part`, `second_size_mm` and `second_center_mm`. A cut makes a new mesh with orientation and scale baked in. Linked copies stay unchanged.

A nonempty `cut_tip` on a sliced plate suggests a lower cut at the last deposited layer of the selected part. A suggestion can fail. The cut may cross a vertex, the remaining model may be too thin, or another part may have skipped sections. Run `check-cut` and inspect `cut_review.available`, `removed_mm`, `size_mm`, `omitted`, `missing_planes`, `short_mm`, `isolated_mm`, `opening_attention` and `message`. The original plate and paths remain active. Apply only the reviewed change. A single retained piece discards the opposite end. Then slice and check again. Confirm the program matches the trial digest. Neither step writes a project or sends a job to the printer.

Headless `plan` accepts `compare_cuts` and optional 1-based `cut_object` after plate edits. With the CLI use `--compare-cuts both,3.8 --cut-object 1`. Trials leave the reported plan unchanged. The first row favors a checked replay, then fewer opening and outline concerns, less isolated wall length and shorter estimated time. Review all warnings. [Reproduce the split rail](validation/split217/README.md).

For headless plan or editable export, use `{"action":"cut-part","value":"upper,3.8"}` inside `plate_actions`. This changes the working copy directly and has no access to the live document. Check the resulting project separately. [Run the examples](validation/cut216/README.md).

## Inspect a missing tip

On a sliced plate, read `tips.planes` and `tips.parts`. Each part has a first ID and counts of trimmed and empty top cuts. Supply a one-based ID to `tip`. The view jumps to the affected part's last deposited layer. Read `tips.selected` for the cut height, last deposition height, contour count, bounding span and center in plate mm. The pink overlay follows the camera. A large contour can have `complete=false`, in which case only the bounds center is marked. Use `tip` with value `0` to hide it.

On an ordinary single-spool X1C SuperTack plate, run `nearby-angles` for 36 small rotations or `wider-angles` for 20 larger rotations with the latest revision. Each uses the selected part, including objects made of several positive solids. Switching screens discards previous candidate checks. The screen ranks at most eight candidates by the smaller of their two end section areas, divided by 1 + 0.1 times the absolute angle in degrees. The screen ignores intermediate layers. It cannot establish adhesion, support access or final part tolerances.

Run `check-angle` for one pending row or `check-angles` for all pending rows. Each trial slices and checks a copy. The plain actions wait for the worker while the window stays interactive. Append `-start` to either screen or check action to return immediately. Follow `slice_job.id`, `part`, `stage`, `candidate` and `candidates`. `row` is the one-based index in `angle_review.candidates`. Once all checks finish, the sidebar lists available choices first. The printed numbers and command arguments keep their original indices. It can differ from the progress counter when a previous check finished. Cancelling before publication drops the whole new batch and preserves earlier checked rows. Read the current revision again before applying a result.

To compare a hole, check the original plate, select its one-based `bore` ID and run the angle screen. Verify `angle_review.opening_id`. Each checked candidate can return `openings` with the original IDs and the limiting paths. The values `current_mm` and `trial_mm` include removable material. Compare `current_model_mm` and `model_only_mm` to exclude it. The trial uses conservative bead envelopes along the rotated axis. An empty list means the comparison is unavailable. An available rotation can still narrow an opening.

After `apply-angle`, slice and check again. On an exact match to the trial program, inspect `angle_limits` and send `{"action":"angle-limit","value":"6"}` for source ID 6. This selects a layer and deposit in Preview. IDs here belong to the original orientation. The new vertical opening list is independent. The links last through this edit in the current session. Undo, a further geometry or process edit, or reopening the project requires a new comparison.

Compare `angle_review.current_contact` with the chosen candidate's `contact`. Both refer to the same one-based part. The current value needs a sliced plate. The trial value needs a completed slice and can exist on a held row. A null value means no complete measurement. Check `available` independently. The desktop shows sampled first-layer footprints on a common scale. Live inspection returns measurements only. For positive `source_mm2`, the percentage covered is 100 × (1 − `missing_mm2` / `source_mm2`). The model area includes `excess_mm2` outside that first cut. Patches count connected areas of model extrusion.

Inspect `missing_planes`, `short_mm`, `short_layer`, `skipped_loops`, `rebuilt_layers`, `opening_attention` and `message` even when the result is available. `isolated_mm` is total isolated length and `longest_mm` is the longest span. Unresolved clearance holds the trial. Read `unresolved_layers` and `first_unresolved_layer` before choosing another row. Any omitted top section on the trial plate prevents application. Use `apply-angle` to take a checked choice. The next project check compares the program to the trial hash. Repeat the screen to refresh results after a change.

Headless `plan` uses `--angle-choices 1` or MCP `angle_choices: 1` for part 1 after earlier edits. Add `--wider-angles true` or MCP `wider_angles: true` for wider rotations. Include `--measure-paths true` or MCP `measure_paths: true` to obtain current contact. The geometric screen leaves candidate contacts null. Use the returned rotation in a `rotate-part` plate action, export an editable copy and run `check-project` on it. [Reproduce the wedge trial](validation/tip214/WEDGE.md).

Headless `compare_opening` accepts a relative editable `model`, an integer `opening`, a `rotation` such as `x,90` and optional `expect_sha256` from the original `check_project` program. It uses the saved settings, reevaluates a single X or Y rotation up to 90° and writes no files. Read `measured`, `trial.openings`, `trial.available`, `trial.message` and `trial.program_sha256`. Use the [CLI example](validation/everyday218/README.md#track-a-stepped-opening-through-a-rotation) to compare the same trial.

## Pick a visible path

Inspect the current target and revision. In single-spool Preview, `anchor` gives the projected midpoint of the selected path or event, or null if unavailable. Its origin is the top left of the canvas. Decimal coordinates must satisfy 0 ≤ x < 1440 and 0 ≤ y < 1080. Use `pick-path` with a value like `720,540`. Inspect again to read `deposit_detail` or `motion_events.event`. An anchor is a location. On overlapping lines, seam rings and stationary markers have priority. Use a numbered jump to guarantee identity.

Picking follows the visible portion of the active layer. To check a midpoint again, send `full-layer`, then use the new revision and the same point if the camera, filters and layer are unchanged. A miss leaves the revision and cursor intact. Use the actual desktop viewport bounds to map a pointer, excluding the panels and sliders.

The inspection's `seams.total` counts starts on the whole layer under the current object and feature filters. `selected` is the one-based visible seam index or zero. `previous` and `next` are original extrusion numbers, with zero at a boundary. From the whole layer they point to the last and first starts. A successful jump sets `state.seams` to true and leaves the document and undo stack unchanged.

## Step through Preview in G-code order

Inspect the intended window and use its target and latest revision for each command. In single-spool X1C Preview, `state.sequence_total` counts all model motions on the active layer. Zero indicates that this control is unavailable. `state.sequence_position` reports the one-based step even with separate sliders. Zero means the full layer.

The `motion_commands` field of live inspection follows the current selection in G-code mode. It is null when the mode is off or the trace is unavailable. The listing contains only motions from the local slice. A listing includes `layer`, `total`, `selected` and up to five `rows`. Each row has the layer step `number`, motion `kind`, emitted `line` without comments, modal `feed_mm_min` and `hidden` flag. Step numbers include hidden paths. A wipe's feed describes XY motion. Its retraction rate also depends on filament length and path length. For the archived counterpart read `archive_preview.motion_commands` from offline `inspect` with `handoff`, `archive_layer` and `archive_move`. The archive has no live filters.

1. Send `sequence-on` to enable both motion overlays and switch the bottom slider to G-code order. Check `state.sequence_mode`.
2. Use `sequence-next` or `sequence-prev` to step through visible motions. From All they start at the first or last respectively. Send `sequence` with a string such as `"17"` for an exact visible position. Hidden and out-of-range targets are rejected without advancing the revision.
3. Inspect `deposit_detail` for an extrusion or `motion_events.event` for an intervening motion. In G-code order, event 9 after extrusion 8 occupies position 17. The numbers count motions within the layer, excluding comments and setup lines.
4. Use `full-layer` to keep the mode and clear the selection. Use `sequence-off` to keep the selection and overlays while returning to separate controls. These view changes preserve checked bytes and undo history.

### Play visible motions

In an idle single-spool X1C Preview, send `sequence-on` first. Use `slicer_live` or the live CLI with the latest target and revision. Read `sequence_rate` (default 5 steps per second), `sequence_playing`, `sequence_position` and `sequence_total` from status. The window also reports `sequence_scope` and `sequence_next_layer`. The next layer is the one-based layer of the next scheduled motion, including when it stays on the same layer. Zero means playback is stopped.

| Action | Effect |
|---|---|
| `sequence-scope` | Supply `"layer"` (default) or `"plate"`. Plate playback can continue through later layers. Switching back to layer at its final visible command stops playback. |
| `sequence-rate` | Supply the string `"1"`, `"5"` or `"10"` to change the review rate. During playback the new interval begins at the current step. |
| `sequence-play` | Select the next visible command immediately. From All, select the first. Fails if already playing or no next step exists. |
| `sequence-pause` | Hold the current command while running. |
| `sequence-restart` | Begin again at the first visible command, including during playback. |

Omit the value for play, pause and restart. Each automatic advance increments the window revision. Fetch status again before sending another command. If a revision becomes stale, check the target, layer and current step before deciding whether the action still applies. For precise inspection at a known position, use `sequence` instead. A manual scrub, layer change, Pause AI or an unrelated revision interrupts the timer. Playback stops on the last visible command in scope. In plate mode, a layer with no visible commands is skipped. An incomplete motion trace stops the search. Restart begins at the current layer in either scope. Rate and scope are local to the window. Automatic advances add no activity or Undo entries and leave the checked input intact.

## Follow motion commands

Inspect the current target and revision before selecting an event. In single-spool X1C Preview, check `motion_events.ready` and read `total` for this layer. With no event selected, `selected` is zero and `event` is null. Send `event` with a one-based number. Use `event-next` or `event-prev` with the updated revision. At a boundary or on a filtered target, a rejected step preserves the selection. A change of layer, an extrusion jump or a process edit clears it.

The event's `after` field counts extrusions already completed on this layer. It can be zero. While stepping events, `state.deposit` is that same position and `deposit_detail` is null. Multiple commands may follow one extrusion. Use `motion_events.selected` to distinguish them. `counts` covers the entire layer. `event_counts` covers all layers. A wipe or retraction follows the departing path's visibility, a prime follows its destination and a travel or lift requires both paths visible.

Coordinates in `from_mm` and `to_mm` use the X1C machine frame. Ignore the position if `known` is false. The plate display adds 2 mm to Y. `i_mm` and `j_mm` are arc offsets. `extrusion_mm` is the signed filament change. `feed_mm_min` is the active commanded feed. A `lift` can also lower Z. A `travel` can move Z together with XY.

Offline MCP `inspect` accepts `x1c_audit` set to true, a one-based `event_layer` and optional `event_start`. Follow `motion_events.next` until zero. Compare the archive digest in `x1c_audit.program_sha256` with the live program before matching individual event numbers. `estimate` reports the same totals in `stats.event_counts`. Viewing events does not approve or export the project.

## Compare Preview metrics

Send `line-width` in Preview. On the current inspection page, `path_metrics.width_min_mm` and `width_max_mm` describe the filtered layer. Use `narrowest_move` and `widest_move` only when nonzero. The values are one-based in the unfiltered sequence. After `peak-move` with value `widest`, compare `path_metrics.selected.width_mm` with `deposit_detail.width_mm`. An empty filter leaves the move cursor untouched. The prime tower has no seekable move number. `height_mm` is thickness, independent of `layer_z_mm` or the position of the bottom slider.

For a cooling review, read `cooling_seconds` and `minimum_speed_mm_s`. Use `set` with `cooling-seconds=8` or `minimum-speed=20` to adjust the global process, then slice and check again. Each change requires the current target and revision. Zero seconds disables slowdown. The time target and floor leave the fan commands alone.

In `slowdown`, `path_metrics.slowed_moves`, `max_slowdown_percent` and `slowdown_move` respect object and feature filters. A zero `cooling_limit_mm_s` means there is no layer cap. With no visible slowed deposit, `peak-move` with value `slowdown` fails without moving the cursor. Otherwise compare `selected.before_cooling_mm_s` with `selected.speed_mm_s`. For a timed job, `below_target_layers`, `shortest_seconds` and the one-based `shortest_layer` cover the entire plate. Use `layer` with that number to seek. Ignore zero or missing times.

Read `layer_fans` in live inspection, `stats.layer_fans` in the estimate or `x1c_audit.layer_fans` in an audited X1C archive. Each row represents one layer in print order. When `known` is true, multiply `part_pwm` or `aux_pwm` by 100/255 for percent. Ignore both numbers when false. Unsupported estimates have no fan series. A live client should allow up to 512 KiB for an inspection reply.

For a timed Preview, `layer_seconds[0]` is layer 1. Add the array to `non_layer_seconds` to recover `estimated_seconds`. The layer clock includes approach motion and waits within layer boundaries. The feature clock groups the same duration by activity. Do not add the two clocks together. The preparation category can include approach inside the first layer.

Use `estimate` on the editable project for `stats.layer_seconds` and `stats.non_layer_seconds`. For a checked X1C archive use `inspect` with `x1c_audit` set to true. Compare `x1c_audit.program_sha256` with the current check before comparing its `layer_seconds`, `non_layer_seconds` and `estimated_total_seconds`. An empty array indicates unavailable timing.

## Set speeds on a part

Select one unlocked copy on a standard single-spool X1C SuperTack PLA plate. Inspect `objects[].process` for `outer_mm_s`, `inner_mm_s` and `sparse_mm_s` with the corresponding `custom_outer`, `custom_inner` and `custom_sparse` flags. The `inspect` response counts copies with any explicit speed in `speed_overrides`. An explicit match with Global is still an override. The same limits apply as for height ranges.

Send `object-process` with `outer-speed=24,inner-speed=34,sparse-speed=44`, then `height-range` with `4-8:outer-speed=20.5`. Slice again. With the current target and revision send `object-speed` with `inner` and inspect `speed_detail`. Expect `speed_source` to be `object`. A range overriding only the outer wall leaves the inner wall under part control. For `range-speed` with `1,outer` expect `height-range` and a part target in `object_mm_s` of 24. A zero `object_mm_s` means no explicit part target for this move. See the [CLI example](README.md#change-speed-on-one-copy).

## Edit a height range

Select one unlocked, printable part and inspect its current target, revision and `objects[].height_ranges`. Each row has a one-based `number` in ascending Z order, `low_mm`, `high_mm`, inclusive `first_layer` and `last_layer`, effective `walls` and `infill_percent`, `custom_walls` and `custom_infill`. In Preview, `active` follows the upper layer slider. The part's ordinary settings remain under `process`.

Use `height-range` to add or replace settings for a band. Supply heights in mm with up to three decimal places. The low limit includes the layer center and the high limit excludes it. Enter 1–16 wall loops, 0–100% infill or local speeds. A missing field inherits from the part, including when replacing a range. Zero infill explicitly disables sparse fill. Existing ranges shift in the list when a lower range is inserted. Inspect again before editing by number.

For speed alone, send `height-range` with `4-8:outer-speed=20.5,inner-speed=30,sparse-speed=40`. The three fields are independent, in mm/s, and accept 5–200, 5–300 and 5–270 respectively. Leave fields out to inherit. Inspect `outer_mm_s`, `inner_mm_s`, `sparse_mm_s` and the corresponding `custom_outer`, `custom_inner` and `custom_sparse` flags in the range row. First-layer settings still apply on layer 1. The [checked example](validation/everyday218/README.md#check-speed-overrides-on-one-post) measures the interaction with cooling.

After slicing, send `range-speed` with `1,outer` and inspect `speed_detail`. For a range speed, `range_number` identifies its source and `global_mm_s` records the plate setting. Compare `target_mm_s` and `command_mm_s`. When `setting` is `height-range` or `object-process`, `speed-setting` opens Objects on that part. A later limit such as cooling can point to a different control. Each jump needs the current target and revision. If the feature has no matching extrusion, the cursor stays put.

For the [post example](README.md#reinforce-a-height-range), send this array as the JSON string value of `atomic`, or review it first as a proposal. For offline commands use `--plate-actions` or the MCP `plate_actions` array.

```json
[
  {"action":"height-range","value":"4-8:walls=4,infill=45"},
  {"action":"height-range","value":"3.8-4:infill=100"}
]
```

The second row entered becomes range 1. The entire group fails if the ranges overlap. After slicing at 0.20 mm, use `layer-view` with `range=21,40` to inspect the extra walls, then `range=20,21` to inspect the transition. Recheck warnings. Keep modified projects separate from Studio reference comparisons.

## Paint individual triangles

For `paint-seam` and `paint-support`, use a comma for a connected flat patch or `@` for exact triangles. For example, `prefer,5` fills a side of the Post and `prefer@5` marks just its fifth source triangle. `enforce@13,14` paints two triangles of the ledge as one edit. `erase@13` removes one. Supply one-based source IDs in strictly increasing order. Inspect the current object and pass the latest target and revision. Each live paint value can use up to 8,192 bytes. Every face must qualify for the chosen mode. An invalid face rejects the whole edit.

The equivalent CLI and offline MCP forms include the object number, as in `1:manual;1:enforce@13`. The [headless example](validation/everyday218/README.md#verify-individual-triangle-paint) checks the paths in machine coordinates. These commands address explicit IDs independently of the camera. The [native brush](README.md#brush-individual-triangles) collects IDs from visible pixels. A manual painting session blocks agent edits.

## Paint exterior seams

Inspect the selected part and its source faces, then bind the target and revision. Use `paint-seam` through live CLI or `slicer_live`. A connected flat side can span several triangles. For example, with [Post.obj](examples/Post.obj) Z up, this click prefers source faces 5 and 6.

```json
{"action":"paint-seam","value":"prefer,5"}
```

Refresh the revision after each edit. Inspect the object's `seam_preferred_faces` and `seam_avoided_faces` totals. The first 64 marks appear in `seam_paint` in source order with `block` true for Avoid. Slice and check, choose a layer, then use `seam-next` and inspect `deposit_detail.from_mm` on the outer wall. Preview coordinates are in plate space. The saved X1C Post fixture has a −2 mm Y offset. Verify the saved moves in machine coordinates.

For offline plan, slice, estimate, export, package and benchmark requests, use `seam_paint` with ordered object and source face numbers such as `1:prefer,5;2:avoid,5`. One request can include up to 256 commands in 8,192 bytes. The sequence is validated together with any support painting. Keep painted projects separate from Studio comparisons. The [brush guide](README.md#paint-a-seam-on-one-part) covers how conflicting marks and transforms work.

## Paint support

Bind the target and revision after inspecting Prepare. Verify the selected part, its print and lock status and the current orientation. A surface measurement reports a part and source face number. Close the measurement and inspect again before editing. Check `objects[]` for `support_manual`, `support_blocked_faces`, `support_enforced_faces` and `support_paint`. The list is capped at 64 entries in ascending source order. The counts cover all triangles. An open manual painting tool owns the draft and blocks AI edits.

```json
{"action":"paint-support","value":"block,45"}
```

One edit fills the connected coplanar underside of the selected object. Painting the same patch again in a different mode replaces its previous marks. One Undo restores the previous set. Erase removes the selected patch. Clear also returns to automatic mode and works while support is disabled. Manual uses enforcers only. On the [bracket](validation/everyday218/README.md#keep-a-bore-clear), use `manual` then `enforce,33` for the ledge alone. Slice and check anew. A mark does not guarantee an extrusion.

The offline MCP argument `support_paint` and CLI option `--support-paint` use a single string such as `1:manual;1:enforce,33`. Object numbers are one-based after layout edits and before excluding disabled rows. Invalid sequences fail as a unit. The limits are 256 edits per request, 8,192 characters, 8,192 marked faces per object and 24,576 per plate. Keep painted projects separate from Studio reference comparisons.

## Choose a contact face

Use `list-faces` then `highlight-face` on an ordinary single-spool plate in Prepare. Inspect `face_review` before applying. The user can also pick a triangle directly in the window. The list includes up to eight candidate planes. The search has a bounded budget and may omit a useful face on a dense model. Each entry gives a representative triangle number, estimated coplanar area in mm² and an outward normal in plate coordinates. These areas exclude empty space inside holes. They describe mesh geometry, not first-layer plastic coverage or adhesion.

The window refuses AI edits during a manual selection. Use `dismiss-faces` to close an AI selection without committing. After an edit, refresh the choices with the latest revision. Triangle numbers can change as the mesh is rotated or reloaded. Each new mesh consumes part of the retained geometry budget. Save and reopen the editable project to drop unreferenced meshes if you reach the limit.

Headless `plan` takes `--face-choices 1` or MCP `face_choices: 1` for part 1 after any requested edits. Use `lay-flat` and `rotate-part` in `plate_actions` for plan and editable export. Reproduce the same input and preceding actions when using a returned face number. See the [angled rail example](validation/face213/README.md).

## Compare layer heights

```sh
build/engineering-slicer plan examples/bolt-rail.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --compare-heights true
```

For headless MCP use `plan` with `compare_heights: true` and the same settings. Run reference and process comparisons separately. In a live window use `compare-heights` and inspect the result before applying. The comparison leaves the plate, undo history and existing project check intact. A complex plate can take several seconds.

Read `comparison_height.choices`. Check `measured` and `reason` before using a row. Each measured row contains an `estimate` with program hash, time, material and warning, plus a `parts` list. A positive `residual_mm` means the final planned layer sits above the model top. This value excludes real-world shrinkage and printer error.

With the upright 8 mm rail, the three choices give 50, 40 and 33 layers respectively. At 0.24 mm the last plane is at 7.88 mm. The result keeps five top and three bottom layers by default. The separate [Studio study](validation/height212/README.md) varies the shell counts too. To change the live plate, use `apply-height`, then `slice` and `check-project` with successive revisions. Compare `state.program_sha256` to the chosen estimate and review warnings. One undo restores the previous height.

## Move a selection

Read `selected_parts`, `selected` (anchor), `moving_parts` and the object centers before editing. Numbers are one-based. Use a fresh target and revision for each step. A single `place-selection` or `nudge` creates one undo step. The camera, Move tool and part selection change the window revision without changing the project. The selection is temporary. Recheck it after slicing, history changes, or edits to the plate. Select one part with `select` before editing its individual settings.

On three stacked copies of the example rail, try `select-parts` with `1,2`, turn `move-mode` on and use `place-selection` with `78.25,72.75`. A second move to `128,128` would put part 2 on part 3. Inspect the rejection and confirm unchanged centers before continuing. A rejected batch leaves earlier successful edits intact.

## Merge and split objects

Inspect the target and revision before each edit. In Prepare, send `select-parts` with `1,2`. Read `selected_parts` and pass those same numbers in that order to `merge-objects`. Check the new object list and read the selected number again before sending `split-objects`. An edit can change every subsequent object number. Both actions invalidate the prior preview and each has its own Undo. They run as ordinary edits outside atomic groups.

Headless plate actions take explicit one-based numbers independent of the live selection. The first listed object anchors the merged row. Split inserts the solids there in first-face order. For example, use `[{"action":"merge-objects","value":"1,2"},{"action":"split-objects","value":"1"}]` on the [linked posts](validation/everyday218/README.md#merge-and-split-disconnected-objects). Check each plate again after editing.

## Recall a named group

On a plate with at least one named pair, `auto-arrange` with `4,fixed,groups` preserves member offsets and orientations. Use `4,rotate,groups` to allow each free group to turn about Z in quarter turns. Supply the current target and revision. CLI and offline MCP accept the same values in `plate_actions`. Pinning or locking one member holds the entire group during that operation. The gap applies inside groups as well. Check the membership, centers and turns in the response to `inspect` and slice again before export.

If rectangles fail, eligible SuperTack jobs can nest [whole groups](validation/everyday218/README.md#nest-two-named-mounts) using projected meshes. Disable supports for this geometry search. Only the grouped contour fallback reserves an additional 2.5 mm at the edges and cutter for nozzle lifts. Inspect `clearance.projected_pairs` and check actual paths. An offline MCP arrangement refusal uses error code `arrangement` and field `plate_actions`. A conflicting pair is identified by one-based row numbers. A search miss does not establish that fitting the parts is impossible. An unchanged layout creates no history or file.

Inspect `objects[].selection_group` in the running window. An empty string means the object is ungrouped. Use the current target and revision on every step.

1. Send `select-parts` with `2,1`. Confirm the order in `selected_parts`.
2. Send `group-objects` with `2,1:Front mounts`. Supply at least two ungrouped objects or one complete group to rename it. The first colon separates the explicit ordered numbers from the name (up to 96 UTF-8 bytes).
3. After another selection, send `select-group` with `1`. This reveals the members, makes 1 the anchor and lists the rest in plate order. The selection is transient and adds no undo step.
4. To dissolve the group, select one member or the entire group and send `ungroup-objects` with the active number. This clears every member's group name in one undo step.

CLI and headless MCP `plate_actions` accept `group-objects` and `ungroup-objects` with explicit numbers. Check `plan.parts[].item.selection_group`. A live selection is specific to the window. Use explicit IDs for offline transforms. A named selection is separate from a `propose-group` batch of edits. [Replay the case](validation/everyday218/README.md#recall-a-named-selection).

## Inspect visibility and slice a selection

Status includes sorted, one-based `hidden_parts`. In inspection each object reports `hidden_in_prepare` and `included_in_slice`. Only `included_in_slice` controls print participation. Hiding and excluding are independent. The Prepare mask has no effect on the checked program, dirty state or Undo and is absent from saved documents. A changed mask advances the window revision. A no-op, the wrong selection order or hiding the last visible object fails. Selecting a hidden instance reveals it in Prepare. Hidden items drop out of the selection, so inspect it again after hiding.

For [Multiply on this plate](README.md#multiply-on-this-plate), select the source objects and read `selected_parts`, `target` and `revision`. With #1 selected, use `live fit-plan '6:1' "$revision" "$target"`. Check `ok`, `originals`, `locked`, `remaining` and the proposed centers in `positions`. Only a successful plan has positions. Use `fit-copies` with the same arguments to add all six in one undo step. A stale target or revision, a different selection order or a shortfall leaves the plate unchanged. With #2 and #1 selected in that order, `2:2,1` repeats the rigid pair twice and `3,2:2,1` requests separate quantities. Complete named groups require a single quantity.

Append `:rotate` to the **same value for preview and apply** to let new copies turn about Z. For example, `fit-plan` and `fit-copies` accept `3:1:rotate`. On the current plate, the search can turn a set by 90°, 180° or 270°. On new plates, `plate-plan` and `plate-multiply` accept `4:1:rotate` to try 90° turns. The original orientation stays the default. A repeated group turns as a unit.

In the plan, `rotate` reports permission and `rotated_objects` counts individual new objects that turned. Read `positions` on successful current-plate plans and successful new-plate plans with rotation enabled. Each entry gives the one-based destination `plate`, destination `part`, source `original`, center `x_mm` and `y_mm`, and `turn_degrees` relative to the source. No positions are committed on a shortfall.

The same actions work with `slicer_live`. To let the user review a single-source addition, propose a group with the step `{"action":"fit-copies","value":"6:1"}`. Offline CLI `--plate-actions` and MCP `plate_actions` use explicit object numbers. For a two-post input, try `[{"action":"object-lock","value":"on:1,2"},{"action":"fit-copies","value":"6:1"}]`.

For [Multiply across plates](README.md#multiply-across-plates), use `live plate-plan '3,8:1,2' "$revision" "$target"` or supply the same action and value to `slicer_live`. Inspect `ok`, `remaining` and `plates`. Each row gives the quantities on one proposed plate. Columns follow the ordered IDs, or a single column counts whole sets when `together` is true. For example, `[[1,8],[1,0],[1,0]]` puts all eight copies of #2 on the first new plate. A failed plan adds nothing. Use `plate-multiply` to apply a complete request, then read `marked_plates`. Use `plate-undo` before editing a new tab or saving the workspace to remove all the new tabs in one step.

On a three-object plate select the two you want, for example `select-parts` with `2,1`. Preview their layout using `object-visibility` with `only:2,1`. To make a project containing just those parts, end a batch with `{"action":"plate-from-selection","value":"2,1"}`. Confirm the new tab, target, part count, coordinates and empty hidden list before requesting `slice` and `check-project`. The new IDs follow the original object list, with the first selected object active. The new plate owns its mesh copies and history. If no edits have been made, use `plate-undo` when available to return to the original plate. The original selection returns to its single active object.

## Exclude an instance from a print

Use `select-parts` in Prepare, then send `print-objects` with `off:3,2` to exclude the two selected objects in that exact order. Use `on:3,2` to restore them. Read the current target and revision before editing. A mismatched order, no change or excluding the last printable part is refused. One successful command creates one Undo step. A new slice and check are required.

After `slice` inspect `objects[].included_in_slice` and `objects[].usage` on each page. Excluded rows have no deposit volume. Coverage, tips, openings, material and warning locations refer to original one-based object numbers. Printed object identifiers inside the machine program follow the printable subset.

CLI and headless MCP `plate_actions` take explicit numbers, for example `[{"action":"print-objects","value":"off:2"}]`. Inspect `plan.parts[].item.print_excluded` after `plan`. Use `export` to retain the full editable project and `check-project` to verify the printable result. [Run the linked post example](validation/everyday218/README.md#exclude-a-linked-post).

## Transfer selected parts to another plate

Use `live status` or inspect through live MCP. Confirm the source target, revision, destination number and tab name in `plates`. In Prepare, select the intended parts with `select-parts`. Read `selected_parts` again. The order matters. A nonzero `transfer_destination` means the person at the window is choosing a destination. Wait for them to finish.

For example, with parts 1 and 3 selected on plate 1, make the final batch step `{"action":"plate-move","value":"2:1,3"}`. At least one part must remain behind. Use `plate-send` to copy. The reply carries the new target and revision. Inspect both plates before continuing. Transfers use the [destination process and layout rules](README.md#transfer-parts-between-plates).

Read `undo_with_plate` and `redo_with_plate`. Zero means the next action has no paired plate. A positive value identifies the other current tab position affected by that operation. Never discard someone else's later edit to force an undo through. If blocked, inspect both histories and report the dependency. Multi-step history jumps across coupled edits are refused. Any plate whose parts change needs a new slice and check.

## Align or space selected objects

In Prepare on a single-spool X1C plate, inspect the window target, revision and object list. Send `select-parts` with the desired members and check the returned `selected_parts`. Use that exact order after the mode. List 2–64 distinct one-based numbers explicitly. The `all` shorthand is unavailable for alignment. Keep the target and revision current at every step.

For example, suppose part 1 is pinned for Arrange, with parts 2 and 3 on either side of it. With `selected_parts` equal to `[2,1,3]`, pass `front,2,1,3` to line up their front edges. This keeps the X coordinates and the pin fixed. The first selected pinned or locked object supplies the reference. Without either, the first listed object supplies it. A second pin must already satisfy the proposed alignment.

* `left`, `center-x` and `right` match the minimum X, center X or maximum X of the reference. `front`, `center-y` and `back` do the same along Y. These axes stay fixed to the bed as the camera moves.
* `space-x` and `space-y` require at least three objects. The outermost centers along the chosen axis stay put. Each pinned or locked object inside the span splits it into independent intervals. Free objects within an interval move to give equal edge gaps, accounting for each object's width or depth.

For a visible proposal, end a live batch with `{"action":"preview-align-parts","value":"front,2,1,3"}`. Read `alignment_pending`, `alignment_mode`, `alignment_reference`, `alignment_proposed` and `alignment_problem` in inspection. During spacing, `alignment_spans` reports bounding member numbers, gap count and measured edge gap in mm for each interval on the selected axis. The committed centers remain in `objects`. A valid draft lists selected centers in `alignment_targets` on the same object pages. Match each by `number`. Wait for the user's decision in the window and inspect again.

For a direct change, send `align-parts`. Success retains the selection and creates one Undo entry. A collision, incompatible pins or unchanged positions leave the document intact. Use an ordinary live action or batch. Atomic batches and named group proposals do not accept these actions. Slice and check the changed plate again before export.

## Scale several objects together

Use the current target and revision. Send `{"action":"preview-scale-parts","value":"x=108,center,2,1"}` as the last step to show a 108 mm wide selection. Read `state.handle_preview` for the ordered request, resulting dimensions in `size_mm` and any warning. When an edit is blocked the original dimensions stay visible. Leave Apply and Cancel to the user.

For **Uniform** scaling the first field is a percentage of current sizes or one overall dimension in mm (`x=`, `y=`, `z=`). The factor and each resulting object scale must be within 5–1000%. The pivot is `center` for the selection bounds, `anchor` for the first listed part or `plate` for the bed center. End with 2–64 distinct one-based part numbers or `all`. Every selected size and XY offset from that pivot scales together. Object overrides and linked sources survive.

For **Independent** scaling use `size=X:Y:Z` in millimeters. Enter `keep` for each unchanged axis. The three values refer to the selected objects' combined bounds in their current plate orientation, including gaps. The selected XY offsets from the pivot change by their corresponding factors, and each part stays on the bed. Each dimension must be within 5–1000% of its current size and pass the plate and clearance checks. Names, overrides and uniform scale values remain on the instances. The edited geometry gets new sources shared between compatible copies. Check `size_mm` and `source_instances` in `inspect`.

For example, `{"action":"preview-scale-parts","value":"size=108:keep:8,center,2,1"}` previews a 108 mm width and 8 mm height with the existing depth. The person at the window can adjust the three fields and pivot or cancel. To apply the same change offline, pass `[{"action":"scale-parts","value":"size=108:keep:8,center,2,1"}]` as `--plate-actions` or MCP `plate_actions`.

Use `scale-parts` for a direct live edit, a named edit group, CLI plate actions or offline MCP. A direct live edit sets `selected_parts` in the requested order. Inside a batch of plate edits, subsequent single-object changes address the first listed member. Scaling is relative, so reapplying 150% twice gives 225% of the starting size.

## Turn several objects together

In Prepare, read the current target, revision and object list. The action takes an angle in degrees (`30`, `-22.5` or `180`), a pivot and ordered one-based object numbers, or `all`. Positive turns are counterclockwise looking down at the bed. The explicit list defines the operation regardless of earlier selection. `center` uses the midpoint of the combined XY bounds. `anchor` rotates about the first listed object's center. `plate` uses the bed center. All objects share a single rotation. Unselected objects keep their poses.

Use a decimal angle up to 16 bytes with an optional leading minus sign. Its magnitude must be at least 0.001 and less than 360. Quarter turns reuse the existing meshes. Other turns bake the rotation into a new 32-bit mesh per source and up axis within the selection. Copies outside the selection stay on their original source. Reinspect links and bounds after Apply. For an asymmetric object the center of its new bounding box can move relative to the rotated center of its old box.

To let the user review it first, send `{"action":"preview-turn-parts","value":"30,center,2,1"}` as the last step in a live batch. Read `state.handle_preview` for the requested members and pivot in `value`, the selection dimensions, proposal flag and any placement warning. When blocked, the window shows the original geometry. The user can change the pivot or drag the Z ring, then apply or cancel. Inspect again after that decision.

Use `turn-parts` for a direct edit. A successful live turn selects the listed objects with the first as anchor and adds one undo step. It also works in CLI and headless MCP `plate_actions` and in named group proposals. In scripted plate operations and atomic groups, a later single-object action applies to that first member. The [linked-post example](validation/everyday218/README.md#turn-two-linked-posts-together) includes a collision and an independent check using two absolute transforms.

## Inspect the printer and material

In Prepare inspect `setup` for effective machine, nozzle, plate, temperature, material, flow, motion limits, display color and early compatibility notes. Check `can_set_bed`, `can_set_standard` and `can_colour` before sending a new value. An empty notes list leaves the full project checks outstanding. The plate and preset actions clear an imported Studio header. They use one undo entry each and invalidate the previous check. The preset preserves per-part overrides, display color and existing wipe and flow limits. It refuses a change in pose or position. Applying it starts a new numeric comparison reference.

### Edit project filaments

Read `setup.filaments` from inspection. Check `editable` and `reason`, then compare `colors` and the one-based object list in `assignments` against the intended parts. The two-slot planner reports `preview_only`, `changes`, `flush_12_mm3`, `flush_21_mm3` and `requested_mm3`. Null volumes are unset. Zero represents a supplied zero. A pending local volume edit holds incoming changes.

Send `filaments` with one value per action. Use the current revision and target for each edit.

| Value | Effect |
|---|---|
| `add` | Add a second project PLA slot without changing any assignments. |
| `assign,2,1,3` | Assign parts 1 and 3 to slot 2. Use `assign,1,all` to return every part to 1. Repeated, locked or missing numbers fail the entire edit. |
| `color,2,CF3746` | Set the display RGB for slot 2. Review the flush amounts after a color change. |
| `flush,120,300` | Set 1 → 2 and 2 → 1 in mm³ per change, respectively. Each accepts 0–10,000. |
| `clear-flush` | Remove both estimates. |
| `order,studio` or `order,auto` | Use the original slot 1 start or minimize planned changes and then requested flushing. Requires printable objects on both slots. |
| `tower,auto` | Find a clear position on a 2 mm grid by total modeled return travel. Move only the tower. |
| `tower,150.25,218.5` | Set the project's wipe tower X and Y in mm. A collision, edge violation, blocked return or unchanged position refuses the edit. |
| `swap` | Reorder slots while keeping every part’s color and reversing the matrix. |
| `remove` | Remove unused slot 2 and clear the matrix. |

The same steps work in offline MCP `plan` and `export` through `plate_actions` or the [CLI example](README.md#preview-two-pla-colors). Start from a standard plate without external slot assignments. An `atomic` edit starting on a single-spool plate can set up both slots in one undo step. Comparison proposals stay single-spool. The CLI flag `--ams-order auto` and offline MCP field `ams_order` also select the experiment. Keep Studio reference comparisons on `studio`.

Read `setup.filaments.tower_site` before and after [tower placement](README.md#position-the-prime-tower). Coordinates are in mm. A clear site reports `return_mm` across all changes. A blocked return reports the first affected layer and one-based object number when known. Zero indicates no particular object. The check covers modeled XY paths only. Placement requires both slots and automatic edge correction off. A local tower draft sets `tower_pending` and holds live edits until Apply or Cancel.

After slicing, inspect `setup.filaments.clearance` for the [path review](README.md#inspect-a-tower-overlap). Use `tower-gap` with a current revision, target and a decimal ID from `closest` or `contact`. Model, support and adhesion use IDs 1–2, 3–4 and 5–6 respectively. The first number in each pair refers to the full tower box. The second refers to a return that occurs after that deposit. ID 7 is present only for a same-layer bead overlap. Missing IDs and stale requests fail. The jump changes the view and selects the exact deposit without adding an undo step. Confirm `deposit_detail.tower_gap` and the layer, part and ordinal. The reported `return_layer` can be later than the selected layer. For a contact, `leg` counts material-bearing tower moves in shell then wipe order within that layer.

Inspect `setup.filaments.order` to compare `studio` with `alternate`. Read the active `policy`, the selected and recommended starting slots and the reason. Only use requested volumes when `priced` is true. After slicing, check `setup.filaments.paths.matched`. On a mismatch, inspect `issue`, `issue_layer`, `issue_part` and `issue_deposit`. Zero means no individual location is available.

Use `filament-change` with the one-based change number and a fresh revision and target. Read `deposit_detail.filament`, `part` and `number`. Inspection returns up to five surrounding rows in `setup.filaments.nearby`. A row identifies the first incoming object deposition on that layer. The list covers object, support and adhesion paths and excludes tower courses. `layer` selects a complete layer. `deposit` moves within one. Offline CLI and MCP `plan` return the complete list in `stats.slot_review.timeline` and the same totals in `stats.slot_review.summary`. The per-slot `non_model_mm3` includes support, adhesion, tower and directed flushing. Unknown components keep it null. The check compares planned paths against the schedule. It does not verify printer commands, physical waste or hardware trays.

Use `spool-color` on ordinary editable single-spool projects. For a two-slot project use `filaments` instead. Protected imports keep their own colors. A color edit requires a fresh review even though it only changes the display. The color scheme action `filament` leaves document content untouched.

## Adjust infill/wall overlap

On a standard single-spool X1C PLA SuperTack plate inspect `state.infill_wall_overlap` and `process_fields`. Values are percentage points, from 0 through 50. Send the following edit with the inspected target and revision.

```json
{"action":"set","value":"infill-wall-overlap=22.5"}
```

Inspect `number_changes` for the Strength row, then slice and check the new revision. Use `reset-setting` with value `infill-wall-overlap` to restore the process reference, or Undo to reverse the edit. Changing the value clears any previous checked export approval.

Offline CLI accepts `--infill-wall-overlap 22.5`. MCP takes the number `"infill_wall_overlap":22.5` for tools such as `export` or `prepare_project`. Omit the option to keep a saved value. Studio process review accepts a percentage string such as `"22.5%"`. A v10 recipe can carry this setting. Older presets preserve the current overlap. Keep custom overlap separate from reference comparisons.

## Set the perimeter sequence and infill direction

Inspect the current target and revision. Read `state.inner_first`, `state.infill_direction`, `state.walls` and `state.infill`. To make both edits in one undo step, pass this steps array to a revision-bound atomic edit.

```json
[{"action":"wall-order","value":"outer-first"},{"action":"set","value":"infill-direction=0"}]
```

Use `process-changes` with `show` and read `choice_changes` and `number_changes`. Either key also works with `reset-setting`. After editing, slice and check the project again. New local preset slots record both settings. Older slots have null `direction` and `inner_first` in inspection and preserve the current values on apply.

For headless `prepare_project`, use numeric `direction` in degrees and `wall_order` with `inner wall/outer wall` or `outer wall/inner wall`. The same fields are available in plan, slice, estimate, export, package, benchmark and orient. The [Post comparison](validation/everyday218/README.md#compare-wall-order-and-infill-direction) checks the resulting file.

## Inspect the effective process

Use `process-changes` with `effective` to open Strength. Other values are `effective-quality`, `effective-strength`, `effective-speed`, `effective-support` and `effective-others`. Pass the latest revision and target. Read `effective_category` from status. Run `live inspect 1` or `slicer_inspect` to read `effective_process` across all categories while the panel is open. This field is null when the panel is closed.

Use `select` to switch objects. In Preview, use `layer` or `layer-view` and inspect again. For example, on the [reinforced post](validation/everyday218/README.md#reinforce-a-post-by-height) compare layers 20 and 21. The report identifies the one-based object, upper layer, matching range number and inclusive first and last layers. Zero means no matching range. The scope is `layer`, `object`, `global`, `excluded` or `above-object`. Only layer scope applies height overrides.

Read `rows` by key. The formatted `value` has a `source` of `global`, `object`, `height-range` or `minimum-thickness`. Check `global_value`, `object_value` and `range_value` to see the chain. Empty override fields mean inheritance. An explicit `0%` is meaningful. The `opened` and `applied` columns and both change flags compare global snapshots, independent of the current Reset reference. A `note` may identify a dependency. Check paths separately before claiming that a feature printed. Use `process-changes hide` to return to settings. Navigation changes the live revision and preserves the document, undo count and checked program.

## Edit numeric process settings

Inspect the intended window. `process_fields` lists up to 53 numbers with ranges and thirteen choice destinations. Motion limits share a destination and have separate values. Use `set` for numbers and supported assignments such as `pattern=gyroid`.

Use `set top-thickness=1.21` and `set bottom-thickness=0.81` as separate edits for an ordinary single-spool X1C plate. Read `state.shells` for the effective top, bed and raised bottom counts. Zero disables the corresponding millimeter minimum. The requested counts `top_shell` and `bottom_shell` are independent. The offline preparation tools accept numeric `top_thickness` and `bottom_thickness` in mm.

For **On build plate only**, send `{"action":"adhesion","value":"supports=on,support-plate-only=on"}` as one revision-checked edit. To leave Enable support unchanged send just `support-plate-only=on` or `support-plate-only=off`. Use `reset-setting support-plate-only` for the current reference. Read `state.normal_support.plate_only` for the saved switch and `state.normal_support.enabled` for support generation. The CLI accepts `--support --support-plate-only true` and headless MCP accepts `"support":true,"support_plate_only":true`.

Read `plate_support` after slicing or in `check_project`. When enabled, `clipped_layers` counts affected part and layer combinations. `removed_mm2` is the largest single loss of planned support area. After checking, `review-focus support-placement` locates that layer and highlights the omitted footprint. The missing support has no deposit ordinal. Use `review-setting support-placement` to reveal the switch. Check `support_layers` before interpreting fewer gap warnings. A plate with zero supports cannot produce a paired gap reading.

For ordinary single-spool SuperTack PLA jobs, read `state.normal_support` for availability, enabled state, effective angle, actual gap in layers and mm, XY clearance and line pitches. Only angle, top Z distance, XY distance and base spacing use zero for Auto. An inactive support setting is retained. To enable support use `adhesion` with `supports=on` on a compatible plate. Use the current revision and target for every edit. For one undoable change send a `slicer_batch` with `atomic` set to true and the relevant `set` steps.

| Live value example | CLI option | Headless MCP field |
|---|---|---|
| `support-angle=50` | `--support-angle 50` | `support_angle` |
| `support-top-gap=0.4` | `--support-top-gap 0.4` | `support_top_gap` |
| `support-xy-gap=0.6` | `--support-xy-gap 0.6` | `support_xy_gap` |
| `support-spacing=2.5` | `--support-spacing 2.5` | `support_spacing` |
| `support-interface-layers=2` | `--support-interface-layers 2` | `support_interface_layers` |
| `support-interface-spacing=0.2` | `--support-interface-spacing 0.2` | `support_interface_spacing` |
| `support-bottom-gap=0.31` | `--support-bottom-gap 0.31` | `support_bottom_gap` |
| `support-bottom-interface-layers=2` | `--support-bottom-interface-layers 2` | `support_bottom_interface_layers` |
| `support-bottom-interface-spacing=0.1` | `--support-bottom-interface-spacing 0.1` | `support_bottom_interface_spacing` |

For a [support starting on a shelf](README.md#start-support-on-a-printed-shelf), use 0–1.2 mm for the bottom distance. Read the rounded `state.normal_support.bottom_gap_layers` and `bottom_gap_mm`, plus `bottom_interface_layers` and `bottom_interface_spacing_mm`. Placement on the build plate only disables these settings. After slicing, `inspect` reports the actual `bottom_interface`. Send `bottom-interface-layer` with the current target and revision to cycle its layers independently. The support filter and feed audit cover both faces.

Use 0–6 whole layers for each interface, with 0 disabling that face. Spacing is 0–2 mm, with 0 for no nominal gap. Read `state.normal_support.interface_layers` and `interface_spacing_mm`. After slicing, `support_interface` reports actual layers, moves, length and the first location. If moves are present, send `interface-layer` to frame the first deposited interface. When already viewing one, the command advances to the next occupied layer and wraps. For an exact move, use `layer` with `first_layer` and then `deposit` with `first_deposit`. Check `deposit_detail.feature` for `Support interface`. The base and interface share the Support filter. The X1C audit includes both in `motion.support_feed.checked` and counts the interface separately in `interface_moves`.

Read [ranges and units](README.md#adjust-normal-support). Repeat the [supported ledge](validation/everyday218/README.md#adjust-support-under-the-ledge) to verify the archive. Studio reference comparison requires the original Auto settings.

For speeds use `first-speed`, `first-fill`, `inner-speed`, `speed-limit` (sparse infill), `solid-speed`, `top-speed` and `bridge-speed`. Values are mm/s. The live sparse infill ceiling is now 270 mm/s to match the X1C output limit. A number in range can still be ineligible for checked output.

When status shows `number_pending`, wait for the person to apply or cancel the draft. Read the current revision again. The UI keeps unfinished text local. Actual changes invalidate earlier review results.

## Review current settings and overrides

Read `process_reference`, `number_changes`, `choice_changes`, `state.show_changes` and `state.process_change_count`. Use `{"action":"process-changes","value":"show"}` to put the comparison on screen. The count includes tracked global differences. Saving marks the current history step clean independently of this count.

In **Process → Global → Presets** the person at the window can open a named file or choose Compare on a slot or a preset library entry. Read `preset_review` from live inspection. It contains the original settings in `process.preset`, all proposed differences in `changes`, keys to leave alone in `keep` and the resulting settings in `effective`. Read `problem` before proposing an application. The preset name is visible to the session. The path stays local.

For [acceleration presets](README.md#reuse-acceleration-limits), read `process.preset.acceleration`. An absent or null group leaves existing values alone. When present it contains all nine ceilings in mm/s². Review each difference separately. The normal ceiling can constrain a wall even when its own limit is unchanged.

To apply the displayed selection, use action `recipe` and value `reviewed` with the current target and revision. Each checkbox advances the revision. Dismissing the review or changing the plate invalidates the selection. A stale command, Pause, an incompatible setup or no change prevents application. Reinspect after an edit. Saving files, searching the preset library and managing entries stay in the window. Only the entry selected for comparison appears in the review. After applying, its label can appear in history and process references. [Offline MCP](validation/presets287/README.md) accepts an inline preset object for a new job.

A nonempty `applied_reference` identifies the most recent preset or import snapshot taken after applying its settings. The snapshot includes the values that were carried over. Use `process-reference` with `opened` for the original plate or `applied` for that snapshot. Both navigation actions advance the live revision and leave undo history and approval unchanged. Read inspection again before resetting. Saving or undoing a change keeps both references. Opening another document clears them.

To reset one global field, send `{"action":"reset-setting","value":"limit-wipes"}` with the current target and revision. Use a changed number key or one of `arcs`, `seam`, `clockwise`, `pattern`, `limit-flow`, `limit-wipes`, `supports`, `brim`. Check `can_reset` on the choice first. Clearance checks still run when applying the change. An accepted reset invalidates the current slice and check.

Inspect `objects[].custom_name`, `source_label`, `keep_name_on_replace`, `source_instances` and `up` before revising a mesh. A source label is display text and must never be resolved as a file path. Legacy unmarked names follow file replacement only when they end with a model extension. Explicitly renamed copies keep their labels even if the names look like files. A source label longer than 96 UTF-8 bytes or unsuitable for a name is omitted.

With two comparable checks, `review_delta.estimate_change` reports signed `seconds` and `pla_grams` relative to the previous checked step. A null change means the comparison lacks complete estimates or verified replay. A motion-only estimate is insufficient.

While `state.name_pending` is true the user is renaming an object. The draft stays private. Wait for Apply or Cancel, then inspect the current document again. A rename is one undo step and invalidates the previous slice. Read `objects[].name` to verify the result and keep using the one-based object number for selection. Names can repeat.

Read `wall_overrides`, `infill_overrides` and `speed_overrides` for the number of copies with each kind of explicit override. Each entry in `objects` reports its effective `process.walls` and `process.infill_percent` with `custom_walls` and `custom_infill`. Use these flags even when the effective value equals Global. From Changed, selecting an object opens Objects. Use `object-process` with `walls=plate` to inherit wall loops while keeping an explicit infill, or `infill=plate` to inherit only infill.

## Compare process settings

```sh
steps='[{"action":"place","value":"128,20"},{"action":"shift-inside"}]'
build/engineering-slicer plan examples/bolt-rail.obj --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true --plate-actions "$steps" --compare-process walls=4,infill=30
```

For headless MCP use `plan` with `plate_actions` and `compare_process`. Read `clearance` for the placement estimate and `comparison_process.baseline`, `candidate` and `delta` for the two programs. Positive deltas mean the trial used more. Object overrides stay active. Run standalone Studio reference checks separately. The process test computes two slices synchronously and writes no printer file.

Inspect `comparison_process.path` for `matching_deposits` across the plate and the first differing one-based `layer` and `deposit` within that layer. The optional `baseline` and `candidate` records give the object, feature, emitted line and motion in printer coordinates. The comparison uses the modal start, endpoint, line or arc geometry, relative extrusion, role and object. A `same` result covers deposition only. Timing, travel and speed can still differ. A travel move that changes the next start can change the result.

For a live example, slice and check the [post](examples/Post.obj) at 15% infill. Run `compare-process-start` with `infill=30` and wait for completion. Inspect the result. When `can_show_process_path` is true, `process-path show` focuses the first changed pair. It resets the camera and path filters and selects a single layer. Read the new revision before `process-path hide`. Neither action changes history or invalidates the checked slice. Added or removed moves, different placements or heights, unknown starts and missing or stale checks cannot be overlaid.

Read `delta.first_model_mm3` for the change in first-layer model extrusion volume. For matching measured bore zones, `delta.opening` records the count and the largest absolute change with its signed delta. Check `partial` and `measured` before interpreting zero. These estimates do not establish bed adhesion or printed hole size.

### Check outer brims with support

For a standard single-spool X1C SuperTack plate, send `adhesion` with `brim=outer,width=2,gap=0.1,supports=on` and the current revision and target. Add `skirts=1,distance=2` if wanted. The edit checks placement. Slice and check the project for final path clearance. When comparing support on a plate that already has an outer brim, inspect `comparison_process.candidate.support_brim` before applying the trial.

In live inspection or `check-project`, read `support_brim.checked` before using `planned_mm`, `kept_mm`, `removed_mm`, `trimmed_parts`, `runs` and `support_moves`. CLI and MCP `plan` with `measure_paths` expose the same fields under `stats.support_brim`. The lengths describe the whole plate and `runs` counts continuous starts, including open runs. `support_moves` counts deposits on the first layer. A clearance check alone cannot authorize export. For the [mixed example](validation/everyday218/README.md#check-outer-brims-with-support), use `contact-role` with `1,brim` and `1,support` to inspect the ledge.

### Compare first-layer footprints

Run `compare-process-start` with `supports=on` on a checked [ledge](examples/ledge.obj). After completion inspect `comparison_process.delta.footprint`. Both CLI and MCP plans return this object. When `can_show_footprint` is true, `process-path footprint` selects a single first layer and frames the changed area. Check `showing_footprint` after the action. The first-deposit and footprint views replace each other. Use the latest target and revision for each request.

A `changed` or `same` result reports `baseline_mm2`, `candidate_mm2`, `common_mm2`, `added_mm2`, `removed_mm2` and signed `delta_mm2`. The areas are sampled from the planned layer in plate coordinates. The added and removed areas can both be positive even when the signed delta is zero. A `changed` result with zero `strips` has totals only. Other statuses (`placement-changed`, `height-changed` or `unavailable`) carry no valid measurements. The window retains the drawing privately. The report exposes its strip count and bounds.

In a live Preview, use **S** for a single layer, **F** to set the first visible layer and **A** for the full stack. Home and End jump to the first and last layers. The selected layer is rendered in full detail. Lower layers provide sampled context. These controls preserve the checked program.

## Large opening reviews

After `check-project`, compare `state.bores` with the number of rows collected from `openings`. The array contains constant-radius regions. A shaft and its recess share an axis on one part and have different opening numbers. Use `bore` with a one-based region number to select its part and show only its tightest layer. Only measured regions can be focused. `review-focus` accepts an existing locatable finding such as `opening-141`. Refresh status after a focus command. IDs refer to the current scan and can change after edits.

* Keep the target and revision fixed while reading pages. Read `openings_partial` before interpreting coverage. The retained probe limit is 4,096. An incomplete scan reports an unknown finding. Missing wall evidence can also leave an individual region unmeasured.
* `opening_mm` includes all extrusions. `model_opening_mm` omits support, brim and skirt. Compare `role` and `tight_layer` with `model_role` and `model_layer` to see which path limits each diameter. This is a nominal check only.
* `review_pages.current` describes the rows in `review.findings`. The previous review, changes and proposal use independent ranges. Read `review_pages.previous` for `review_delta.before.review.findings`, `review_pages.added`, `removed`, `changed`, `retained` and `unavailable` for their respective delta lists, and `state.group_preview.review_page` for proposal findings. Each range gives `total`, zero-based `offset`, `count` and `more`.
* Lists of up to 64 findings or change IDs stay inline and repeat on later pages. Larger lists use 32 rows per page. Place each slice at its given offset to avoid duplicates. Counts by severity cover the entire review. Status includes the first proposal page. Continue inspection until the top-level `more` is false. On the supported rails the warnings occupy three pages and opening measurements occupy five.

## Review a group of edits

Use a **preview** to ask for a decision in the native window. This example flips the second rail in the [mixed plate walkthrough](validation/everyday218/README.md#revise-one-part-of-a-mixed-plate). Read status first and substitute the current target and revision in these `slicer_batch` arguments.

```json
{
  "target": "0123456789abcdef0123456789abcdef.1.1",
  "revision": 6,
  "atomic": true,
  "preview": true,
  "label": "Recess up",
  "steps": [
    {"action": "select", "value": "2"},
    {"action": "flip-object"}
  ]
}
```

The equivalent CLI request uses the same label and steps.

```sh
build/engineering-slicer live propose-group '{"label":"Recess up","steps":[{"action":"select","value":"2"},{"action":"flip-object"}]}' "$revision" "$target"
```

1. Expect `pending: true` and `completed: 0`. The live revision advances once. The content revision, undo stack, selection and prior slice are unchanged. Read `group_preview` in status or `state.group_preview` in inspection. Read `analysis.phase` (queued, running, complete, failed or cancelled), `stage`, `elapsed_ms` and one-based `attempt` on the proposal's `analysis` object. The percentage shown during toolpaths covers that stage only. Wait for complete before interpreting estimates or findings. A missing estimate means unavailable. The analysis can change without a revision change.
2. In the window switch between **Current** and **Proposed**, then **Top** and **Isometric**. The steps and estimates describe the proposal in either view. Enter a PLA price per kg for the proposed material cost. The current estimate and difference appear when the current plate has a slice estimate too. The field starts with the window price. Changing it here affects this proposal only. **Pause** also dismisses and suspends live access. During review the agent can read the plate and cannot change it. [Stop analysis and Retry analysis](README.md#stop-or-retry-proposal-analysis) are window controls. Stop discards pending results and keeps the proposal. End polling on cancelled or failed. A retry increments the attempt on the same revision. A revised proposal starts at attempt one on a new revision.
3. Choose **Revise steps** and select a numbered step. Edit a placement, name or setting, use **Skip step** where available or **Add global setting** such as `walls=4`. A dash marks a skipped step. Structural changes and selections stay fixed to keep later object numbers meaningful. Group rotation and scaling allow a new amount with the same pivot and members. **Restore AI steps** loads the initial proposal into the editor. **Back** or Escape in the editor cancels your unsubmitted changes.
4. While editing, the model and estimates still show the last successful preview. **Update preview** replays all retained steps on the original plate. An invalid edit leaves the last preview intact and identifies the failing step when known. A successful update advances the live revision, replaces the preview and starts a fresh analysis. Only the window can choose **Apply group** or **Dismiss**. Escape in review dismisses.
5. Applying records a single edit in History. **Undo group** reverses it. Applying while analysis is pending is allowed. Slice and check the changed plate again before export. Dismissing preserves the original checked program. Unaccepted proposals are excluded from recovery.

Agents can read `group_preview.editing` and `group_preview.revised` while the user works. Unsubmitted step text stays private. Labels and analysis belong to the most recently staged group. When priced, `group_preview.cost` contains `price_per_kg` and `proposed`. The optional `current` and `change` use the same price, with change equal to proposed minus current. These estimates cover PLA only. Refresh status after the user decides.

For **immediate** atomic edits use `"atomic":true` without preview or label, or run `build/engineering-slicer live atomic '[{"action":"select","value":"2"},{"action":"flip-object"}]' "$revision" "$target"`. This commits all valid steps at once without a confirmation prompt. Any step failure leaves zero edits and reports a one-based `failed_step` and `error`. A request-level refusal uses step zero. Refresh status before retrying.

Groups support 1–12 [plate and process edits](atomic_plate.blood) on standard single-spool plates. Select one object first. Use at most 4096 bytes of encoded steps and a proposal name of 1–48 UTF-8 bytes. Each intermediate step must be valid and the overall group must change the plate or settings. File operations, mesh replacement, slicing, checking, undo, exports and experimental modes are excluded. **Preview** requires **atomic** and a label. Use ordinary batches for sequential work such as slicing and checking.

## MCP

Use `live-mcp` for the visible document. The stdio adapter provides five tools.

* `slicer_find_commands` searches by words, for example `{"query":"orientation"}`. The empty query returns all actions accepted by `slicer_live`.
* `slicer_history` reads a retained comparison with `{"step":1,"revision":3,"target":"0123456789abcdef0123456789abcdef.1.1"}`. Replace the sample IDs with current values.
* `slicer_inspect` accepts `{}` or a page and revision. Each page contains up to 32 entries each for objects, openings, outline locations, missing islands, contact measurements and wall comparison warnings. Check `more` before continuing and keep the revision fixed between pages. Opening IDs are one-based positions across all pages. See [large opening reviews](#large-opening-reviews) for paged findings.
* `slicer_batch` runs 1–12 steps on the visible document. By default each step checks the original target and preceding revision, so a manual edit stops the sequence. Earlier successful steps remain. For one reversible edit or a human decision, use [group review](#review-a-group-of-edits). Read `completed`, `failed_step` and fresh status after a failure. Check results are evidence for review. A completed check can have warnings or withhold export.
* `slicer_live` runs a single action. Call it with `{"action":"status"}`, then for example `{"action":"layer","value":"21","revision":3,"target":"0123456789abcdef0123456789abcdef.1.1"}` using the actual returned revision and target. It has no file, print or quit command. Use the existing `mcp --root /absolute/models` for independent headless analysis.

For a fresh sample at revision 1, substitute the target returned by status. This batch checks the slice and compares all six axes.

```json
{"revision":1,"target":"0123456789abcdef0123456789abcdef.1.1","steps":[{"action":"slice"},{"action":"check-project"},{"action":"compare-axes"}]}
```

Read `slicer_inspect` again before selecting an axis. Check each candidate's warning and the suggested axis. No suggestion means that no orientation cleared the review. A successful replay can still flag unsupported wall paths. Check `review_warning`, `walls`, `openings` and `export_note`. All opening sizes describe computed paths. They do not establish physical fit.

Example Codex configuration for a locally built executable, substituting the real absolute path

```toml
[mcp_servers.engineering_slicer_live]
command = "/absolute/path/to/engineering-slicer/build/engineering-slicer"
args = ["live-mcp"]
tool_timeout_sec = 300
```

The [OpenCode example](examples/opencode.json) assumes an installation in Applications. The MCP client supplies the AI. No model or account is embedded in the app. Live access starts enabled. The session listens only on the owning user's socket at `~/Library/Caches/engineering-slicer-<build>.sock` with mode 0600. Local programs running as that user can access it. Pause blocks reads and changes until resumed. Closing the app ends the session. Save edits before quitting.

Advanced experimental studies remain available through the headless tools. The window does not expose every research parameter.

## Assemble independent files

For the offline MCP tool `assemble_workspace`, use relative model paths under the server root. Omit `output` for an in-memory preview. The following arguments write a new workspace.

```json
{"model":"Coupon.3mf","add":["Step.3mf","Post.3mf"],"names":["Coupon","Step","Post"],"active_plate":2,"output":"Parts.esplates"}
```

Check the ordered `plates` array, `source_sha256` and `input_sha256` for each file. Then use `check_workspace` with `{"model":"Parts.esplates"}` and compare `workspace_sha256`. A workspace can contain plates that still need review. The offline tool never changes an open document.

For a running document, use the local CLI with the current target and revision. Live MCP does not accept file paths.

```sh
build/engineering-slicer live plate-add-many '["Step.3mf","Post.3mf"]' "$revision" "$target"
```

The asynchronous form `plate-add-many-start` reports progress through `slice_job`. Use `import-cancel` while the worker is active. A successful append selects the first new plate, changes the target and marks the new tabs. Inspect again before editing. Use `plate-undo` before changing any of the added plates. A clean blank document instead starts a new workspace. Keep approval and saving with the person at the window. See [supported inputs](README.md#assemble-several-files-as-plates).

## Change the infill pattern

Read the current target, revision, `pattern`, `infill_patterns` and `infill_pattern_note` from the window. Use `set` with `pattern=gyroid` for a specific choice. The other ordinary values are `grid`, `cubic`, `zig-zag`, `rectilinear`, `aligned-rectilinear`, `triangles` and `tri-hexagon`. The older increase and decrease controls still cycle the original choices. Explicit selection is independent of that cycle. The agent cannot choose the two research patterns on an ordinary plate.

```json
{"action":"set","value":"pattern=gyroid"}
```

Bind this edit to the current target and revision. Inspect again before slicing. In Preview use `layer-view` with `single`, then `layer` with `10` or `11` on the Z-up rail. Use `undo` to restore the prior process. Slice again before comparing. A saved approval belongs to one program and must be checked again.

To compare the three [fixed patterns](validation/everyday218/README.md#compare-three-fixed-infill-patterns), set `infill=25` and `infill-direction=0` on the Z-up rail and choose a pattern with `pattern=tri-hexagon`, for example. The equivalent CLI options are `--density 0.25 --direction 0 --pattern tri-hexagon`. The offline MCP fields are `"density":0.25,"direction":0,"pattern":"tri-hexagon"`. For each live change, use the current target and revision. Recheck before comparing programs. Inspect the isolated wall on layer 21 separately from infill.

Offline MCP plan and export take `"pattern":"gyroid"`. [The test](gyroid_workflow_checks.blood) compares the complete editable file with the CLI export and reads the checked archived program. The [native review](gyroid_preview_checks.blood) compares the rendered previews as well as the machine bytes.

## Inspect fitted Gyroid

On a single-spool X1C 0.4 mm plate, use a grouped edit to change the pattern and enable the optional fit together. Submit these steps with the current window target and revision.

```json
[{"action":"set","value":"pattern=gyroid"},{"action":"set","value":"gyroid-arcs=on"}]
```

Inspect the new revision. Check `gyroid_arcs` and `gyroid_arcs_note`. The master **Fit arcs** setting must be on and the object must have sparse infill. Slice and read `gyroid_fit` from inspection page 1. When `arcs` is positive, submit `{"action":"gyroid-peak"}` without a value at the latest revision. It selects one layer and the deposited move at the maximum radial error. The layer, part and deposit numbers start at one. The error is reported in millimeters and displayed in microns. Ties keep the earliest move.

Use `gyroid-arcs=off` to keep Gyroid with straight moves or undo the grouped edit to restore both choices. Recheck after changing the process. Offline export accepts `"gyroid_arcs":true` as a JSON boolean. Keep Studio reference jobs separate. [Review the test procedure](validation/gyroid289/README.md).

## Locate commanded speed peaks

Use the standard X1C 0.4 mm SuperTack PLA setup. Inspect the target and revision first. To adjust multiple speeds in one undoable edit, submit these steps together.

```json
[{"action":"set","value":"outer-speed=65"},
 {"action":"set","value":"gap-speed=32"},
 {"action":"set","value":"support-base-speed=75"},
 {"action":"set","value":"support-interface-speed=28"},
 {"action":"set","value":"travel-speed=180"}]
```

Use [Speed](README.md#set-and-inspect-speeds) for units, limits and Auto behavior. Support speeds do not enable supports. Inspect again, slice and wait for the job to finish. Read `command_speeds` on inspection page 1. Each entry gives `moves`, the highest feed in `peak_mm_s` at `layer` and `deposit`, and the lowest feed in `low_mm_s` at `low_layer` and `low_deposit`. Ties retain the first occurrence. Skip entries with zero moves. The `first_` keys cover layer one. Other print keys start at layer two. For travel, deposit counts preceding deposits on that layer. For a print row it identifies the deposit itself.

At the latest revision use `{"action":"speed-peak","value":"interface"}` or `{"action":"speed-low","value":"first_fill"}`. Choose from `first_walls`, `first_fill`, `first_support`, `first_gap`, `first_brim`, `first_skirt`, `first_other`, `outer`, `inner`, `sparse`, `solid`, `top`, `bridge`, `gap`, `support`, `interface`, `overhang`, `floating`, `other` and `travel`. The action switches to single layer, clears path filters and preserves the check and undo history. Inspect again before the next command.

Read [`speed_detail`](README.md#why-a-move-slowed-down) on inspection page 1 for a visible single-spool X1C extrusion. The layer, deposit and part are one-based. Start at `target_label` and `target_mm_s`. Nonzero `finish_mm_s`, `flow_mm_s`, `path_mm_s` and `cooling_mm_s` give the successive limits that actually lowered the rate. `path_limit` identifies a local path rule. `cooling_exempt` indicates a fixed speed or locked roof. Compare `planned_mm_s` with `command_mm_s`. Zero command speed means no usable trace.

The `adjustment` field names the final program adjustment. Values are `flow`, `finish`, `support`, `crossing`, `modal` for a previously set feed, `none` for no separate adjustment and `unknown` when the explanation cannot be verified. Decimal rounding alone does not indicate a flow correction. The entire detail is null for hidden paths, events, full layers and two-slot previews.

When `setting` is nonempty, use `{"action":"speed-setting"}` or `live speed-setting "" REVISION TARGET`. The app opens the related field without editing the job. For example, select `speed-low overhang` on the checked ramp with Full overhang at 9 mm/s. Inspect for `setting` equal to `overhang-full`, reveal the setting and inspect again with the new revision.

Use `gcode-speed` or `gcode-acceleration` with the current target and revision to switch the Preview color scheme. Check `path_metrics.command_trace` on inspection page 1 first. The modes need a full single-spool X1C trace with matching extrusion counts and an acceleration audit. Read `selected_command_speed_mm_s` and `selected_acceleration_mm_s2` for a selected extrusion, positioning move or lift. Zero indicates no value. For an extrusion compare the feed to `path_metrics.selected.speed_mm_s` from the plan. Wipes, retractions and primes retain their event markers.

To jump within the current layer, send `{"action":"peak-move","value":"gcode-speed"}` or substitute `gcode-acceleration`. The first visible extrusion at the maximum wins. Object and role filters apply to the whole layer before scrubber clipping. The one-based ordinals are `command_speed_move` and `command_acceleration_move` under `path_metrics`. The values are `command_speed_max_mm_s` and `command_acceleration_max_mm_s2`. The two `command_speed_limit_mm_s` and `command_acceleration_limit_mm_s2` fields describe the plate-wide color scales. The Travel toggle includes travel and lifts in the scale. Only deposits participate in the filtered layer peak.

To compare the bed speeds on an open plate, send `{"action":"adhesion","value":"first-speed=29.125,first-fill=55.25"}` and recheck. Use `--initial-speed` and `--first-fill-speed` for CLI export, or `initial_speed` and `first_fill_speed` for offline MCP export.

The five other CLI flags have the same names as the assignments above. MCP uses numbers with underscores, for example `"travel_speed":180`. Read `command_speeds` from check_project or `x1c_audit.motion.speeds` from an inspected archive. A version 7 preset supplies the five values together. Omit individual speed arguments when using it.

### Adjust overhang speeds

On standard X1C SuperTack plates with overhang detection active, search `process_fields` for “overhang speed”. A native [review](#review-a-group-of-edits) can stage the [five-slope ramp](examples/SpeedRamp.obj) settings as one group.

```json
[
  {"action":"set","value":"overhang-10=22"},
  {"action":"set","value":"overhang-25=21"},
  {"action":"set","value":"overhang-50=18"},
  {"action":"set","value":"overhang-75=13"},
  {"action":"set","value":"overhang-full=9"}
]
```

Each field accepts 5–300 mm/s or 0 for Auto. For partial overhangs Auto follows the wall target. For full overhangs it follows Bridge. Use `set overhang-slowdown=off` to retain these values without applying the graded slowdown. Restore with `on`. A fresh slice and check lets you locate the extremes with `speed-low overhang` and `speed-peak overhang`. Inspect `outer` and `inner` too, since partially supported sections can remain ordinary wall moves.

Offline CLI flags are `--enable-overhang-speed`, `--overhang-1-4-speed`, `--overhang-2-4-speed`, `--overhang-3-4-speed`, `--overhang-4-4-speed` and `--overhang-totally-speed`. MCP uses underscores and a Boolean switch. Version 8 [presets](examples/Ramp-overhangs.esprocess) carry the switch and all five targets in `overhangs`. Omit those separate arguments when using this group. A null `speeds` leaves the five general speeds untouched.

## Acceleration limits

Inspect the active target and revision, then use the [Speed panel keys](README.md#set-acceleration-limits) with `set`. For example, submit these actions together for one undo step on a standard X1C PLA SuperTack plate.

```json
[{"action":"set","value":"outer-acceleration=1200"},
 {"action":"set","value":"first-acceleration=300"},
 {"action":"set","value":"travel-acceleration=3200"}]
```

Refresh the revision and slice. When the X1C estimate is ready, inspect `acceleration` and `acceleration_note`. Stock motion may exceed a displayed default. Use `set` with `enforce-acceleration=on` to activate all nine limits without changing any numbers, then slice again. Inspect `enforce_acceleration` for that plate. Any lower value also enables all nine limits with the switch off. Values are peaks in mm/s² read from model commands. `normal` covers every deposit after the first layer. `first` covers first-layer deposits. `first_travel` and `travel` separate first and later positioning moves. Zero means no peak was measured. Check `missing` is zero and `deposits` matches the move count. A pre-slice response has zero counts. Use `reset-setting` with the key to restore a single field to the opened value. Undo restores the whole group.

After slicing, use `{"action":"acceleration-peak","value":"outer"}` to select the first outer-wall peak in Preview. The other keys are `first`, `first_travel`, `normal`, `travel`, `inner`, `top`, `sparse` and `solid`. Each entry under `acceleration.locations` gives the one-based layer and deposit. For travel, the deposit counts preceding extrusions on that layer and can be zero. A zero layer means no peak. Inspect the new revision for `selected_acceleration_mm_s2`. Zero means no value is available. Navigation requires a matching trace and leaves the checked program intact.
