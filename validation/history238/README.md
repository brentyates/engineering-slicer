# History and mesh retention

Run the [everyday native suite](../everyday218/README.md#replace-linked-meshes-and-branch-from-retained-history) for a full-window exercise on 100 different revisions. The following cases isolate the retained geometry limit and prior file compatibility. All models are synthetic. No printer connection is involved.

## Pressure at 49 meshes

From the repository root with the pinned compiler and dependencies, run the following commands.

```sh
mkdir -p build
(cd validation/everyday218 && blood build --release --frozen -o ../../build/everyday-acceptance)
build/everyday-acceptance --history-obj > build/history-housing.obj
ENGINEERING_SLICER_HISTORY_OBJ="$PWD/build/history-housing.obj" BLOOD_NO_VERDICT_CACHE=1 \
  blood test --engine native --frozen --show-output --timeout 240 -k 'retained geometry pressure'
```

The [pressure test](../../mesh_pressure_checks.blood) runs only when that variable is set. Each of the 14 rings has 2,915 segments. The housing has 81,620 triangular faces. Replacing the original 100 times with identical geometry under different names leaves distinct source identities. Keeping 49 meshes costs 3,999,380 faces. A fiftieth would exceed four million. The timer includes repeated parsing, validation, planning, history updates and 49 input fingerprints. The test also jumps back 48 steps, moves forward 21 and creates a branch. It measures the engine without a window or checkpoint writer.

For a control, copy just the test file into a separate checkout of Build 237 at `90ac17a3110039a7ae4db5bb63ab428e22e7abc1`. Use the same absolute OBJ path in both checkouts. Build 237 refused replacement 49 while the oldest step was still counted. Build 238 validates the proposed retained set first and removes expired sources only after the edit succeeds.

## Previous writer

[linked-v1.recovery](linked-v1.recovery) is a version 1 recovery file from an isolated native Build 237 window. Its [compatibility test](../../history_fixture_checks.blood) checks the complete file digest and trailer, restores a copy through the startup recovery path, compares live input identities, jumps through undo and redo and edits from a prior step. Keep this fixture unchanged when the writer changes.

```sh
blood test --engine native --frozen --show-output -k 'mesh history restores'
```

To reproduce the scenario, start the earlier binary with two copies of `examples/bolt-rail.obj`, X1C, Z up, SuperTack and both motion limits on. In a new temporary home use the [live CLI](../../LIVE.md#bind-a-command-to-the-intended-plate) with each returned revision and the original target.

1. Set walls to 4, then infill to 25%. Rename the first rail to **Drive rail**.
2. Use `replace-source` with `examples/step.obj`. Both instances become 9 mm high.
3. In a temporary directory create another `step.obj` by changing the four vertices at Z 9 to Z 12. Replace the linked source again.
4. Set object infill to 32.5%, then jump to step 4. Wait until recovery is protected. This leaves four Undo transitions and two Redo transitions.

The fixture contains only the sample geometry and editing state. It does not carry an export approval. Never substitute a checkpoint from a personal project.
