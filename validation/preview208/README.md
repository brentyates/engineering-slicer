# Follow a single layer in Preview

Build 208, native Blood window on Apple Silicon. Use the [two-rail project](../process207/README.md) with the second rail set to four walls and 32.5% infill. Slice and check the project. Review the isolated-wall warning separately.

## In the window

Choose Top, then layer 21 on the upper slider. Turn on Travel, Seam and Retract. Drag the lower slider, scroll over it or click its minus and plus buttons. The white path ends at the yellow ring. Read the part, feature, motion, planned length and plate endpoint below the view. **All** restores the full layer. Changing layers also clears the marker.

On the edited rails, layer 21 contains 348 extrusion moves. Move 32 is a bridge on part 1 ending at plate X 87.481, Y 90.050 mm. Dragging to move 288 reached another bridge on part 2 at X 141.412, Y 150.350 mm. The selected object stayed on part 1. The mouse and the agent used the same cursor. Neither created an undo entry.

Counting follows the emitter across objects in print order. A fitted arc counts once. Travel, dry segments, wipes, startup and shutdown commands have no separate steps. Travel and retract overlays are estimates. The selected layer is drawn through the chosen move, including seam and travel overlays. Background shells and independent reference marks remain context. Stepping is unavailable for the two-colour preview. Displayed geometry is planned before output rounding. X1C program Y is plate Y minus 2 mm.

## From a live client

Read the current revision and state first as described in [live controls](../../LIVE.md). With the edited project already sliced, send these steps in a `slicer_batch` request with the current revision.

```json
[
  {"action":"top"},
  {"action":"layer","value":"21"},
  {"action":"deposit","value":"32"}
]
```

Read `deposit_detail` with `slicer_inspect`. Send `deposit-next`, `deposit-prev` or `full-layer` with each new revision. The same commands work with the live CLI. An old revision or an unavailable move leaves the document alone.

## Check the result

With installed X1C profiles and the pinned compiler, run from the checkout.

```sh
export ENGINEERING_SLICER_X1C_PROFILES="/Applications/BambuStudio.app/Contents/Resources/profiles/BBL/machine"
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k "preview cursor"
```

The [program test](../../deposit_cursor_checks.blood) reads back 40 layers from an X1C archive. It checks part order, move type and endpoint against every positive XY extrusion, allowing 0.00052 mm for output rounding and parsing. All 10,698 moves including 708 arcs passed. The archive was byte-identical before and after navigation. The G-code digest matched [Build 207](../process207/results.json). The program test returns early without the profile variable.

For a separate strict comparison, open the [control rails](../plate206/README.md) with no per-part overrides. Compare each saved Studio program with **Compare G-code**. All three captures still differed at byte 24. **Show move** jumped to layer 1, move 1 in each case. Studio started on the other rail. The local preview highlighted an inner-wall G3 arc on part 1 ending at X 85.754 and Y 87.716 mm on the plate, or Y 85.716 mm in G-code.

The locator checks the preview program's entire affected layer for matching motion types, rounded endpoints and move count before marking a move. A missing or unverified match falls back to showing the full layer when available. This navigation never changes the byte comparison or approves a print.
