# Evaluating Blood on Apple Silicon

Engineering Slicer has two goals. Develop a useful X1 Carbon slicer and evaluate how well AI agents can maintain a complex, performance-critical product written in Blood. This record describes an early experimental build.

## Build 218 document identity and save integrity

The [live protocol](LIVE.md#bind-a-command-to-the-intended-plate) binds commands to the one running window and one open plate. Each new launch draws a session identifier from the OS. Opening a document creates a new target even when the file is the same. The plate's undo position and [input fingerprint](document_input.blood) are separate from the window revision. The fingerprint includes exact binary64 coordinates, active instances and effective settings. Hashing uses bounded blocks and runs on the first inspection or successful command after invalidation. Camera changes and selection reuse the cached value. The digest describes in-memory inputs and is scoped to its schema. It excludes the external compiler, local template files and resulting G-code.

In an isolated Mac window the same rail opened twice at revision 1. The restarted window rejected the prior CLI target, a revision-only Build 217 command and a stale MCP batch with zero completed steps. No changes appeared in history. Rotation changed the revision but preserved the input hash. Reopening the rail in that window also refused the earlier target at the new revision. A fresh MCP batch compared four split orientations and previewed the upper flip without changing the original content. Apply produced a distinct hash. Slice and check yielded the Build 217 rail digest. Undo restored the original hash and clean step. [Regression tests](live_identity_checks.blood) also cover Pause, invalid targets and branching after undo. A target is a routing identifier. Access still depends on the local user's private socket and Pause.

[Editable saves](verified_save.blood) stage bytes beside the destination, check byte equality, decode the project and arrange the parts before publication. [File tests](verified_save_checks.blood) exercised a non-writable directory on macOS, malformed staged bytes, changed or deleted originals, saving elsewhere, simulated disk exhaustion and simulated interruptions before and after each filesystem mutation. After each simulated interruption the destination contained either the complete previous archive or the complete replacement. This does not recover unsaved work. A concurrent writer can still intervene between the final metadata check and replacement. The Mac dialog itself remains to be exercised.

The four-worker uncached native run passed 947 of 947 in 34.47 s with local profiles and fixtures. The suite count includes tests that return early without local prerequisites. The [public runner](validation/everyday218/README.md) records executed, unavailable and skipped cases separately. An integrated development run measured 48 ms for preflight, 455 ms for the split rail, 71 ms for the held wedge and 365 ms for the mixed plate, including process launches and file operations. All four passed, with one explicit native interruption skip. Commands still slice synchronously. No physical job ran.

## Build 217 split placement

The [split exercise](validation/split217/README.md) compares four orientations in a single native document, CLI plan or MCP plan. Parallel development covered cap geometry, layout and the viewport. Integration caught three failures on real executions. Plate-relative binary32 storage could perturb an exact brim gap, so the cutter now stores XY relative to the part center. A scaled 6 mm shelf at 60% or 70% could miss its decimal plane by a binary64 rounding error. Placement now snaps Z within 10⁻¹² mm. A separate corner-contact regression requires a shared section after subtracting shelves on the same binary32 grid.

A combined ledge split at Z 32 mm initially failed the mixed wall height audit. The emitter carried a 0.4 mm bridge label into the next object's ordinary walls. Tracking the declared thickness across object boundaries restored one 0.2 mm comment on this example. All other lines matched. The original audit passed on the 160-layer ledge and on two 45-layer step projects with one copy scaled to 65%, before and after splitting it. The three reopened programs matched their respective originals byte for byte. A rail with two neighbors also replayed under four margin settings covering no extra margin, skirts, an 8 mm fixed brim and both.

With four Blood workers the uncached native suite passed 936 of 936 in 35.41 s. The overlapping release build took 14.86 s. The fixed X1C preflight retained the 7,096 moves and digest of the previous build. Five successive CLI comparisons of the rail reported 225.71, 217.99, 218.09, 217.58 and 217.28 ms internally. Each included four trials and their replays. All five returned identical choices, also matched by headless MCP. The live app switched the visible placement twice without a document edit. Applying the upper flip and checking yielded the reviewed digest `469488375C16F79C29FB936817914026D25A72E3F06F4DA263758A0B54772905`. One Undo restored the unmodified document.

| Rail at 3.8 mm | Moves | Arcs | G-code bytes | Isolated wall mm | Studio mm | Distinct Studio programs in 3 runs |
|---|---:|---:|---:|---:|---:|---:|
| Both as placed | 7,548 | 317 | 476,182 | 97.877 | 97.815 | 3 |
| Both, flip upper | 7,439 | 317 | 463,514 | 0 | 0 | 2 |
| Upper only | 3,294 | 123 | 285,498 | 97.877 | 97.818 | 1 |
| Upper only, flipped | 3,185 | 123 | 272,826 | 0 | 0 | 3 |

All twelve independent Studio comparisons agreed on 21 layers and measured XY extents. Every Studio program differed from Engineering Slicer at the first layer of extrusion. All four Engineering Slicer projects passed internal byte replay. For the flipped upper with both parts retained, the simulated lower openings were 8.374 mm and the three upper openings were 4.393 mm. The isolated wall estimate cannot establish printability or physical dimensions. Hardware remains untested.

The bundled wedge check also exposed a cross-version difference. Reopening the Build 216 cut still produced its recorded program (`397873D9…`). Making a fresh 7.8 mm cut using the part-centered mesh representation produced a different program (`8C7234A1…`). The first change was an extrusion value on line 761. Some emitted coordinates moved by 0.001 mm. Both programs contained 4,084 moves on 39 layers. The signed app's new cut matched the new independent CLI cut, and Undo restored the original held wedge. Keep both results distinct when comparing releases.

## Build 216 development batch

The [horizontal cut exercise](validation/cut216/README.md) used parallel work on cap triangulation, part placement and native preview. Integration added the isolated slice and replay, shared revision handling, CLI and MCP checks. The mesh clipper reused the sample cutter. The original sample path still rejects holes. The part editor can bridge simple enclosed holes and checks the summed cap area, winding, volume and paired mesh edges. A focused rail test initially assumed the wide counterbores faced upward. The actual mesh places them on the bottom. Tests now check both cut heights against their respective areas and exclude every bore center.

The final uncached native suite ran 919 tests in 30.61 s with four workers. The release rebuild in the same checkout took 9.60 s. The two runs overlapped. The fixed X1C preflight retained its 7,096 moves and original digest. Full project checks below ran as concurrent jobs with three Blood threads each. Durations are individual observations including replay. They exclude package readback and Studio.

| Plate | Retained piece | Check ms | Moves | Arcs | Reopened G-code bytes |
|---|---|---:|---:|---:|---:|
| Wedge | Lower 7.8 mm | 16.5 | 4,084 | 0 | 253,901 |
| Rail | Above 3.8 mm | 29.5 | 3,294 | 123 | 285,498 |
| Pose A | Lower 99.4 mm | 6,532 | 247,884 | 13,400 | 11,657,727 |
| Pose B | Lower 99.0 mm | 2,442 | 308,047 | 16,120 | 16,417,938 |

All four cut programs reproduced every byte on local replay and readback. The native trial, checked headless project and applied document matched for both private poses. Undo, slice and recheck restored the original program digest and narrow-tip hold for each. No uncropped input was approved through a warning override. These cuts remove roughly 0.189 and 0.406 mm of real height. Only use a cut where the missing material is acceptable.

Studio 02.08.02.61 sliced each cut three times. All twelve comparisons aligned on non-bed model intervals and differed at byte 24 and on first-layer extrusion. The maximum span differences were zero within tolerance on the two public models, 0.360 mm on pose A and 0.475 mm on pose B. The private Studio references varied in bytes across repeats. The cut poses retained 150 and 89 outline warnings and 111 and 74 skipped wall loops respectively. Wall isolation and actual print quality remain unresolved. No printer test was performed.

## Build 215 development batch

The [shoulder exercise](validation/island215/README.md) compares an isolated wall failure with three identical Studio references. Separate agents checked the underlying mesh, reviewed the smaller bead for overfill and exercised the native endpoint marker. A review found that a long 0.40 mm sliver could pass a source area cap but take two almost coincident passes. The new recovery also bounds path length and deposited volume and requires clearance on the preceding section. The existing whole-layer terminal fallback is unchanged.

For quick iterations, `probe-walls` indexes only selected midplanes and the sections immediately below them. The table uses the same three saved poses as Build 214. Each requested layer was already known from a full estimate. In each of five trials the probe and full estimate reported the same extreme shortfall at this layer. The probe cannot find the worst layer without prior information. It only checks the outer wall. The full estimate includes the rest of the slice and can also see other deposits.

| Pose | Layer | Shortfall mm | Full estimate ms | Probe ms | Ratio |
|---|---:|---:|---:|---:|---:|
| A | 402 | 14.872 | 2807.511 | 51.734 | 54.3× |
| B | 119 | 138.468 | 741.597 | 51.188 | 14.5× |
| C | 814 | 55.121 | 2861.024 | 51.937 | 55.1× |

For each saved plate, set `BLOOD_THREADS=4`, warm up both commands once, then alternate `probe-walls PROJECT.3mf --layers N` and `estimate PROJECT.3mf --plate supertack` five times on the same release build. Time each process from the shell including startup and JSON redirected to disk. The table uses independent medians from the run after native tests finished. The combined ratio of the three sums is 41.4×. This measures one development operation. Build times, diagnosis, code review and end-to-end throughput are separate. The first uncached native suite ran 908 tests in 47.34 s while other tasks were active.

The missing island on B was one layer earlier, at Z 23.6 mm. The largest wall span difference against Studio fell from 138.078 mm at layer 118 to 0.475 mm at layer 300. The still smaller section on layer 119 fits neither width. Both programs skip it. On C the distant island at layer 814 is only 0.234 mm deep. Both programs stop their rightmost model wall at X 134.085 mm. Studio has support farther out. The warnings remain visible. A and C retained their prior program digests. All three still differ from Studio at the byte level. A and B remain held for missing top sections. No physical print was run.

## Build 214 development batch

The [wedge](validation/tip214/WEDGE.md) exposes the gap between a scheduled layer and actual extrusion. Three parallel tasks covered fill recovery, native tip inspection and the independent deposition scanner. Integration added a 36-angle geometry screen, staged replay, headless planning and the shared document actions. The final run on the M4 Max using the Build 210 command and fixtures passed 898 of 898 tests in 33.882 s. The standalone scanner passed three additional tests.

One early angle screen formatted negative whole degrees using an unsigned length helper. Comparing each numeric angle to the command that would apply it exposed the mismatch. An integrated run also showed that the trial reported only motion time. It now uses the window's full preview estimate. For one private 86k-triangle part, a −0.25° Y adjustment changed the deposited count from 497 to 494 and removed one skipped top section. The native trial and applied preview agreed on 13,431.88 s, 33.27 g PLA and the program digest. The screen took about 0.09 s on an earlier CLI run. A complete CLI check took 7.03 s. The trial still showed edge gaps on 146 layers, a maximum shortfall of 22.638 mm and 344.96 mm of isolated walls. It is unsuitable as evidence of print quality.

The three private poses from Build 213 were each sliced three times in Studio 02.08.02.61 using the installed Standard profile and normal automatic supports. The scanner counted positive model deposition separately from support. The following table lists Studio first in paired columns.

| Pose | Header Z mm | Last model Z mm in both | Model planes in both | Support planes | Support-only planes | Studio repeats identical to first |
|---|---:|---:|---:|---|---|---:|
| A | 99.6 | 99.4 | 497 | 413 / 399 | 128 / 0 | 0 of 2 |
| B | 99.4 | 99.0 | 495 | 129 / 120 | 4 / 0 | 0 of 2 |
| C | 171.2 | 171.2 | 856 | 649 / 838 | 474 / 0 | 2 of 2 |

All nine Studio comparisons differed at byte 24, instruction 1 and the first extrusion on layer 1. No complete layer blocks matched. The first two poses remain held for missing tips. Pose C had failed at layer 812. An open inset had left just a clockwise hole with signed area −9.291 mm². The existing repair verifies the hole stays empty and checks the resulting solid and sparse areas. Applying that repair on X1C Classic recovered the layer. Reopening reproduced all 24,039,048 bytes. A 55.121 mm outline shortfall on layer 814, skipped wall loops, isolated walls and opening warnings remain. The public regression uses a synthetic channel and bore. No private files or printer programs are distributed.

## Build 213 development batch

Three parallel tasks developed the rigid transform, visible triangle selection and contact-plane search. Integration covered native controls, history, shared actions, headless plans and archive replay. Blood flagged an unhandled integer overflow during the first check. A rendering test initially looked for counterbores on the wrong side of the rail. The corrected fixture explicitly faces the original Z=0 side upward and checks both the recessed triangle and surrounding raised surface. The final native run passed 890 of 890 tests in 34.556 s on the M4 Max with the Build 210 command, profiles and private fixtures below. This measures local test turnaround.

The [angled rail exercise](validation/face213/README.md) is reproducible with the shipped model. A second exercise used two private parts with sloping contact surfaces. Starting at 48.259 and 32.338 mm high, both became 5.000 mm high to three decimals. The native window and checked CLI project agreed on 25 layers, 8,391 deposits and 2,263 arcs. The CLI check took 127 ms in one run. The initial layer had 611 moves. Three Studio slices with fixed placement agreed with each other and matched the measured Z, layer count, wall extents and zero isolated wall length. Each differed from Engineering Slicer at byte 24, instruction 1 and extrusion 1 on layer 1. Those parts and their programs remain private.

A private 86,118-triangle case showed why the slicing grid cannot inherit the old list of tiny triangles after rotation. A change of basis moved edges across micron rounding boundaries. The first three poses failed mesh validation. Reclassifying without dropping facets and checking exact edge pairing allowed all three editable exports. One orientation failed solid fill validation at layer 812. Two had matching replay bytes but deposited 497 of 498 and 495 of 497 scheduled layers. Checked export stayed blocked. For the former part, 0.16 and 0.24 mm trials also failed. Changing orientation remains necessary. Angle edits store a newly oriented binary32 mesh. Repeated edits can accumulate rounding error and retained meshes cost memory. Undo returns the original mesh directly.

## Build 212 development batch

Three parallel tasks covered the native comparison, project metadata and archive validation. Integration covered job eligibility, per-part slicing, shared actions and the CLI and MCP interfaces. The first integrated implementation could pass internal checks while adding an extra layer. [Independent Studio runs](validation/height212/README.md) exposed the half-layer boundary. Tests now cover both sides of the boundary and the exact tie.

Using the Build 210 native test command below with private fixtures and installed profiles, 874 of 874 cases passed in 44.625 s. After guarding clicks on the active height, all 874 passed again in 30.169 s. The profile resolver passed its three separate tests. The timing variation and overlapping work do not establish a 10× productivity gain.

The [height comparison](LIVE.md#compare-layer-heights) returned identical results from the live window, CLI and headless MCP for the rail. Applying each alternative reproduced its estimated program hash after slicing and checking. One undo restored the clean plate each time. The upright rail had isolated wall warnings for all three choices.

| Height mm | Top Z mm | Estimated seconds | PLA g | Program SHA-256 |
|---|---:|---:|---:|---|
| 0.16 | 8.04 | 1269.60 | 4.18 | `B9342A059E149A02DD6CDB87F699FA60AE967F37F5C0B21156A36D16F146515A` |
| 0.20 | 8.00 | 1168.46 | 4.33 | `81AA0EABC6522B5E3EC359C36A44681638087FD10E1C0704109C0E34AF59991F` |
| 0.24 | 7.88 | 1114.96 | 4.45 | `49DDA27F399F030F8F1A46F53B833D7E7A71732532182E96112FCBEDD1EEAC64` |

The CLI comparison took 0.070 s for the rail and 0.204 s for the mixed plate on one local run. The mixed project exported at 0.24 mm and reopened with the predicted program hash, 333 layers and a top Z of 79.88 mm. Wall and opening warnings remain. With the private fascia substituted for the rail and `--support` added, the same comparison took 12.051 s. All three choices reported a model edge out of reach. A coarser grid cost more time and material than 0.20 mm on this part. The window still runs comparisons synchronously. These are planning measurements only.

## Build 211 development batch

The [mixed plate exercise](LIVE.md#arrange-and-check-a-mixed-plate) used one bolt rail, one coupon and one post. The live native window, CLI export followed by a fresh project check, and headless MCP plan baseline returned SHA-256 `8E4DE80CDE2B2A82B7EA230D883389BCD983FFCF79EB51FAD3689D387EB36FD2`. The program had 400 layers, 20,786 deposits and 569 arcs. Move 741 of 821 on the first layer had a planned peak flow of 4.501 mm³/s. Isolated walls on layer 21 and the round openings still need review. This is an offline replay result.

The first integrated test with an outer brim and a skirt failed. The paths added the skirt distance to the brim, but the leveling area took the larger of the two. A deposited centerline crossed the rear edge by 3.272 mm. The corrected bounds include both allowances on each affected part. The independent G29 check still rejects a displaced deposit. A second integration case needed a 9 mm gap for skirts on the three objects. The explicit fit-adhesion edit rearranged them without rotating or losing the per-part settings.

Three agents implemented packing, path metrics and adhesion controls in parallel with shared history and integration work. Blood caught a fixed array passed where the packing function needed a mutable vector and two unhandled integer parsing failures. With the same M4 Max, Blood 0.0.28, four jobs and threads, installed Studio profiles, private Mac fixtures and fascia as below, the native run passed 864 of 864 tests in 44.080 s. A normal macOS Quit request preserved a dirty document for confirmation and rejected a live undo. A clean restoration to step 0 allowed the test process to exit normally. Forced termination and crash recovery remain outside this check.

## Build 210 development batch

Three agents worked on clearance, layer navigation and process comparison in parallel. The integration work included mesh replacement, multi-file import and the shared document commands. Blood caught a borrowed placement held across a mutation, an array passed to a vector parameter and missing desktop service wiring in a dismissal test. The collision test originally used a replacement smaller than the old part. Reversing the fixtures exercised refusal and rollback. On the M4 Max with Blood 0.0.28, four jobs, four threads, installed Studio profiles, the Mac fixture kit and the optional fascia enabled, all 851 native tests passed in 28.182 s on the final warm run. An earlier run took 43.585 s. These measure local test turnaround, not a development speedup.

```sh
BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360
```

For the [rail trial](LIVE.md#compare-process-settings), the X1C front margin required an 11 mm shift. The live window, CLI plan and headless MCP plan agreed on the current and trial program hashes. Applying and checking the trial reproduced its predicted hash.

| Rail process | Seconds | PLA g | Isolated wall mm | Program SHA-256 |
|---|---:|---:|---:|---|
| Two walls, 15% | 1168.79 | 4.326 | 97.877 | `178733884CA792D0EE2A6C842A1B907DC447DB6C176853557DF4EE6013446120` |
| Four walls, 30% | 1444.02 | 6.053 | 226.216 | `5E51CC71B829EEFF54BF93FB7B365629FE44EA4CE42B7C7DA1E1F182D3F20839` |

Both variants flagged isolated walls. More material alone does not establish a better part. On the private Bore, Light, Ring and Spur projects the baseline hashes matched [the ordinary regression set](validation/review200/ordinary.json). Spur retained its out-of-reach edge warning in both variants. These comparisons establish internal replay consistency. Studio byte equality and physical performance require separate evidence.

## Build 209 development batch

Three parallel coding agents handled placement, visibility and preset storage. Shared document commands and integration were developed alongside them. The integration run caught a collision when duplicating a part after deletion. Duplicate now recomputes automatic placement. Clone retains existing centers. No overall speedup has been established from one batch.

On the same M4 Max with Blood 0.0.28, installed Studio profiles, local kit and fascia enabled, 836 native cases passed in 33.278 s. A new dense-grid regression was refused by the compiler because the test passed ownership to a read-only parameter. After correcting that call, the single test passed in 6.297 s. It saved and reloaded 44 instances with 2 mm gaps and checked every center. Both timings include compilation.

The [six-rail steps](LIVE.md#replay-plate-edits-offline) produced identical placement records through export and headless MCP plan. Checking the reopened editable project matched the live window's X1C program, SHA-256 `C9C33D65548AECDA1FE5767C764B959674FBEF0DB44D4632C8C89FDD0C1DF6BC`. The program contains 44 layers, 41,971 deposits and 4,847 arcs. Live visibility isolated 24 infill moves on part 5 out of 592 deposits on layer 26. Isolated wall paths remain on layer 23. This is an internal replay comparison. No physical validation or Studio equality is implied.

## Build 208

On the same M4 Max and Blood 0.0.28 toolchain, a four-job incremental release build after adjusting the preview layout took 4.175 s. The native suite with four workers, installed Studio profiles, the private fixture kit and the fascia model ran 827 tests in 30.119 s with verdict caching off and no failures. Timing includes compilation and is a single observation. The private files are excluded from the public repository. Use the commands below for a local run.

[Move-by-move validation](validation/preview208/README.md) checked all 10,698 rail deposits against the packaged program. Reusing the emitter's stroke counter adds one count per layer. The cursor stores array offsets without copying the path geometry. Seeking scans from the start of the layer, so seek cost can still grow with move count. Interactive frame times have not been measured.

A separate 614-layer local part reproduced the previous program digest. On layer 563 the agent navigated from the first support move through move 612 to the last sparse infill at move 1,224. A request for 1,225 was refused without a revision change. Returning to the edge warning restored the full layer. The warning remains unresolved.

## Build 207

The test machine was an Apple M4 Max with 128 GiB RAM on arm64 macOS 27.2. The compiler was Blood 0.0.28, with the packages pinned in [package.lock](package.lock). Installed Studio 02.08.02.61 supplied local profile resources. The main checkout's incremental release build took 12.451 s with four compiler jobs. Compilation costs are separate from the following slicer measurements.

[Two-rail experiment](validation/process207/README.md) with four worker threads, five checked exports per case, alternating control and edited plates in fresh processes. Use `elapsed_ms` from `package-checked`. Median elapsed time was **73.18 ms** for the control and **107.44 ms** for the edited plate. [All samples and output hashes](validation/process207/results.json) are included. These are warm-machine observations. They do not establish a speed advantage over another slicer.

The native suite ran 825 tests without reported failures in 25.791 s with the local fixture kit, X1C profiles and fascia mesh enabled. An independent offline kit ran 31 checks in 2.574 s and 12 filesystem steps in 0.939 s. Private fixtures and prior project archives are excluded. Some tests return early when a fixture or external profile is absent, so the count alone cannot show how much was exercised.

## Reproduce

After fetching dependencies, run the following from the checkout on Apple Silicon. Use the profile variable documented in [the quick start](README.md) when available.

```sh
export BLOOD_THREADS=4 BLOOD_JOBS=4
time blood build --release --frozen -o build/engineering-slicer
time BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --show-output --frozen --timeout 360
```

Follow the [two-rail procedure](validation/process207/README.md) with fresh output paths. Report the machine, compiler, worker counts, input versions and complete hashes. Distinguish a clean build, a cached build and slicing time. Keep installed Studio comparisons independent of replay against a local digest.

## Development findings

* The same document code handles manual edits and agent edits. Native field drafts prevent an agent from applying a conflicting edit. One application of both part settings creates one undo step.
* The first manual trial exposed stale camera focus after switching parts. The signed build was retested through live MCP. A regression test now checks projected centers on both instances.
* Summing the extrusion volume while emitting each layer provided material estimates by part even as order reversed. The control and edited runs produced identical measurements for rail 1. This avoids a second pass through the geometry.
* The native tests, local execution and archive readback support further engineering work in Blood. They do not demonstrate hardware reliability, long-session stability, feature parity, physical strength or multicolor readiness.

## Build 219 background slicing

The window owns the thread handle and the editable document. The worker receives [active assets and effective inputs](slice_snapshot.blood) and returns an owned result. Blood's thread boundary required resolving the machine scripts before launch because the environment capability cannot move to the worker. A shared atomic reports progress and a cancellation source signals the worker. The event loop handles pending edits before it checks completion. Explicit ownership requires joining on exit and releasing both shared handles on spawn refusal. [Worker tests](slice_worker_checks.blood) exercise those paths.

With Blood 0.0.28 and four workers, the uncached native suite passed 953 of 953 in 51.77 s with local profiles and fixtures. Release compilation took 4.09 s during the run. Other work ran concurrently, so these times should not be used for a compiler speed comparison. Preflight retained 7,096 moves and program SHA-256 `17468C38F51E576F321CA057437D7ABEF0D722783A3AAC5E6BD0CDC447C84B24`.

Four consecutive [native acceptance runs](validation/everyday218/README.md#native-interruption) passed all five cases. On 24 rail instances the first job reached cancelled in 55–57 ms, the second was superseded in 18–19 ms and the edited retry completed in 205–213 ms. These times start at queueing and include UI polling. They do not measure cancellation latency from the click. Orbit worked during the first job and zoom survived the retry. In a separate isolated window the live MCP batch `slice` then `check-project` reached revision 4 from 1 and offered checked export without dirtying the rail.

Snapshot creation, input hashing on a cache miss and script resolution still use the window thread. Cancellation is cooperative at part, layer and stage boundaries. Support planning and estimation can delay shutdown. Checks, comparisons and imports remain synchronous. Frame latency on large meshes, repeated window teardown, recovery and physical X1C behavior remain unmeasured.

## Build 220 background project checks

The same worker slot can now replay a frozen preview. [Review snapshots](review_snapshot.blood) copy the toolpaths and packaging inputs, excluding old receipts, emitted spool bytes and undo history. Cancellation is cooperative between archive operations, within the reslice and before motion readback. A running readback can still delay cancellation. The input snapshot and template lookup use the window thread. Export is withheld while either job runs.

With Blood 0.0.28 and four workers, the uncached native suite passed 959 of 959 in 36.63 s with local fixtures. The compiler refused a borrowed loop string in a test on the first run. Cloning the action name into the owned request resolved it. The [native runner](validation/everyday218/README.md#native-interruption) passed five of five cases in three consecutive runs. On 24 supported rail instances the edited review took 2,765–2,800 ms, and a zoom command during replay returned in 12.6–15.1 ms. These are request round trips, not display frame times. All three CLI and native pairs permitted checked export and matched program SHA-256 `4D045C07DBFF9C42E1245E32F1C123B6ED205D84ABDC41A47896F1A5B600AB67`. A separate native MCP batch completed slice, check and layer selection at revision 6 without dirtying the project. Hardware remains untested.

## Build 221 light workspace

The [native workspace](studio_workspace.blood) uses a light window, familiar process categories, a full-bed starting view and independent layer and move controls. The [scene test](studio_workspace_checks.blood) draws at 1120 × 720, 1440 × 900 and 2560 × 900 points. It dispatches pointer events to the process tabs, object list selector and sliders, checks the endpoints and verifies that the upper-right action fits. The native Mac window was also visually inspected with the rail in Prepare and at layer 21 in Preview. The [everyday walkthrough](FAMILIARITY.md) tracks remaining gaps.

The first UI pass changed one frozen archive hash because export reused desktop model shading for thumbnails. The printer program still matched. Moving the fixed lighting and palette into [thumbnail generation](sliced_plate.blood) restored the archived bytes without changing the fixtures. All seven frozen archive and viewer pairs passed. The public rail and mixed-plate archive digests matched Build 220. With Blood 0.0.28 and four workers, 961 uncached native tests passed in 36.61 s with local prerequisites. All five public cases passed with the isolated window enabled. This evidence covers software behavior. Physical printing and user familiarity remain unverified.

## Build 222 process controls

A single Blood table describes 19 numeric fields for the native editor, search and live inspection. A [headless scene test](number_editor_checks.blood) sent character and pointer events through the real sidebar, including the Changed view. Separate [rate checks](process_numbers_checks.blood) exercise five independent extrusion targets and the profile wall target. The macOS integration run exposed a live client assumption that the success field came first in JSON. The client now reads the root Boolean regardless of field order.

In an isolated window, start with the original two-wall bolt rail at 15% infill. Use the same target and refresh the revision after each batch. Slice and check each state. Compare the program SHA-256 reported by the app.

| Global edits through live MCP | Checked program SHA-256 |
|---|---|
| Four walls, 32.5% infill, first layer 35, first fill 65, inner wall 60, internal solid 50 and top 45 mm/s | `50E45BF76EAD6F47C82B6717EABEF974A615893322E41F57B2D47776ACB905C7` |
| Reset walls and infill, retaining the five speed changes | `4BD752B4654802045B9DE0C7A0F7DD8EB9A38C18FBC13D3D44B600062C1D583D` |
| Reset the five speeds, then separately repeat from history step zero | `81AA0EABC6522B5E3EC359C36A44681638087FD10E1C0704109C0E34AF59991F` |

Both restored states matched the opening input digest. Resetting left 14 undo entries and zero numeric differences. Returning to step zero restored the clean save position. This is an internal replay check. Studio comparisons and hardware qualification remain separate.

The uncached native suite passed 972 tests with local fixtures and four workers in 45.42 seconds during concurrent development. The public runner passed all five cases including cancel, supersede and complete in an isolated window. The 24-part CLI and desktop checks agreed on `4D045C07DBFF9C42E1245E32F1C123B6ED205D84ABDC41A47896F1A5B600AB67`. These are single-run observations.

## Build 223 printer, plate and filament setup

The native [setup sidebar](setup_sidebar.blood) and live inspection use the same job and [compatibility report](setup_report.blood). The [compact test](printer_setup_checks.blood) exercises the actual buttons at 1120 × 720. The [color test](spool_colour_checks.blood) checks undo, redo, editable 3MF persistence and equal program bytes after reloading two copies. The [report tests](setup_report_checks.blood) compare individual conflicts with X1C bounds and include an opt-in experiment that passes its own checks.

A preset built from the default job initially lost the rail's wipe and flow limits. The visible process numbers all matched while the program digest changed. Moving the existing project limits into the replacement job preserved them. The regression test now compares the full input identity and the per-object choices. This was a state ownership error in the application. Static typing alone could not distinguish a project preference from a process default.

Repeat on the original editable two-wall bolt rail with wipe and flow limits enabled. Inspect before editing and follow each batch with the latest revision. Use the desktop live MCP actions in [LIVE.md](LIVE.md#inspect-the-printer-and-material).

1. Set display color EA722B and height 0.16. Switch to Textured PEI with `build-plate`. Expect 55 °C and the note to choose SuperTack or use 0.20 mm.
2. Apply `x1c-preset` with textured-pei. Check both limits are still active and the note has cleared. Slice and check. The recorded program SHA-256 was `C1CB9009EA29BCBF21EF46ABC95088377EC445B3C04399DC0B14F1A680EF890F`.
3. Return to Prepare, switch to SuperTack with `build-plate`, slice and check. Inspect the orange paths with `filament`. The recorded program SHA-256 was `81AA0EABC6522B5E3EC359C36A44681638087FD10E1C0704109C0E34AF59991F`.
4. Return to history step zero and replay. The opening input hash returned and the original blue rail matched the orange SuperTack program. Both warned about isolated walls on layer 21. These offline comparisons do not establish physical print quality.

The uncached four-worker native run passed 981 tests with local fixtures in 45.64 seconds during concurrent development. All five public acceptance cases passed. The interrupted 24-part native replay and CLI agreed on the Build 222 program digest.

## Build 224 selection and camera controls

The [orientation cube](view_cube.blood) and [Move handles](move_handles.blood) use the same orthographic projection for drawing and hit testing. Pointer positions use the full 1440 × 1080 logical image at both render resolutions. [Native input tests](selection_checks.blood) exercise a cube click, a Command-modified pointer event, keyboard selection, fine movement, cancellation, text focus and a constrained drag with a six-decimal coordinate. Initial event formatting rounded both axes to three decimals. Keeping full precision through the drop message prevents unintended movement on the fixed axis. Coordinate readouts remain rounded.

The [selection](selection.blood) is local to the window. The same [group edit](group_move.blood) applies to a drag, a live command or a keyboard nudge. Moving members may occupy one another's vacated positions. Clearance against the remaining objects and the X1C cutter is checked before committing the entire translation. The [group tests](group_move_checks.blood) cover undo and editable project reload.

Repeat with the original editable bolt rail, both motion limits on, in an isolated native window. Inspect before taking the first step. Send the following [live commands](LIVE.md#move-a-selection) with the current target and revision.

1. Duplicate twice, choose iso and select parts 1 and 2. Enable Move. Set the selection anchor to 78.25,72.75. The second center should be 78.25,98.75 and the third 128,154.
2. Request 128,128. The window rejected this with “Part 2 too close to part 3”. The input digest, three undo steps and revision 7 were unchanged.
3. Nudge fine-x+, slice, check and choose iso. The first two X centers became 78.35. The 40-layer program SHA-256 was `CEEFFB60071F7D1E195D4BB2E3B72F91F4A87FC36C2904B198A166840CFDCA1C`. The isolated wall warning on layer 21 remained.
4. Visit bottom, front, rear, left side, right side, top and iso in Preview. The input and program hashes, review and four undo steps were retained. Return to Prepare and undo twice. The three original centers and input hash returned. Jumping to history step zero restored the clean single rail.

The uncached four-worker native run passed all 991 tests with local fixtures in 33.68 seconds. The five public acceptance cases passed, including the unchanged 24-part program. A separate 1200 × 800 visual check of the installed Studio Prepare workspace led to moving the cube to the bottom left. Neither the simulated inputs nor the screenshots establish physical device usability or hardware print quality.

## Build 225 local recovery

On the Mac with the pinned compiler and four workers, the uncached native run with local fixtures passed 1,004 of 1,004 tests in 47.04 seconds during a concurrent release and acceptance run. All five [public cases](validation/everyday218/README.md) passed. The 24-part replay agreed with the CLI. Run `blood test --engine native --frozen -k recovery` for the 23 focused cases, including the [worker and archive tests](recovery_checks.blood). The compiler caught a borrowed string escaping from the orphan-file scan and a test that could exit without consuming a live thread.

### Repeat the interruption check

1. Use an isolated HOME with a Library/Caches directory. Launch the native window with a disposable editable bolt rail on SuperTack, both motion limits on. Record the original file digest. Inspect the target and revision before edits.
2. Use the live CLI to replace the selected model with a separate copy of `examples/bolt-rail.obj` named `linked.obj`. Compare cuts at `both,3.8`, then apply the reviewed `both-flip,3.8` via live MCP. Wait for `protected`. The checkpoint occupied 665,182 bytes with mode 0600.
3. Force-quit only the test child. Move the linked OBJ offline. Relaunch with the same isolated home. Confirm the native preview shows both halves, that a live undo is refused, then restore a copy. The restored input matched `8C34AEE16B77901D90FABFF12D4489D480899D549224158E85ADB98ECC37A652`. The review was empty. Two undos matched the linked and initial input digests. Two redos restored the split.
4. Slice and check. The 21-layer program replayed with digest `FA43A1A6FA3F5E2067682471E6ED1EADCC9EB161575DC336FB6B623A7474E4F4`. Use the Mac Save panel to save a new copy. Undo and confirm Replace on that disposable copy. Both saves cleared recovery. The original archive digest stayed unchanged. An automated filename entry led to a doubled .3mf suggestion once. Editing the stem allowed overwrite and the next panel showed one extension. Cancel kept the revision unchanged.
5. Repeat the interruption and use Inspect history, Discard and Delete recovery copy. The native prompt showed both edits and removed the checkpoint only after confirmation.

The worker encodes and verifies one copy at a time. The UI thread still copies referenced meshes and loads recovery at startup. Save and close can wait on a writer. Large-plate latency and peak memory remain unmeasured. The first schema checks version compatibility and refuses unknown versions. No older released schema exists for a migration test. This workflow provides offline evidence only.

## Build 226 Preview controls and timing

Use the pinned toolchain and four workers. The uncached native suite passed 1,011 of 1,011 in 34.51 seconds with local fixtures. The five [public acceptance cases](validation/everyday218/README.md) passed. The 24-part run selected layers 5–10, inspected move 2 of 2,593 on layer 10, and identified support on part 24. Moving the floor retained the marker. Changing the top cleared it. The CLI and desktop programs both matched `4D045C07DBFF9C42E1245E32F1C123B6ED205D84ABDC41A47896F1A5B600AB67`.

For a separate Mac run, open the editable upright bolt rail on SuperTack with both motion limits enabled. Slice, check, choose iso, then use live MCP to select `range=8,33` and move 15. Open **Time by type**. Drag the floor to layer 16 in a 1440 × 900 window. Resize to 1120 × 720 and press `]`. The floor moved to 17 and the deposit stayed at 15. Drag the top below the floor. The two handles met at 17, selection cleared and both handles remained usable. Drag the floor back to 5. All steps retained the checked program, input identity, zero undo count and the isolated-wall warning on layer 21. The G-code SHA-256 in Builds 225 and 226 was `81AA0EABC6522B5E3EC359C36A44681638087FD10E1C0704109C0E34AF59991F`.

All 13 estimate rows matched the CLI and summed to 1,168.4593927918468 seconds across these views. The planner keeps the feature on each queued move and accumulates durations after lookahead. This avoids a second parse and preserves the existing motion total. Physical motion and heating times remain unmeasured. Pointer and key events were synthesized against the Mac window. Trackpad deltas have automated coverage only.

### External viewer limitation

The isolated Bambu Studio 02.08.02.61 Mac app exited unexpectedly during raw G-code import of that rail. The raw file digest matched the checked archive. Studio displayed Preview with its own two-rail control behind the first-run wizard, then also exited abnormally on shutdown in a different operation. These observations establish no cause. The app, CLI and MCP now warn about raw G-code compatibility. The verified program remains unchanged and the supported review path is native Preview. No physical print was attempted.

## Build 227 direct transforms

The pinned native release built in 5.66 s. The full uncached native test run with four workers, local profiles and the fixture kit passed 1,023 cases in 50.29 s alongside the release build and acceptance work. The focused run passed 45 cases. Preflight retained 7,096 moves. All five public acceptance cases passed, including cancellation, supersession and the 24-part program comparison. These overlapping timings measure a development run and cannot establish a speedup.

In an isolated light Mac window, open the upright bolt rail on SuperTack. Press R and Shift-drag the Z ring to 75°. A live wall-count edit was rejected during this draft. Press Return, then S, Shift-drag a corner to 130% and press Return. Both edits held the XY center. The final dimensions were 40.772 × 73.864 × 10.4 mm. Slice and check the project. The reopened program matched a separate CLI export and check using `rotate-part z,75` then `transform percent=130`. Both gave 52 layers, 5,626 moves and SHA-256 `B426F1C850C6CF4FF479A7CE97C40619A69D061F3A4EE9058DED22A59E246215`. The isolated-wall warning on layer 27 remains. Two undos restored the input hash and a clean document. Escape dismissed separate live proposals for 130% scale and −22.5° around X without adding history.

During development a shortened status string ended inside the UTF-8 degree symbol. Blood checked the string slice before the attempted UTF-8 conversion, terminating the window. Recovery retained the previous rotation but the interrupted scale had yet to save. The shared truncation helper now backs up to a code point boundary before slicing. Regression tests cover degree symbols, CJK characters, emoji and each prefix of a transform message. The final drag, commit and replay succeeded. The window tests used synthetic input. There was no printer test.

## Build 228 Preview navigation and public fixtures

The release build took 6.92 s with four workers while the full native suite was running. All 1,027 uncached native tests passed in 56.40 s with the local fixtures. Preflight produced 7,096 moves. The [public runner](validation/everyday218/README.md) passed all seven cases with `--native` and the installed X1C templates. The 24-part run reported 54 ms for slice cancellation, 134 ms for check cancellation and 14.88 ms for one live zoom during replay. These are individual observations. A latency distribution remains open.

For the [generated sensor housing](validation/everyday218/README.md#reproduce-the-curved-housing), the checked Mac preview and independently inspected archive had the same program SHA-256 `7BC8CDF2AEB013E6197592F822D4CCA77E78A2A2D2100AE9D95631AA511C0F67`. Its 320 layers contained 14,678 moves with 2,016 arcs. The largest reported arc error was 0.011763 mm against 0.012 mm tolerance. To repeat the navigation test, start from layer 161. Type G then 290. A live request to change layers while typing was refused. Press Return. Select move 16 and type the range 110-290. Confirm and verify that the marker remains. Try 321, cancel, jump to 3, switch to Single and jump to 320. Enter 43.1 with Z. The first plane at or above that height is layer 216 at 43.2 mm. Press M and enter 15. All these steps retained the input, program, approval and clean history. The test synthesized Mac key events.

The first field focus request arrived before the queued command created the field. Numeric keys never reached it. A one-time focus request after layout now targets the field in the displayed scene. [Native scene tests](preview_jump_checks.blood) cover both 1120 × 720 and 1440 × 900. Typing refreshes UI layout without re-rendering the plate on every digit.

The ledge passed archive checks with 3,972 support moves on 159 layers. Its final support layer at 31.8 mm had 595.02 mm of sampled paths near the preceding layer. Across all layer pairs, 250.14 mm of sampled support exceeded the 0.40 mm distance threshold. Isolated walls were reported on layer 161. The runner retains these measurements. Physical print quality, contact and removal remain untested.

The [save tests](desktop_files_checks.blood) used Blood's in-memory desktop host and real temporary files. They reproduced duplicate extensions, exercised cancellation and a second name choice, and verified that exporting cannot replace the open project even if its name already ends in `.gcode.3mf`. The Mac save panel itself still needs an interactive check.

## Build 229 review in Preview

The native release built in 15.27 s during concurrent development. All 1,035 uncached native tests passed in 69.83 s with four workers, installed X1C profiles and local fixtures. Preflight retained 7,096 moves. The [public runner](validation/everyday218/README.md) passed eight cases without skips. The 24-part case measured slice cancellation at 56 ms and check cancellation at 140 ms. One zoom during replay took 15.11 ms. These samples do not measure sustained performance.

The first full run failed one archive test. A new field on the flow audit record went into the 3MF motion report automatically. That broke archive identity even though the printer program was unchanged. [Motion review](motion_review.blood) now derives the layer-local extrusion number on demand and checks alignment against Preview before offering a move. The seven frozen archive comparisons passed with their original expectations. The four public archives also matched Build 228 byte for byte. Those comparisons cover our own outputs. Studio parity remains separate.

In a fresh light Mac window, slice and check the supported ledge. Select **Isolated walls** and **Support gaps** in turn. The former points to layer 161, move 23. The latter points to layer 2, move 7 with the red cross at the gap start and the yellow marker at the move end. Both remain warnings. The [automated window case](validation/everyday218/review.blood) matched CLI review, changed the wall count, sliced again and verified that stale findings could no longer be selected.

A second live test used the unconstrained coupon. The 14.181 mm³/s flow peak against a 12 mm³/s limit mapped to layer 38, move 3. The 67.928 mm/s wipe against a 30 mm/s limit opened layer 32 without selecting an extrusion. Applying motion limits and checking again cleared both holds and enabled checked export. Undo restored the input hash and removed the check. Slicing and checking again restored the same program and both holds. A wedge missing its last layer opened at layer 39 with checked export withheld. CLI and headless MCP returned the same review for the ledge, coupon, wedge and housing. The tests used local software only. No printing or physical support evaluation took place.

## Build 230 process links and review history

On the same Mac and pinned Blood 0.0.28 toolchain with four workers, the release build took 18.44 s during a concurrent uncached native test run with the local fixtures and X1C templates. All 1,043 tests passed in 49.44 s. Preflight retained 7,096 moves. All nine [public cases](validation/everyday218/README.md) passed with `--native`. The four archived outputs matched Build 229 byte for byte. For the 24-part project, the run measured slice cancellation at 75 ms, check cancellation at 134 ms and one zoom during replay at 12.57 ms. These are single observations under load.

Open the unconstrained coupon in a fresh native window with SuperTack selected. Slice and check it. Select the flow hold on layer 38, move 3 and reveal Speed. The checked extrusion stays selected. Apply both limits and recheck. The [public runner](validation/everyday218/motion.blood) generates this coupon and a second, limited project independently. The native program, active findings and export eligibility matched CLI checks. Both switches changed in one undo step. Undo invalidated approval. A fresh slice and check restored both original holds and the exact program.

For each row, use `export examples/coupon.stl --machine x1c --orientation z --plate supertack --limit-flow F --limit-wipes W -o candidate.3mf` with a fresh path and replace F and W with the listed Boolean values. Run `check-project candidate.3mf --plate supertack`. Compare the program digest and findings to inspection after changing the same settings on the open coupon. These values reflect requested motion in the program.

| Flow | Wipe | Active holds | Program SHA-256 |
|---|---|---|---|
| false | false | Flow 14.181 mm³/s and wipe 67.928 mm/s | `17468C38F51E576F321CA057437D7ABEF0D722783A3AAC5E6BD0CDC447C84B24` |
| true | false | Wipe only | `F6BE2C08FA49B06394C5D1992F35C5A20049A98AFB389FC4DAD95D0DA252168F` |
| false | true | Flow only | `BAA159F3A4809530104449A131637396830034EB2EA080E762C8B2DE8AB3F1BC` |
| true | true | None. Peaks were 11.999 mm³/s and 30 mm/s. | `103D9CFB00B8C8E700DEF57017929AB05F86589781BF78122A41E86CDB63D9B5` |

A second test changed documents to the ledge. The previous report disappeared. Selecting the support finding on layer 2, move 7 revealed Support at the left. Disabling support left the original wall warning. The first comparison only reported that coverage changed. The revised panel explicitly says that no support paths remain to compare. The [regression test](review_history_checks.blood) requires that distinction and checks that undo and replay restore both warnings. Neither warning has been addressed by changing the toolpaths.

Only two compact summaries live on the window. There is no persistent report archive. Comparison uses finding groups, which may refer to different individual spans on the next slice. [Compact scene tests](review_settings_checks.blood) synthesize UI input. The Mac window exercises used live document commands. Real trackpad use, physical quality and printer operation are unverified.

## Build 231 global changes and object inheritance

The pinned Blood 0.0.28 release build took 8.44 s with four workers during an uncached native run with installed templates and local fixtures. All 1,051 tests passed in 57.22 s. The three [focused comparison cases](changed_settings_checks.blood) ran in 14.04 s including test compilation. These timings reflect different cache conditions and overlapping work. Preflight retained 7,096 moves.

The [public settings case](validation/everyday218/README.md#compare-process-settings-and-reset-one-at-a-time) starts from the editable SuperTack coupon with both limits enabled. It checks one number and eight choices against their original values, applies a matching wall override and 0% infill and restores inheritance one field at a time. Undo after a single reset must restore both the comparison and the input. Each subsequent reverse reset must match the corresponding earlier plate hash. The final input matched the start after 21 history steps. The window still had unsaved history. Checking again reproduced program SHA-256 `103D9CFB00B8C8E700DEF57017929AB05F86589781BF78122A41E86CDB63D9B5`.

In a separate Mac session, start with the unrestricted coupon. Set wall loops to four. Set the object's wall loops to four and infill to zero. Turn both limits and support on. **Changed** should report four global differences and list the object separately. Restore wall inheritance and apply the standard X1C preset. The preset preserves both motion limits and the explicit zero infill. Switch from **Last applied** to **Opened plate**. The global count changes from zero to two while the input digest and undo step remain unchanged. Reset flow against the opened plate and switch back to **Last applied**. Flow should be the only difference. Undo and switch references again to verify restoration. The tests cover two applied presets, saving, reopening, compact layout clicks and stale request rejection. Real mouse and trackpad acceptance remains open.

The global comparison stores snapshots in the window. Presets and imports capture the resulting configuration, including fields left untouched. This is insufficient for tracing the origin of every value inside inherited manufacturer profiles. The process comparison currently tracks 27 fields and two per-object overrides. No physical printing was involved.

### Intermittent native acceptance failures

Ten complete `--native` invocations used the final slicer binary during this investigation. Seven passed all ten cases. Two runs failed the coupon's initial check before any process changes. The second localized the failure to requesting or completing the initial slice and check on the same input and history step. One other run failed in the ledge sequence between returning to Prepare and inspecting the plate after changing wall loops. The available reports do not establish a root cause. Fourteen isolated coupon startup probes passed. The runner now reports more specific failed stages. The assertions, expected digests and revision guards are unchanged.

The last five complete runs passed, including three with the final diagnostic messages. All ten runs matched the four Build 230 archive digests. In the last three runs the 24-part case measured 54–55 ms for slice cancellation, 133 ms for check cancellation and 12.44–15.08 ms for a zoom during replay. The earlier failures remain open for reproduction.

## Build 232 two-rail round trip

With the pinned Blood 0.0.28 toolchain, installed X1C profiles and four workers, the incremental release build took 9.04 s alongside native testing. The first test run executed 1,057 cases and refused one new test at compile time. Blood needed explicit f64 types on the loop's two literal distances. After that correction, `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360` with the local fixtures passed all 1,058 cases in 38.29 s. These are individual wall times on a development machine. Build cache and concurrent load vary.

Both [native acceptance runs](validation/everyday218/README.md#edit-and-reopen-two-rails) passed all 11 cases. The second required identical input fingerprints on reopen and took 951 ms for the two-rail case. All four earlier archive hashes matched Build 231 on both runs. The 24-part cancellation times in the second run were 56 ms for slicing and 137 ms for checking. These two passes leave the earlier intermittent failures open.

The first two-rail review exposed six stray skirt loops inside the bolt recesses. Taking the outside envelope before and after the offset removed these loops and their six narrow-opening warnings. An isolated inner wall remains on part 2 at layer 21, move 145. The corrected control produced 40 layers and 10,706 moves with program SHA-256 `9D336A9F5D43376DCFB3EF33AC342154A27500B175D11D6AE26CF8DFD0900D56`. The 7,096-move preflight retained its previous program.

For a separate Mac check, launch the editable start file, send the seven documented actions through live MCP and choose Save project in the window. The macOS dialog wrote an 18,048-byte editable 3MF with SHA-256 `F09A94453870B53D698E36F7570B02906EB5686D3193BCA0712AD9A08D68E0BF`, identical to the independent CLI export. Slice, check and focus the walls warning. Open the saved file in the same window, read the new target and repeat. Both the input and program digests matched. The selected 0.45 mm wide G3 was 22.378 mm long on both passes.

Save compares the reopened instance records, stored settings, reconstructed setup, 27 global settings and poses before publishing. Pose coordinates allow 0.0001 mm of round-trip error. The [failure test](verified_save_checks.blood) passes valid but mismatched plates and checks that the destination is unchanged. This safeguard does not establish mesh identity or printer-program equality on arbitrary files. Checked export in the [dialog test](everyday_plate_checks.blood) uses in-memory answers and real temporary files. The separate Mac run exercised Save with a new filename and live Open. Overwrite, suffix correction and printer operation still need separate qualification.

## Build 233 mixed revisions and orientation tradeoffs

The pinned Blood 0.0.28 compiler built the release app incrementally in 10.13 s with four workers. Using installed profiles and local fixtures, `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360` passed all 1,065 tests in 53.41 s. A prior test invocation supplied a JSON array to a repeatable CLI path flag and failed with an I/O error. Passing one filename per flag fixed it. These wall times vary with caches and concurrent builds.

Three [v8 native acceptance runs](validation/everyday218/README.md) passed all 11 cases as the runner gained checks. All matched the four Build 232 archive digests. The final two-rail case took 1.37 s. In the final 24-copy interruption case, slice cancellation took 54 ms and check cancellation took 135 ms. Zoom during replay took 13.3 ms. The earlier intermittent failures remain under investigation. With empty profiles all 11 cases were unavailable and the runner exited 2. A malformed rail caused the two dependent CLI plans to fail with exit 1 and no archive hashes. A failed plan previously produced a misleading clearance message.

**Two rails.** At 4 mm the recess narrows from 8.4 to 4.4 mm. On layer 21 the first inner wall runs at about 3.618 mm radius above an opening whose previous inner wall runs at 4.410 mm radius. With 0.45 and 0.42 mm beads that leaves about 0.357 mm between their projected edges. Bridge fill arrives later. The 22.668 mm isolated span includes the 22.378 mm arc and a short line. Enabling support or increasing the second copy to five or six walls did not reduce total isolated length on this control. Flipping the second copy alone moved the warning to the first. Flipping both to recess-up reduced total isolated length from 324.093 to 0 mm and added 88.35 estimated seconds and 0.121 g PLA. One Undo restored the original input. These findings describe simulated contact.

**Mixed revision.** Follow the [three-part walkthrough](validation/everyday218/README.md#revise-one-part-of-a-mixed-plate). Replacing one rail and reopening reproduced program `B32DD239A0D75C25E1336935E891AC342925598E5DFFB320D7ACB41648070D98`. A diagnostic found 15 changes in zero sign on coupon coordinates when shared 3MF vertex indices were reconstructed. The strict input hash changed. Every ordered triangle coordinate compared numerically equal. Keep the strict hash for stale checks. Turning over the remaining rail removed the isolated-wall finding and added 54.785 estimated seconds and 0.073 g. On reopening, the input hash and program `048CACCD75A053EC1D2167D51C73FD7FA9D77660CAC1A7CB723957DDF83CA0C9` both matched the flipped plate. Build 232 independently replayed both programs too.

**Compatibility.** The [recovery test](recovery_names_checks.blood) synthesizes the v1 header before rename markers. It reproduced the 163,571-byte checkpoint from Build 232. A separate cross-build run restored the old checkpoint, read the old 3MF and regenerated identical editable bytes. Old readers lack the explicit name flag. A legacy label with a model extension cannot be distinguished from a generated filename.

**Mac panel.** With the full name as a default, both the original and correction dialogs suggested two copies of the extension. Accepting both wrote nothing and left the revision dirty. Passing the stem fixed both dialogs on this Mac. A deliberately repeated suffix then produced a corrected confirmation. Accepting it saved identical bytes to a manually corrected save. The checked export panel proposed `plate.gcode.3mf` and was cancelled. The automated export test uses real temporary files with simulated dialog replies. Actual Mac overwrite behavior, other Finder preferences and physical prints remain unverified.

## Build 234 grouped edits and native proposal review

The [transaction](atomic_plate.blood) validates every intermediate layout. It borrows the existing mesh pool on the window thread and stages only editable state. The original history, toolpaths and check receipts stay in the document. Pool restoration precedes every error return after staging begins. Committing moves the final validated plan and settings through the normal history path once. Planning still runs synchronously for up to 12 steps. Large meshes may expose a delay here.

A [separate worker](group_worker.blood) takes an owned copy of referenced meshes for analysis. The result contains estimates and findings. The window compares the target and proposal revision before showing the result. The [worker regression](group_preview_checks.blood) dismisses the first proposal and starts another before polling the first job again. Analysis never supplies an export receipt. On a compact History panel the grouped steps and one Undo control share a [single entry](atomic_history_checks.blood).

* Native frozen suite with local fixtures and X1C profiles, four workers and verdict caching disabled ran 1,075 tests in 44.77 s. All passed. During development Blood required an explicit Option type on the empty tint branch. The first build refused that definition. The complete suite above ran after the correction.
* The [offline acceptance runner](validation/everyday218/README.md) passed 12/12 cases. Every archived fixture digest from Build 233 was unchanged. The grouped rail case took 1.15 s including the original review, late collision, valid group, recheck, stale request, Undo and second recheck. The invalid placement left layer 21, move 149 selected. Committing seven steps advanced live revision 6 to 7. The 24-part case cancelled slice and check in 55 and 134 ms in this run. These are single observations.
* To reproduce the Mac decision, open the revised mixed plate before flipping, slice, check and focus the wall finding. Send the [Recess up proposal](LIVE.md#review-a-group-of-edits). Inspection returned three objects and part 2 selected in the proposed state. The estimate was 6,013.34 s and 25.202 g PLA with zero review flags. Current and Top preserved the checked program and move 93 at layer 21. Pause dropped live access. Resume restored inspection. An attempted third step at 70.25,68.75 mm failed for proximity to part 1 with no edits.
* Repeat the valid proposal and click Apply group. This left Prepare at content revision 1 with no checked program. Slice and check reproduced the Build 233 flipped program starting `048CACCD`. Undo group restored the clean input. Slicing and checking again reproduced the original program starting `B32DD239`. Neither the estimates nor the absence of review flags demonstrate fit, strength or performance on hardware.

## Build 235 cancellable comparisons

[Three kinds of comparison](trial_worker.blood) share the existing slice and check worker slot. The window copies active source meshes, placement inputs and the current check digest. Completion transfers the report alone after matching the job, document, content revision and input digest. Ordered live clients can wait while the window processes events. Polling clients can [follow the candidate number and elapsed time](LIVE.md#follow-a-comparison).

With the installed X1C profiles, four workers and verdict caching off, 1,082 native tests passed in 48.82 s. [Axis comparisons](axis_trial_checks.blood) matched all synchronous result fields after excluding timing. [Process and height comparisons](process_trials_checks.blood) matched their reference reports. An ordered live MCP batch on the coupon sliced, checked, selected layer 14 and compared six axes. Z up reproduced the 40-layer program starting `103D9CFB`. Comparing four walls and 30% infill kept that same baseline and selection. Estimated changes were +636.32 s and +3.43 g PLA.

Reproduce the [24-rail test](validation/everyday218/README.md#compare-heights-while-inspecting-a-checked-plate) with the native v10 runner. The initial harness incorrectly expected export to stay enabled during analysis. The corrected assertion checks a preserved receipt with export withheld during active work and available after cancellation or completion. All 13 scenarios passed. Existing archive hashes matched Build 234. Zoom during a trial took 15.07 ms from request to reply in the last run. The retry finished in 7,774 ms. This does not measure frame presentation latency.

A separate Mac run started with four walls, supports and both motion limits. Choose layers 5–10 and move 2, then start a height trial. A late manual cancel left the worker running past the next half second. The task token was checked around the entire wall audit. Threading that token into the ordinary file reader would have required a task service in every synchronous caller. Blood rejected local service wiring outside an entry point. The worker now mirrors stop requests into the existing atomic counter for the [contact scan](bearing.blood), which checks between layers. Ordinary callers pass no counter. Other passes continue to use the task token.

Three live cancellations at job times of 1,200, 1,666 and 2,213 ms reached the cancelled state after another 53, 14 and 40 ms by the app clock. The prior review, checked digest and move remained available. A fresh trial took 7,507 ms and matched the independent 0.16, 0.20 and 0.24 mm programs. These observations do not bound cancellation time inside a single layer, profile loading, support generation or pricing. The 24-rail review reports incomplete opening coverage after 64 regions. No hardware was run.

## Build 236 opening review on crowded plates

The previous budget stopped scanning the entire plate when the next qualifying region arrived. The [24-rail case](validation/everyday218/README.md#inspect-every-opening-on-the-24-rail-plate) returned 63 usable regions because the final run still had only one plane. Build 236 continues admitted runs through the end of their part and marks overflow as incomplete. A bounded 4,096-probe scan uses a [spatial index](bore_review.blood) on the machine XY plane with 16 mm cells. Lines retain the original distance check. Arcs use a conservative full-circle bound including radial error before the exact sweep test. [Cell-edge checks](bore_index_checks.blood) include a major arc, full circles, a cross-plate support line and brim.

* Run the native v11 acceptance case with four workers. For an independent control, build the prior revision in a separate checkout, change only its probe budget from 64 to 200 and replay the same 24-rail editable archive with both binaries. Compare the entire serialized opening and finding arrays. Both readers returned identical measurements for 144 regions and identical findings for 72 recesses, isolated walls and support gaps. The 143,328-move program digest was `4D045C07DBFF9C42E1245E32F1C123B6ED205D84ABDC41A47896F1A5B600AB67`.
* In two alternating pairs, whole-project checks took 3,011 and 2,987 ms indexed, 3,021 and 3,043 ms exhaustive. The difference is small and tests were running concurrently. These observations establish no general speedup. The final three-height trial finished in 7,814 ms. Each program matched Build 235.
* In the running Mac window, open the last part in Slicing Result → Openings. Region 141 located support at layer 2, with nominal clearance 4.397 mm and model-only diameter 8.388 mm. Region 144 located the shaft at layer 22, with 4.393 mm for both readings. A live `review-focus` for `opening-141` returned to layer 2. Program, content revision and undo depth stayed unchanged. Physical fit and support removal remain untested.
* The first integration check incorrectly required the same warning array on every page. The final runner verifies separate page boundaries and exact IDs for all 74 findings. Historical and proposed warnings render six per page. [Large review regressions](live_review_pages_checks.blood) cover 144 simultaneous prior, current and proposed findings and ordered matching through the 4,096th entry. The socket limit remains 196,608 bytes.
* On the separate saved roof experiment, each sideways Y orientation progressed from 62 visible regions and a partial scan to 72 fully measured regions. All six orientation program digests and wall reports were unchanged. All six still have isolated wall warnings. A bare binary failed the Mac kit's bundled fixture check. A temporary signed app bundle passed all 31 local cases. The offline verifier passed 25 tests. The main frozen native suite passed 1,088 tests in 47.78 s with local profiles and fixtures and verdict caching off. All 13 everyday acceptance cases passed with unchanged archive hashes.

## Build 237 background imports

The [native worker](import_worker.blood) shares a job slot with slice, check and comparison. Open takes the process into an empty desk. Add and Replace copy active geometry, leaving empty slots for history-only meshes. The window validates the original target, input and retained mesh budget before appending new assets and committing one edit. The [tests](import_worker_checks.blood) compare the saved result against direct import, replay undo and redo after recovery, and change a Studio archive on disk between indexing and selection. The original selection still loads from memory.

Run the [everyday v12 native suite](validation/everyday218/README.md#keep-the-checked-preview-during-an-import) with four workers. In two development runs, the malformed file failed after 13 ms, the cancelled open ended at 53 ms and the successful retry opened 344,064 triangles in 106 ms as reported by the window. Zoom replies took 12.1 and 15.1 ms. Job times start at queueing, so 53 ms includes work before cancellation. These are individual observations, with no frame-rate or worst-case guarantee. The second run followed a change that keeps the warning card visible while importing.

In a separate light-mode Mac window, a local CLI request queued seven copies of the same housing with a non-ASCII filename. A live MCP batch cancelled during file four. The original three parts, layers 20–21, move 93, wall warning, undo depth, target, input digest, checked program digest and export availability matched the pre-import status. The blocking CLI open then returned the new document in Prepare. All 1,098 native tests, 14 everyday cases, 25 verifier tests and 31 local kit checks passed on the final revision.

The cancellation counter reaches parsing, 3MF traversal, shell separation and mesh validation. Individual file reads, archive inflation, hashing and arrangement can still delay a stop. Snapshot construction can occupy the window thread, and active geometry can temporarily exist twice. Initial startup still loads its input before creating the window. Measure memory and frame delays on larger archives, repeat close and retry under load, and investigate the earlier intermittent native failures separately. All evidence here is offline.

## Build 238 linked history and retained memory

The previous implementation dropped old undo entries and redo branches but kept their geometry. [Mesh retention](mesh_history.blood) now checks which meshes a successful edit can release before enforcing the four-million-face pool limit. A failed operation leaves both stacks available. After a successful commit, the editor moves retained mesh buffers in source order and rewrites instance and placement indices across the current state and retained history. Identical but independent sources remain separate. The active plate still has its own triangle budget. A staged group borrowing the live mesh pool cannot compact it.

* The [native v13 run](validation/everyday218/history.blood) completed 100 linked replacements in 5.25 s with four workers. The filename and face count stayed constant while height changed each time. Steps 52 through 100 held 49 distinct sources and 588 faces. Editing from 73 created step 101 and reduced the pool to 23 sources and 276 faces. The runner checked step numbers, heights, displayed changes and input digests, then waited for the recovery writer.
* The [pressure control](validation/history238/README.md) on the prior revision stopped at edit 49. Build 238 completed all 100 in 17.37 s in an isolated engine run, retaining 3,999,380 faces. This is logical occupancy. It does not measure peak resident memory or allocation latency. Snapshots, an in-flight replacement and the recovery writer can occupy additional memory.
* In the Mac window a live batch restored step 4, then the Mac redo shortcut restored step 5. Both links changed from 9 to 12 mm. Starting a new branch at step 3 released two meshes. Returning to step 0 restored the original clean input. A [Build 237 checkpoint](history_fixture_checks.blood) reproduced those input digests with the earlier writer and the current decoder. Both versions still use format 1.

The compact-window test exercises the left panel at 1120 × 720 pt. The panel and live timeline derive one representative change per retained transition. The oldest visible step may have lost its predecessor. No summary is inferred for that boundary. The tests cover reloading an earlier writer's checkpoint and preserving links through recovery. They do not establish a schema migration, sustained frame rate or crash protection before a pending checkpoint reaches disk.

## Build 239 · Opening one Studio plate

Run the [everyday suite](validation/everyday218/README.md) with `--native` and four Blood threads. The [public assembly](validation/everyday218/studio.blood) uses centimeters, two virtual plates and a linked pair. Three runs during development took 178, 182 and 156 ms for the Studio case including process launch, file I/O, refusal of a stale digest, CLI and MCP extraction and offline replay. These are observations on a working Mac under variable load. They do not measure window latency. All three produced identical editable project and printer program digests.

The [loader](studio_plate.blood) keeps root translation in double precision until the plate is centered. It shares geometry only for occurrences of the same root with matching linear transforms. The [tests](studio_plate_checks.blood) use a rotated and scaled instance, a translated child and an independent object with the same child. They also check a sequence of small vertical steps whose cumulative height would lift one part off the bed. The final native suite ran 1,116 tests in 49.3 seconds with verdict caching disabled. The 16 everyday cases, 25 verifier tests and 31 local kit checks passed.

In the light Mac window, Open whole plate brought three parts into Objects. Live MCP sliced and checked the plate. The resulting 30 layers, 3,701 moves and one arc matched the offline program digest. A second native run chose plate 2 of a local assembly and matched the offline 79-layer program with 44,638 moves and 12,390 arcs. An isolated wall warning remained. These checks compare paths through Engineering Slicer. Studio output parity and physical quality remain separate questions.

Four local archives offered ten plate selections. Six opened, two failed clearance and two failed bed fit. Four opened plates passed with warnings. Two were held for a missing tip. Two archives contain equivalent layouts, so the counts include repeated geometry. The six- and eight-part plates took about 1.28 and 0.64 seconds respectively for separate `check-project` runs with four threads. Private sources are excluded from the repository. The public fixture exercises the conversion without reproducing those large-mesh timings.

## Build 240 · Projected clearance

Run the [nested elbow case](validation/everyday218/elbows.blood) from the [everyday suite](validation/everyday218/README.md) with four threads. It took 242 ms and 249 ms in two runs, including launching processes, refusing a 210 mm gap, comparing editable CLI and MCP bytes, packaging and reading the archive back. Both runs matched the program and archive digests. The integrated run passed 17 cases. The native tests passed 1,127 cases in 53.3 s without verdict caching. All 25 verifier tests and 31 local kit checks passed.

The light Mac window started with one 160 mm elbow. Live MCP produced two linked parts, then chose a 180° turn for a requested 4 mm gap. A move reducing the gap to 1.99 mm was refused at revision 3 with unchanged input and undo count. The reviewed program matched the CLI digest across 15 layers and 18,229 moves. Two undos restored the original clean document.

The [projection test](projected_gap.blood) reuses the surface proximity tree from [joint analysis](joint.blood). It flattens each face onto XY, including vertical faces, overhangs and fine triangles. Disjoint triangles have a separating direction along an edge normal or between closest vertices. [Tests](projected_gap_checks.blood) include crossings, containment, degenerate projections, diagonal gaps, pose changes and automatic brim envelopes. The generated brim rectangle includes bead width and a 0.05 mm allowance. An overlap of expanded model boxes still requires 2 mm between that envelope and other projected geometry and neighboring brims.

The [search](nest_pack.blood) samples edge offsets to suggest placements. It stops at 8,192 candidates, four million input face visits or twelve million spatial tree and leaf visits. A projected pair can use at most 500,000 faces on the indexed side and four million in total. Exceeding a limit never proves clearance. A refusal can mean no placement was found within the budget. Locked objects, skirts, manual brims and support paths need further work.

Seven of ten local plate selections opened. The six already accepted retained their editable bytes, program digests and review verdicts. The additional four-part case had 225,096 triangles. Its automatic brim passed the projected check. Repeated offline checks took 5.06 s each for 1,170 layers, 406,761 moves and 72,334 arcs. Warnings remained for a 65.576 mm isolated wall span, 6.288 mm short outline, 11 skipped loops and an opening measuring 9.588 of 10.286 mm. The no-brim comparison produced 406,081 moves and the same warning categories. These are offline comparisons within this slicer. No physical fit or print quality has been measured.

## Build 241 · Arranging Studio plates on import

Run the [everyday acceptance suite](validation/everyday218/README.md) with Blood 0.0.28 and four workers. The [overlap fixture](validation/everyday218/studio.blood) exercises source identity checks, refusal at the original spacing, explicit arrangement, linked copies and archive readback. In a fresh light Mac window the first attempt left the elbow and chooser intact. **Open & arrange** moved one post. Live MCP sliced and checked the three items in Preview. The program matched the CLI across 30 layers, 3,701 moves and one arc. The CLI and offline MCP wrote identical editable bytes.

Of ten plate selections across four local archives, seven retained the previous editable bytes and program digests. Two archives include equivalent layouts. The [bounded search](studio_refit.blood) placed the other three without changing scale or turning parts. Two groups shifted together. On the third plate a single part moved 1 mm in X. With only 0.01 mm of extra allowance, a generated endpoint on one shifted plate failed the nozzle check. The search now tries an additional 1 mm first when a group must shift. Final motion checks remain independent.

| Newly arranged selection | Layers | Moves | Arcs | check-project wall time |
|---|---:|---:|---:|---:|
| One item, group shift | 280 | 87,669 | 12,464 | 0.78 s |
| Three items, one moved | 899 | 210,355 | 10,808 | 1.46 s |
| Four items, group shift | 65 | 329,474 | 73,816 | 4.15 s |

These are single runs with four workers and concurrent checks. Each reopened program matched its generated bytes. Eight selections passed with warnings. Both remaining selections stayed blocked for missing tips. The generated programs were compared within Engineering Slicer. No Studio equivalence or hardware qualification follows from these checks.

On the three-item plate, the first layer of each wing showed an uncovered triangle of about 0.173 mm². The +Y gap on the second wing was 102.797 mm from the model bead extent to the extreme source vertex. The triangle itself measured at most 0.369 mm across against a 0.5 mm bead. Both second layers had two outer loops. Running `probe-walls PROJECT.3mf --part N --layers 1,2,3` took 44 and 37 ms for the two parts. The [probe](wall_probe.blood) projects every vertex onto at most 64 sampled edge normals, plus X and Y. An unsampled direction may be narrower. The [full review](outline_check.blood) only identifies a missing island when a positive first-layer contour at the short edge falls entirely outside the part's padded model bead bounds. This conservative check can miss interior gaps. Live MCP focused the same warning on layer one in the Mac preview.

The final uncached native test run took 54.2 s for 1,134 passing tests. All 18 acceptance cases, 25 offline verifier tests and 31 local kit checks passed. The last incremental release build took 4.17 s. The kit used a temporary signed bundle.

## Build 242 · Recovering a missing top through orientation

The [compound angle tests](angle_solid_checks.blood) compare end cuts against full indexing, including shared faces, overlapping solids and a 0.025 mm gap. [Native tests](wide_angle_ui_checks.blood) cover both window sizes, changing the rotation range, checking a copy and undoing one applied edit. The [public wedge](validation/tip214/WEDGE.md) records an important counterexample. A broad base and a complete top can still leave an edge gap on every layer.

The [angled boxes](multi_wall_checks.blood) reproduced an invalid Classic inset near a reflex corner. On ordinary single-spool SuperTack plates the [repair](wall_repair.blood) keeps verified walls intact. If a combined section produces an incomplete or invalid inset, it reconstructs the wall from the closed source with guarded joins and retries at 512 times grid resolution if necessary. After rounding, the fine retry checks net area, ring count and winding. Each new edge still needs at least 0.203 mm clearance for the 0.42 mm wall. Rebuilt exterior walls keep linear segments through seam placement. A failed fill containment check leaves the layer unresolved. The original narrow-tip and export holds still apply.

Of ten local plate selections, eight already passed with warnings. Their programs and findings were unchanged. The remaining two editable inputs were byte-identical. In that orientation the last 0.20 mm cut of object 2 at Z 19.50 mm contained two strips at most 0.245 and 0.315 mm wide. Neither fit the reduced 0.379 mm wall. The new build changed the held program by rebuilding intermediate walls, and still stopped at layer 97 with one missing top section.

Twenty wider rotations produced four candidates. In the light Mac window, live MCP checked each copy without changing the original. The −45° and +45° Y trials and the −90° X trial still had 21, 2 and 3 unresolved layers respectively. The +90° X trial rebuilt 18 layers and passed with warnings for four skipped loops and a 46.262 mm isolated span. The applied trial, reopened editable copies and the offline archive agreed across 100 layers, 19,093 moves and 1,120 arcs. Undo restored the original input digest and clean state.

| Fixed placement of rotated assembly | Engineering Slicer | Studio 02.08.02.61 |
|---|---:|---:|
| Last model Z | 20 mm | 20 mm |
| Total wall length | 28,757.964 mm | 27,985.371 mm |
| Isolated wall length | 565.143 mm | 458.074 mm |
| Longest isolated span | 46.262 mm | 46.261 mm |
| Program bytes | 1,200,873 | 1,342,654 |

The three Studio Standard runs were byte-identical to one another. All differed from Engineering Slicer at byte 24, instruction 1 and the first extrusion on layer 1. No whole layer blocks or instruction layers matched. The wall comparison used 99 planes above the bed. Material contact, strength and physical fit remain untested.

On the development Mac, an incremental pinned release build took 10.69 s. With four workers and concurrent checks, the uncached native suite took 95.23 s and passed 1,141 tests. All 18 everyday acceptance cases, 25 verifier tests and 31 local kit checks passed. The kit used a temporary signed bundle.

## Build 243 · Background angle checks and missing tips on mixed plates

The [mixed-plate case](validation/everyday218/angles.blood) combines a short wedge with a 400-layer post. Build 242 reported an omitted top section on part 1 after layer 39 yet allowed checked export. Every plate layer contained some motion. [Project review](project_check.blood) now holds any recorded narrow tip, including when the program reopens byte for byte. [Checked export](checked_export.blood) also tests the count directly. Supplying the old program hash produced no package. Ten previously reviewed local plate selections still passed with warnings, representing eight distinct programs.

[Screening and full checks](angle_worker.blood) share the comparison worker. Existing checked rows stay visible until every requested row finishes. The first native build rejected a mutation of the job while its borrowed fields were still live. Recording the final row locally and writing it after validation allowed the compiler to verify that access. [Worker tests](angle_worker_checks.blood) include cancellation after computation and a changed rotation in the same list position. Snapshot preparation still runs on the window thread. Cancellation is cooperative, so a long operation between checkpoints can delay completion.

In an isolated Mac window on a two-part joint, the live client zoomed during a four-row check and cancelled during row 2. The window kept layer 97, the new zoom, the original program, zero edits and four pending rows. Retry took 680 ms. The rows had 21, 2, 0 and 3 layers with unresolved wall clearance. Only X 90° was available. Its program matched the independent CLI check. Applying it and then undoing once restored the original input and, after slicing, the original program and hold. This measures offline agreement. The isolated walls and skipped loops still warrant review.

One incremental release build took 6.56 s. With four workers, local profiles and verdict caching disabled, 1,149 native tests passed in 57.80 s. The [everyday runner](validation/everyday218/README.md) passed all 19 cases, including a cancelled batch and a successful retry with both candidate hashes checked against CLI output. All 25 verifier tests and 31 local kit checks passed with a temporary app bundle. These are single-run timings with concurrent activity.

## Build 244 · Background file comparisons

[Compare G-code and Compare wall contact](reference_engine.blood) use the current preview snapshot, local file selection and a private worker request. A reference comparison installs only its own results. [Tests](reference_worker_checks.blood) exercise a late reply after cancellation, Pause, a changed document and a changed program digest. The worker checks for cancellation between emission layers, during layer indexing, while comparing instructions and during contact analysis. Progress updates use an atomic compare and exchange so a racing write cannot replace the stop signal in the shared progress helper. Snapshot copying and script resolution still use the window thread. Reads, archive operations and hashing can postpone cancellation until a checkpoint.

**899-layer example.** In the native Mac window a 16,537,712-byte program matched an earlier checked archive in 279 ms. Start a wall comparison, zoom from 1.00 to 1.24 and cancel at Preview walls. This run reported 253 ms at the last running sample and 319 ms total at cancellation. The second number includes work before the request. The earlier exact result, zoom, upper layer 370, move 2, input, program and export eligibility survived. Retry compared 898 planes in 880 ms. These are single-run observations.

**Different references.** In a test window, a new exact program match initially appeared with a purple overlay from an earlier Studio comparison. [The window](reference_review.blood) now identifies the program used for each report, independently of filenames and containers. On the joint, the same Studio program produced 247 reference segments at layer 58. Comparing a different program hid that overlay and flagged the different references. The measurements remained available. [The public case](validation/everyday218/reference.blood) also checks the layer and move through cancellation, retry and a missing file.

**Independent checks.** Repackaging the joint and wedge reproduced both previous checked archives byte for byte. The oracle compared each against its three stored Studio Standard exports from Build 242. The three verdicts agreed within each part. Both first differed at byte 24, instruction 1 and the first extrusion on layer 1. Neither had an identical complete layer block or instruction layer. Wall heights aligned on 99 joint planes and 79 wedge planes. This is an offline comparison using the saved exports. Hardware results remain unknown.

The integrated pinned release build took 15.82 s on the development Mac. The uncached four-worker native suite passed 1,154 tests in 74.30 s with local profiles and fixtures. The everyday runner passed 20 cases, the verifier passed 25 tests and the temporary signed app passed 31 local kit checks. Concurrent runs affect timings.

## Build 245 · Turning a selection around a common pivot

The [group turn planner](group_turn.blood) rotates each selected center about one point and adjusts its instance rotation. Every offset is rebased against the new automatic rows. It then verifies the final poses and centers before committing the plan. Linked copies retain the same source mesh. The [window](group_turn_ui.blood) caches proposed placements, so dragging within a 90° snap interval avoids a new planning pass. Releasing a draft or cancelling leaves no intermediate history entries. The planner still runs on the UI thread when a new angle or pivot is selected. Arbitrary group angles, persistent selection and resizing a group are open.

The first integrated compile required explicit types for a floating height accumulator and an optional preview color. The [UI tests](group_turn_ui_checks.blood) exercise the toolbar and R, snapping, pointer cancellation, preview bounds, refusal, correction, Enter, Undo and a proposed edit. The [engine tests](group_turn_checks.blood) include a nested pair at 2 mm projected clearance. Four quarter turns of this fixture reproduced its original input identity.

**Linked posts.** The [public comparison](validation/everyday218/turns.blood) selects two instances in reverse order. One has three walls and 25% infill. Turning around the plate center conflicts with a third object. A 90° turn around the selection center preserves the bridge and both post settings. The CLI and MCP wrote identical editable archives. A separate control moved and rotated each post to its expected absolute position. Its program matched the shared turn, the native edit and a reopened project with 30 layers, 4,001 moves and one arc.

**Complex plate.** On the development Mac the live MCP client proposed a turn of two out of three objects. Turning around object 1 put the second outside the printable area. Switching to Selection center made +90° available. A ring drag to 180° put parts 2 and 3 too close. Returning to 90° and pressing Return produced one history entry and left the third object fixed. The checked program matched an independent CLI turn with 899 layers and 210,936 moves. Undo and recheck restored the original 210,355-move program. A separate inverse turn of the saved project reproduced the same original program. Both poses retained review warnings for isolated walls, a missing first-layer island and skipped wall loops. A second window run checked the part-specific collision warning and Escape after a valid drag. Hardware fit remains untested.

A release compile after the placement diagnostics took 11.06 s. A subsequent incremental build took 2.67 s. The uncached four-worker native suite ran 1,163 tests in 67.19 s with local profiles and fixtures. All passed along with 22 everyday cases, 25 verifier tests and 31 kit checks on a temporary signed bundle. These are single runs under concurrent load.

## Build 246 first-layer review

The [two-foot bridge](validation/everyday218/README.md#inspect-two-missing-contacts) has two 0.20 × 8 mm source islands inside the combined footprint of two larger piers. A check of axis extremes alone found a maximum shortfall of 0.15 mm and missed both. The new [scan](island_scan.blood) reported both islands at 1.60 mm² each. The wall probe found two outer loops on L1 and four on L2. Builds 245 and 246 produced the same 1,679-move program. The public v20 run took 41 ms for the CLI case and 507 ms for the native case, including setup and verification.

On a local 899-layer assembly, the same scan found two missing source triangles, one per wing. Each had an area of 0.173 mm² and a width at most 0.369 mm. Live review located the second wing. The Mac window switched layers without moving the source outline, stepped to part 1, fitted all contacts and wrapped back to part 2. The 210,355-move program and edit history stayed unchanged. The width bound samples at most 64 normals for loops up to 512 vertices. Larger loops retain the X and Y bounds and a vertex. The preview keeps local contour points separate from the public report. Only the first 64 witnesses per plate are available for navigation.

A single worker checks at most 1,048,576 stroke visits per part on layer one. Any remaining untested contours are counted separately. A padded stroke box can contain empty space, so this check can miss gaps along diagonals or inside arcs. Area here describes a positive loop before removing holes. No claim about physical adhesion follows from the measurement.

The first release build took 20.65 s and the final incremental compile took 5.05 s. The uncached native suite took 100.82 s with four workers, local fixtures and concurrent acceptance work. All 1,170 tests passed. The v20 runner passed 11 CLI and 13 native cases. The offline verifier passed 25 tests and a temporary signed bundle passed 31 local kit checks. These are single runs under load.

## Build 247 sampled first-layer coverage

[Scanline sampling](contact_sweep.blood) compares a part’s source section and its final planned model paths immediately before layer one is emitted. The section can already include slicing repairs. Positive winding accounts for holes. The model sweep uses declared widths and disk caps on straight segments. Fitted arcs use short chords targeting 0.001 mm sagitta before endpoint rounding. Each 0.04 mm row clips to the 256 mm square and merges overlapping intervals. [Connected components](contact_measure.blood) join model intervals with positive overlap in adjacent rows. An independent flood fill agreed for all 512 three-by-three binary patterns. Tangencies and features narrower than the pitch can change the measured patch count. The area represents neither measured plastic nor an adhesion prediction.

The per-part budget of 1.5 million visits covers source edges, segment projections and their row visits. Exhaustion yields an incomplete measurement. A map retains up to 32,768 difference bands per part and 131,072 per plate. Beyond that limit the affected map drops its overlay and still reports complete area measurements if available. Only scalar readings, a representative point and bounds leave the local preview. No candidate settings depend on this measurement.

On the [two tapered feet](validation/everyday218/README.md#measure-planned-first-layer-contact), the source area was 99.20 mm². The two planned patches totaled 87.42 mm² with 0.15 mm compensation. Setting it to zero in the running app increased contact to 95.78 mm². The two missing features persisted through both checks. Undo and recheck restored the original program digest and coverage values. On a three-part 899-layer assembly the two wings measured 10.75 and 10.78 mm² of model contact. The second wing covered 80.27% of its 13.36 mm² source and extended 0.05 mm² outside it. Rotating the group can change sampling phase and toolpaths. The third part retained 307.95 mm² of model contact in both poses.

Run `check-project PROJECT.3mf --plate supertack` with four Blood workers, the pinned templates and release builds 246 and 247. Alternate which build runs first for six pairs. Discard the first pair and take the median of the five remaining `elapsed_ms` readings per build. Verify a single program digest per project across all twelve runs.

| Plate | Moves | Build 246 | Build 247 |
|---|---:|---:|---:|
| Tapered feet | 1,679 | 11.19 ms | 11.76 ms |
| Motion-limited coupon | 7,096 | 34.22 ms | 40.02 ms |
| Three-part assembly | 210,355 | 1,310.15 ms | 1,312.81 ms |

All 36 runs passed exact internal replay. These are whole-check measurements on one Mac. The assembly difference is within the observed variation. The 5.80 ms coupon increase merits tracking for repeated comparisons. The old and new builds use the same program version and machine profiles. Checks against Studio remain separate.

An incremental release compile took 5.68 s. The uncached native suite took 85.61 s and passed all 1,181 tests with local fixtures. The v21 runner passed all 11 CLI and 13 native cases, including CLI, MCP and live contact comparisons. All 25 offline verifier tests and 31 temporary signed bundle checks passed. No physical test was run.

## Build 248 independent plate workspaces

[Plate switching](plates.blood) moves ownership of the selected desk, including the mesh pool, history, rendered layers and checked output. Only the active desk receives ordinary commands. Duplicating a plate copies active inputs and starts a fresh history. [Workspace v1](plates_archive.blood) uses one validated checkpoint per plate, an ordered name table, the current index and a checksum. Only a complete decode replaces the open document. The save path rejects partial histories. A switch keeps a preview in memory. Reopening rebuilds the plans and requires fresh checks.

Run the [native test](validation/everyday218/README.md#switch-between-independently-checked-plates) with four Blood workers. The independent plate case took 0.61 s in one local run. It includes IPC, commands, two slices and checks and history validation. This timing does not measure frame latency.

For a separate round trip open the [two-foot bridge](validation/everyday218/README.md#measure-planned-first-layer-contact), slice and check it. Duplicate the plate, name the copy Wider feet, set Elephant foot to zero, slice and check the copy. Move it left and click the original tab. Name it Original. Save from the Mac panel, close and launch `studio FILE.esplates`. In a 1440 × 900 pt window the saved file was 18,864 bytes. Plate 2 reopened selected. Plate 1 had one undo step. Both started without checks. Rechecking reproduced the complete input and program digests on both plates. The program digests began with `4485A3E5` for Original and `9B57050D` for Wider feet. Both still had contact warnings.

A separate local three-part project added as plate 3 retained its checked 899-layer program through a round trip to plate 2. Undoing that addition returned to the clean two-plate workspace. The Mac run used live requests and synthesized clicks. Twelve large resident plates, memory pressure and human navigation still need measurement. No printer was connected.

An incremental release build took 14.43 s. All 1,193 uncached native tests passed in 81.42 s with local fixtures. The v22 runner passed 11 CLI and 14 native cases, the offline checker passed 25 tests and the temporary signed bundle passed 31 kit checks. These runs shared the Mac, so timings include concurrent work.

## Build 249 moving parts between plates

The [transfer geometry](transfer_geometry.blood) borrows two desks and [stages](transfer.blood) the layout of each changed plate. It copies the active destination meshes into a temporary staging area and adds one mesh per incoming source. Only those incoming meshes enter the destination pool. If original centers conflict, the grid placement sweep searches for a common XY translation. Bounds are conservative. After placement the engine rebuilds the plans and checks every center and orientation before either history changes. Temporary allocation and time spent on the window thread remain to be measured for dense assemblies.

Blood's ownership rules allow a single publish step with no fallible layout work after the first mutation. [History](transfer_history.blood) records a link between the two edit numbers. Tab positions can change independently. Each undo or redo validates both plans before applying either. Aging out an old edge or replacing a redo branch also retires dependent edges, including through a third plate. [Tests](transfer_checks.blood) exercise branching, blocked undo, recovery, reordered tabs, invalid links and a return to the earlier archive format. Version 2 appends a bounded list of links under the checksum and verifies order, direction and part counts. Workspaces with independent histories continue to use version 1.

Run the [linked post transfer](validation/everyday218/README.md#move-linked-posts-between-plates) in the release runner with four Blood workers. Two Mac runs took 1.00 s and 0.96 s for this case including live calls, slicing and program checks. An additional 1440 × 900 pt Mac session used live MCP to select both posts and synthesized clicks to move them. An AI settings request during destination selection failed. The Mac Save panel wrote a 21,380-byte workspace. A fresh process restored the 1 + 3 arrangement. Undo produced 3 + 1 and Redo restored both saved steps. Both programs matched the runner digests, beginning with `B733C2FE` and `87FC0BA8`. The original bridge fixture still has first-layer warnings. Opening a Build 248 workspace and copying the centered part onto its counterpart moved only the incoming copy, from Y 128 to 118 mm. An attempted live batch with a settings edit after the switch failed before copying anything.

The final incremental release build took 3.15 s and all 1,202 uncached native tests passed in 48.77 s with the local fixtures. The v23 runner passed 11 CLI and 15 native cases. The offline checker passed 25 tests and the temporary signed bundle passed 31 kit checks. The test runs overlapped on the same Mac. These measurements do not establish an interactive latency bound or physical print quality.

## Build 250 slicing a whole workspace

[One queue](slice_all.blood) captures a stable key, edit step, input digest and slot per plate. The Mac reuses current successful exact previews. A single worker slices and replays one remaining plate at a time, freeing its mesh snapshot before the next step. The window retains staged previews until all inputs still match. [Tests](slice_all_checks.blood) cover cancellation after an intermediate result, worker failure, a stale inactive input, reorder, close, open, edits, Pause, retained checks and replacement of just one tab. [Headless checks](workspace_check.blood) use the same engine and retain only reports between iterations. This difference matters for peak memory.

Use the pinned Blood compiler in release mode, four workers and the local X1C profiles. Run the [public acceptance case](validation/everyday218/README.md#slice-all-plates-and-reuse-checked-previews) to reproduce zero, one and two reused previews. The case took 0.73 s in the final run, including separate CLI controls. [Two surface checks](workspace_check_checks.blood) also compared SuperTack and textured PEI results with the respective independent 3MF checks.

The larger test used a private four-plate file with 20, 30, 97 and 899 layers. The first two came from moving the linked posts. The third had a missing tip and the fourth had three findings. A cancellation while generating the fourth plate retained the previous results. Retrying gave the original 899-layer program digest. Selecting the blocked tab withheld export there. The read-only CLI and MCP reports agreed, including the three passed checks, one failed check, six findings and estimates totaling 29,327.44 seconds and 183.50 g. Those estimates include the held plate. The file digest stayed unchanged.

For each timing pair, start on the checked workspace, run `live slice-all`, reopen the file, then run `live slice-all` again using each fresh revision and target. Read the final job's `elapsed_ms`, compare every tab against the initial report and repeat. Opening and client round trips are excluded. The blocked tab is checked every time.

| Run | Reuse three successful checks | Regenerate all four |
|---|---:|---:|
| 1 | 239 ms | 1,706 ms |
| 2 | 240 ms | 1,679 ms |
| 3 | 240 ms | 1,706 ms |

The window process had 486,096 KiB resident after these runs. This is a single sample. Peak memory with old and staged previews, 12 large plates and frame latency during snapshot creation remain unmeasured. The private workload is excluded from the repository.

The final incremental build took 4.59 s. The uncached native run passed all 1,211 tests in 80.78 s with local fixtures and concurrent window use. The v24 runner passed 11 CLI and 16 native cases. The offline checker passed 25 tests and the temporary signed bundle passed 31 kit checks. These results cover offline behavior.

## Build 251 splitting and merging objects

[The acceptance case](validation/everyday218/README.md#merge-and-split-disconnected-objects) compares CLI and MCP editable files, the native window and checked programs. On the linked posts the merged and split projects each checked 30 layers. The split program matched its reopened version. Two undo steps restored the original input digest. Both arrangements showed three contact patches and 720 mm² of source area. Sampled bead coverage changed from 688.90 to 687.23 mm² and estimated duration fell by 41 seconds. The object boundaries can change toolpaths even when every vertex stays in place.

The [topology pass](shell_topology.blood) connects paired directed edges, checks the fan at each vertex and rejects ambiguous contacts and containment between solids. It does not prove every surface is free of self-intersection. In Blood, moving a collection inside a loop over all objects failed ownership checking. Copying the neighbors before and after the anchor in two ranges makes the single transfer of new meshes explicit. [The edit](shell_objects.blood) validates placements before publishing any source to history.

Generate the [history housing](validation/history238/README.md) with the release acceptance runner. Time three runs of each command with four workers and one fresh process per run. Read `elapsed_ms` and `plan.parts`. Use `/usr/bin/time -lp` for maximum resident bytes.

```sh
build/everyday-acceptance --history-obj > build/history-housing.obj
for steps in '[{"action":"select","value":"1"}]' '[{"action":"merge-objects","value":"1,2"}]' '[{"action":"merge-objects","value":"1,2"},{"action":"split-objects","value":"1"}]'
do
  BLOOD_THREADS=4 /usr/bin/time -lp build/engineering-slicer plan build/history-housing.obj --machine x1c --plate supertack --orientation z --copies 2 --limit-flow true --limit-wipes true --plate-actions "$steps"
done
```

| Plan with 163,240 placed faces | Elapsed ms, three runs | Largest resident bytes |
|---|---|---:|
| Select first copy | 27.12, 23.57, 23.56 | 34,177,024 |
| Merge | 57.80, 55.17, 56.00 | 72,351,744 |
| Merge then split | 84.39, 83.55, 83.90 | 88,293,376 |

Both original centers returned with independent mesh sources. The window operation runs synchronously. These process measurements leave frame latency and large-mesh cancellation open.

The [local release build](https://github.com/brentyates/engineering-slicer/commit/58ff74b2347592138c691e5fdac644e1209547e5) took 6.08 seconds incrementally. The final uncached native run passed all 1,220 tests in 55.67 seconds with local fixtures. The v25 acceptance runner passed 11 CLI and 17 native cases. The independent offline checker passed 25 tests and the temporary signed bundle passed 31 kit checks. The checkout executable reproduced both checked programs from the editable files. These checks made no printer connection.

## Build 252 Studio workspace conversion

The [worker](studio_all.blood) reads the reviewed archive once and borrows the decoded assembly to build each plate. It stages independent desks in configuration order. Only a complete result with the expected target and content revision can replace the open document. The [window tests](studio_all_checks.blood) cover cancellation, late failure, source replacement after review, retry, UTF-8 labels, independent undo and save. The [CLI and MCP tests](studio_all_command_checks.blood) also cover stale digests and invalid destinations.

To reproduce, run the [v26 acceptance suite](validation/everyday218/README.md#import-both-studio-plates) with four Blood workers and the X1C profiles. Open the same Studio fixture in a running window, click **Open all plates**, save with the Mac panel, then click **Slice all**. Compare the workspace SHA-256 and the two program digests with case 28. Run the same steps with **Arrange all** on the overlapping fixture. Compare each tab against `studio-parts --whole-plate true` with the same source plate, digest and refit option followed by `check-project`.

The normal fixture yielded identical editable bytes through the window, CLI and MCP. Both 30-layer programs matched independent controls. On the overlapping fixture the original input and live target survived a failed import. Arrange all moved one post. The native runner took 849 ms for case 28 including conversion, rejection cases, independent replays and the window. The native chooser itself was exercised separately.

A private run used six existing archives. Three converted without arrangement, two required explicit arrangement and one was rejected for an unsupported assignment on the seventh plate. There were 14 tabs across the five workspaces. Two variants of one design had identical check results. Every one of the 13 generated programs matched its single-plate control, including layer counts and findings. Two of those programs had a missing-tip hold. One more tab failed to slice at layer 92 in both paths. The other eleven checks reported warnings. These source files and their machine output stay local.

On the three-plate, 417,098-triangle assembly, the first attempt failed on the last plate. The previous two checked previews remained available. Rearrangement moved one object. The Mac panel saved exactly the same 30,045,081 bytes as the CLI. Reopening and checking all three reproduced their programs. Timings below are single observations from the window worker, including polling, with four Blood workers.

| Operation | ms |
|---|---:|
| Convert the reviewed archive with arrangement | 127 |
| Open the saved workspace | 79 |
| Slice and check the initial 6, 8 and 1 objects | 2,846 |
| Apply four walls and 25% infill to object 2 on tab 2, then time Slice all with two reused previews | 679 |
| Slice all after Undo, again with two reused previews | 659 |

The final native suite passed 1,227 tests in 90.90 seconds during concurrent integration work. All 29 acceptance cases, 25 offline checker tests and 31 local kit checks passed. The macOS process logged a window movement warning after each native save panel. File verification and subsequent window operations succeeded. Larger memory-pressure runs, persistence of conversion receipts and physical prints remain untested.

## Build 253 open outer walls

Build 252 reported a thin part on layer 2 of the [relief strip](validation/everyday218/README.md#inspect-the-restored-outer-wall). The source measured 116.35 mm². The 0.21 mm inset returned an empty shell and flagged an open boundary walk. A larger private plate had the same failure on layer 92 of 140 with a 924-vertex, 2,703.71 mm² section. The earlier offset wrapper discarded the open flag.

[First shell generation](paths.blood) now uses that flag. Only an open, empty result on an eligible ordinary X1C SuperTack PLA layer after the first can enter the [new retry](wall_restore.blood). The retry recomputes the offset from the same cut on a grid 512 times finer and rounds the closed walk back to microns. It runs before the reduced-width tip fallback. Closed empty offsets keep the existing behavior. Combined sections, specialized features and experimental jobs have separate rules.

Both source and rounded perimeter must be simple positive single rings of 3–2,048 vertices. Ring counts must survive rounding. The inset must lie inside the source and retain at least half its area. For inset d, every pair of perimeter and boundary segments must have clearance ≥ d − 0.007 mm. The boundary distance in each direction must be ≤ √2 d + 0.007 mm, allowing a right-angle corner. Uncertain intervals fail. These are conservative acceptance bounds before seam placement. They do not measure the swept area of final extrusions. Pairwise checks take quadratic time in the worst case and run only on the retry. Failure leaves the layer unresolved or slicing fails. Full generation also checks fill containment.

The [native relief test](angled_relief_checks.blood) checks nine restored walls, rejects thin-tip substitution and requires over 50 mm of solid fill on the final layer. [Rejection tests](wall_restore_checks.blood) cover crossing and pinched loops, holes, inadequate clearance, lost spurs, inward detours and genuine collapse. The public case generated 992 moves across 10 layers. CLI and MCP agreed and live Preview focused layer 2. The prior binary failed just the relief case in CLI mode.

On the [five private workspaces from Build 252](#build-252-studio-workspace-conversion) all 14 plates generated programs. Thirteen digests matched the earlier build. Twelve had warnings and two retained missing-tip holds. The newly completed plate yielded 317,926 moves. Its restored 919-vertex loop measured 0.209323 mm minimum clearance for a 0.42 mm wall. A 37.057 mm isolated span at layer 119 and five skipped loops reported at layer 45 still require review. Offline packaging and independent extraction reproduced the program digest.

Single observations of `check-project` for that plate with `BLOOD_THREADS` set to 1, 4 and 8 took 4.456, 2.026 and 1.665 seconds during other validation work. All three digests matched. These observations establish repeatability only. For a controlled comparison, use the same saved plate and profile, repeat each width on an idle host and record the median and range.

The uncached Blood native suite passed 1,232 tests in 48.27 seconds. All 30 cases of [everyday218/v27](validation/everyday218/README.md), 25 verifier tests and 31 local kit checks passed. No printer was contacted.

## Build 254 bed contact before rotation

The [angle worker](angle_worker.blood) captures the selected part's measured first layer from the current plate. Each trial reuses its own sliced paths. The quick geometric screen still checks only the two end cuts. A [thumbnail](angle_map.blood) uses model strokes, arcs and difference bands in the same XY frame as Coverage. Each rotation gets the same physical scale around the placement center. Incomplete maps and clipped bounds suppress the image. Measurements can remain available when a map exceeds the retention budget.

Trial images use at most 8 × 320 × 200 × 4 bytes per set (1.95 MiB). A check snapshot copies previously checked rows and images. The [window](angle_footprint.blood) reuses up to nine host image slots. This is a buffer count. Total process memory, temporary copies and upload latency remain unmeasured. The Blood compiler rejected moving a pixel buffer into the read-only image API. Passing it by view avoided an extra explicit clone on upload.

The [mixed wedge acceptance case](validation/everyday218/angles.blood) compares all eight fields of the selected part with independent CLI checks, including cancellation, retry, Apply and Undo. The current 365.85 mm² became 87.45 mm² at either 90° rotation around X. The adjacent 400-layer post stayed out of that calculation. A [second-part test](angle_contact_checks.blood) also reproduces every trial pixel after applying and slicing.

Two private two-part variants gave the same results. The original stopped at layer 97 with a missing tip. The selected part had two narrow patches. Of four wider candidates, only X 90° passed the offline checks. The other three had unresolved wall clearance on 21, 2 and 3 layers.

| Selected part | Current | X 90° |
|---|---:|---:|
| First cut sampled area (mm²) | 8.27 | 45.02 |
| Planned model contact (mm²) | 7.98 | 38.62 |
| Uncovered area (mm²) | 0.29 | 6.40 |
| Source coverage | 96.52% | 85.78% |
| Connected patches | 2 | 1 |

The applied candidate matched both CLI programs and all measured contact fields. It still reported a 46.262 mm isolated span on layer 21 and four skipped loops starting on layer 36. Undo restored the original program and hold. First-layer coverage does not establish physical adhesion, opening dimensions or print readiness.

With four workers and local profiles the uncached native suite passed 1,237 tests in 91.58 seconds during concurrent checks. All 30 cases of [everyday218/v28](validation/everyday218/README.md), 25 verifier tests and 31 local kit checks passed. No printer was contacted.

## Build 255 follow an opening through rotation

The [native trial](angle_trial.blood), CLI `compare-opening` and MCP `compare_opening` share a read-only measurement. Choose an opening from the current exact check. [Selection](angle_opening.blood) keeps its part, axis and original layer range. The two-step interpretation requires exactly two measured runs on that axis, adjacent layer ranges, centers less than 0.001 mm apart and section diameters differing by more than 0.10 mm. Ambiguous runs keep only the chosen region. A partial source review produces no estimate.

[Mapping](angle_axis.blood) uses the instance transform and the rotated mesh's actual bounds. It checks transformed triangles before moving the two endpoints into the trial frame. The comparison covers the interval from the first to last source cut center. A [geometry test](angle_axis_checks.blood) follows all six sections of a scaled and inverted rail with a plate turn. An asymmetric wedge checks recentering.

During trial replay, the program reader forwards positive XY deposition with declared width and layer height. Each centerline sweeps a horizontal disk through that height. The [clearance calculation](angle_sweep.blood) clips the centerline to the axial interval expanded by the bead's reach, then bounds the radial distance using a separating direction. Arc chords include up to 0.001 mm of sagitta allowance plus the difference in endpoint radii. Invalid moves or exhausted subdivision budgets suppress the estimate. The reported diameter is capped by the source section. Model-only results exclude removable paths. A second check matches the limiting deposit's endpoint to the staged Preview within 0.002 mm. Applied links require the checked program to match the trial digest.

| [Three-hole rail](validation/everyday218/README.md#track-a-stepped-opening-through-a-rotation) | Original Ø | X 90° estimate | Limiting outer wall |
|---|---:|---:|---|
| Shaft #6 | 4.393 mm | 4.196 mm | Layer 35, move 13 |
| Recess #3 | 8.388 mm | 8.190 mm | Layer 25, move 26 |

The new plate had no measured vertical openings. Both original links led to the third axis. CLI, headless MCP and live inspection matched. All eight smaller returned angles also matched independent CLI runs. At X 0.5° the recess estimate dropped to 4.388 mm on layer 21. A bead touching the end plane can bring the narrower shoulder into the bound. This result calls for inspection. It cannot establish the diameter at the mouth or predict printed fit.

On a private eight-part plate, selecting recess #10 on part 5 also tracked shaft #9. The four CLI and headless MCP comparisons agreed. X 90° gave 3.997 and 7.788 mm. After applying that trial in the Mac window, layer 63 move 454 and layer 73 move 381 both belonged to part 5. Undo restored the original program and all 16 opening regions. The plate still carried an isolated wall warning.

With four workers and local profiles the uncached Blood suite passed 1,246 tests in 93.76 seconds during concurrent checks. All 31 [everyday218/v29](validation/everyday218/README.md) cases, 25 verifier tests and 31 local kit checks passed. No physical qualification was performed.

## Build 256 mirror selected objects

[Mirror](mirror.blood) transforms the source coordinate that maps to the chosen plate axis. It reverses triangle winding, including fine faces, and keeps the placement rotation and scale. The staged mesh pool shares a reflected source among copies that need the same local reflection. The edit publishes only after the whole plate passes placement checks. An unsuccessful attempt removes the staged meshes. A second mirror can restore geometry, but use Undo to restore the original links and history.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --timeout 360 -k 'mirror '` with the development fixtures. All nine checks passed in 10.68 s with four workers. They include 72 pose and axis combinations, a nested pair at the clearance boundary, a stationary neighbor, preservation of redo history on rejection, editable project and recovery round trips, and native toolbar input at 1120 × 720 and 1440 × 720.

In [everyday218/v30](validation/everyday218/README.md#mirror-one-linked-elbow), case 31 took 895 ms including command launches, the native session and archive inspection. The mirror moved the second elbow arm from X 138.4 to 189.6 mm while the first stayed at 66.4 mm. The six-layer, 4,976-move program matched across CLI, MCP, the open app and reopen. The live edit took one undo step. The original input digest returned on Undo.

On a separate three-object plate in a 1440 × 900 light Mac window, X on object 1 conflicted with object 3. The app retained the clean input and empty history. Y succeeded. The checked 899-layer program matched a separately exported and reopened CLI project at 210,139 moves. Review flagged isolated walls, missing first-layer islands and skipped wall loops. Neither inspection nor successful replay determines printability.

The full uncached suite passed 1,255 tests in 76.34 s while other checks ran. The release build took 6.53 s with cached dependencies. All 32 everyday cases, 25 verifier tests and 31 local kit checks passed. These are single observations on this Mac. No printer was used. Custom reflection planes, feature-specific jobs and a before-apply reflection preview remain outside this implementation.

## Build 257 independent plate dimensions

[Scale](resize_ui.blood) starts in uniform mode. In independent mode the app stores only edited dimensions and the preview projects vertices with separate factors around the existing XY center and bed plane. [Apply](resize.blood) maps the factors back through the placement rotation and bakes them into a new source for this instance. It centers changed source coordinates before rounding to binary32 and checks the resulting dimensions within 0.00005 mm in Euclidean distance. Original uniform scale, unedited coordinates, process settings and peer links stay intact. Undo restores the former shared source. The change can distort any feature of the edited part.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --timeout 360 -k 'resize '`. Nine tests passed in 6.34 s. They cover 24 placements, nested clearance, rejected edits, history, recovery, a live draft, five visible grips on an oblique rail and the light controls at widths 1120 and 1440. The [render comparison](resize_ui_checks.blood) fixes the projection before comparing preview and committed pixels. Fitting the camera separately to the new height initially invalidated this comparison. The numeric drag state uses a one-based axis because Blood rejects text in a Copy type.

The [linked elbow case](validation/everyday218/README.md#resize-one-linked-elbow) took 1.124 s including two native sessions. The proposal left the input digest and undo list untouched. The applied program matched after reopening and across CLI and MCP. The runner independently read the deposited outer walls on every layer. The two elbows ended at 1.2 and 2.4 mm, with first-layer X spans of 63.2 and 49.2 mm and equal Y spans of 63.2 mm. The archive contained 5,625 moves.

On a separate eight-object plate, a visible proposal for object 4 set X to 11 mm and Z to 18 mm. Manual Apply kept Y at 21.000001907348633 mm. The other seven object records were unchanged. The result had 90 layers and 46,485 moves, with the same isolated-wall finding on part 8 as the original. The round-opening report changed from 16 zones to 14. Both zones on part 4 were absent after scaling. **A missing round-hole measurement does not imply that a hole disappeared or that a fastener will fit.** A second test stretched a rail from 8 to 24 mm tall and retained its six opening zones. It produced 120 layers and 8,044 moves with a wall warning at layer 61. Both programs matched independent CLI exports after reopening. Undo restored each original input.

With four workers during concurrent verification, a release build took 5.38 s with cached dependencies. The uncached native suite passed 1,264 tests in 83.90 s. All 33 everyday cases, 25 verifier tests and 31 local kit checks passed. These are single observations. Timing on dense nested geometry, elliptical opening analysis and physical fit remain unqualified.

## Build 258 measure in Prepare

[Measure](measure.blood) finds the front triangle under a click and interpolates the point in plate coordinates. It can snap to a vertex, a real edge or its midpoint. Edge picks exclude shared coplanar diagonals. The [on-screen overlay](measure_ui.blood) redraws the same 3D points with the current camera. Depth breaks make the shoulders in a straight-on view easier to locate. Picked geometry and measurements stay out of project history, exported meshes and generated paths.

[Circle mode](measure_circle.blood) cancels opposite coplanar triangle edges and fits a circle to the nearest complete boundary on the picked plane. It checks depth again at the snap location. The search covers up to 65,536 triangles in the plane and loops with 16–4,096 segments. Each edge must advance by at most 30°. The fit checks planarity within 0.001 mm and radial deviations within 0.01% of the radius, clamped to 0.0001–0.002 mm. Click within 20 reference pixels of the rim. The reported diameter is a fit to the vertices. A coarse polygon, partial arc, ellipse or occluded edge may yield no reading. The parallel rim gap combines the axial distance and the nearest in-plane distance between the fitted circles.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --timeout 360 -k 'measure '`. All 11 matched tests passed in 18.69 s with another build running. The [desktop checks](measure_ui_checks.blood) exercise the light toolbar with the inspector both open and closed, three picks at 1120 and 1440 pt widths, camera movement and manual control. The [linked posts](validation/everyday218/README.md#measure-two-placed-posts) case took 446 ms including subprocess launches. CLI, MCP and the running app agreed on a 16 mm edge, 90° corner, 56 mm horizontal gap and 68.819 mm diagonal. Two surface picks on the separate heights gave 40 mm perpendicular separation. The live revision advanced from 1 to 11 while the input digest, selection, dirty flag and undo history stayed fixed.

In a separate native run the two outer rail counterbores measured 8.4 mm each with centers 36 mm apart and a 27.6 mm gap. The middle 8.4 and 4.4 mm openings had centers 4 mm apart vertically. The nearest rim distance there was 4.472 mm. On part 4 of an eight-object assembly the top view hid the outside edge of a recessed shoulder. Orbiting slightly exposed the second rim. Both centers were at Z 3 mm and the fitted diameters were 4.2 and 8 mm, giving 1.9 mm of radial separation. Both original projects retained clean input and empty undo history.

With four workers during concurrent checks the cached release build took 5.57 s and the uncached suite passed 1,275 tests in 86.64 s. All 34 everyday cases, 25 verifier tests and 31 kit checks passed. These are individual observations. Hit testing still scans triangles. Large dense meshes, physical dimensional accuracy and a user trackpad walkthrough remain open.

## Build 259 review linked CAD revisions

The [comparison worker](replacement_diff.blood) transforms active-instance triangles into plate coordinates. It rounds each vertex to the nearest micron, packs three signed 21-bit coordinates, orders the three vertices and sorts complete keys. Merging the two lists counts duplicate triangles once per occurrence. The in-place sort needs 32 bytes per face for keys and indices plus a separate change mask. Work is O(n log n) with cancellation checks. More than four million input faces combined skips highlighting. These are ordinary slicing faces. Winding, exchange-only fine facets and volumetric differences are outside this comparison. Re-triangulating a flat face may flag the entire face.

To repeat on a Mac with the profile kit and four workers, run the [v33 comparison](validation/everyday218/README.md#review-linked-rails-with-unchanged-dimensions) and `blood test --engine native --frozen -k replacement`. For the smaller local change, export two copies of `examples/bolt-rail.obj` with Z up, SuperTack and both motion limits. In a copy of the source, multiply X and Y by 5.4/4.2 on the 128 vertices where 17.63 < X² + Y² < 17.65. Write eight decimal places and leave Z unchanged. This widens only the middle recess from 8.4 to 10.8 mm. Select object 2 and use the live CLI to propose the revision for both.

The first walkthrough hid the change underneath the part. The revised [view](replacement_review.blood) frames both affected copies and starts underneath when added triangles have a mean vertex height below 40% of the selected object's height. It can still miss obscured features. Before and After share a camera. At 54 × 18 × 8 mm the window reported 1,792 matched and 384 changed triangles per side, with a 13 ms import job on each of two trials. This is the window's job timer including import, independent of rendering. No dense model comparison timing yet.

The user control applied the captured mesh to both copies in a single undo step. The centers stayed at (128, 115) and (128, 141) mm. The original and revised offline checks passed with the same isolated inner wall warning on layer 21 of 40, spanning 17.548 mm. The move changed from 149 to 155. Undo restored the input digest and clean state. A second proposal followed by Cancel preserved all 40 cached layers and the redo step.

The final uncached native suite passed 1,283 tests in 75.15 s alongside other checks. The cached release build took 3.23 s. All 35 acceptance cases, 25 verifier tests and 31 local Mac kit checks passed. The signed bundle was temporary. No physical print or installation.

## Build 260 reload an original mesh

The [source link](mesh_disk.blood) follows a mesh asset in memory. Startup and background imports compute a SHA-256 digest from the same bytes used to decode the model. A matching digest avoids decoding and storing a duplicate revision. It still costs a worker snapshot, a file read and hashing. The [tests](mesh_disk_checks.blood) compare the slice identity, editable archive and recovery bytes with an unbound copy. Baked geometry drops its link. The active label never supplies a path.

Run the [v34 external edit case](validation/everyday218/README.md#reload-a-source-after-an-external-edit) with four workers. To repeat the interactive test use the modified OBJ from [Build 259](#build-259-review-linked-cad-revisions). Open a temporary copy of the original rail with two instances, Z up, X1C, SuperTack and both motion limits enabled. Select part 2. Run `reload-source` through live MCP, then overwrite the OBJ with the enlarged recess. Click **Reload all 2**, cancel and repeat through MCP. The unchanged job took 13 ms. The two changed jobs took 6 and 13 ms by the window timer. These three observations include scheduling variability and exclude rendering.

Both routes found 12 horizontal rims in each version. Ten matched. The other two went from 8.4 to 10.8 mm at X 128, Y 141 and heights 0 and 4 mm. These are the two ends of one recess. Selecting the first row outlined that rim in both views. Overwrite the file with the original before clicking Apply. The captured revision still produced the same 40-layer program as Build 259, SHA-256 `CA0C06ECC2B49F9BCD976C328FD970EC8845D2D069F6404136EA0FB74474F194`. The isolated wall warning at layer 21 remained. Reloading the selected copy alone reversed its recess change and left two independent assets. Two undos restored the original input and linkage. Another unchanged reload kept both redo steps.

[Detection](replacement_rims.blood) follows complete horizontal boundaries on regular faces, including exterior edges. It stops at ambiguous connectivity, above 196,608 directed horizontal edges, 65,536 boundary edges, 4,096 points per loop or 256 distinct rims. [Comparison](rim_changes.blood) matches centers and diameters within 0.002 mm. A unique unmatched pair at a common center counts as resized. Remaining rims count as removed or added. Reports include up to 12 changed rows for the active copy. Tilted or elliptical rims and semantic feature tracking remain outside this measurement.

The cached release build took 3.03 s. During concurrent verification 1,295 native tests passed in 95.57 s, followed by a separate native shortcut and layout check at 1120 and 1440 points. The 36 acceptance cases, 25 verifier tests and 31 offline Mac kit checks passed. No installation or physical print.

## Build 261 object menus and independent copies

[Secondary clicks](context_gesture.blood) use logical window points for the four-point drag threshold. After that threshold the ordinary camera pan receives the entire initial displacement in viewport coordinates. The [menu](object_menu.blood) captures its target, revision, ordered selection and available commands. It dispatches the chosen command through the same window actions as the sidebar. The application remains inspectable during a menu, with live edits held until dismissal. The first layout with separate roots let an outside click reach the underlying Slice button in a headless test. A permanent shared stack now keeps the control IDs stable and blocks underlying input. Both tested widths pass that regression.

[Making a copy independent](independent.blood) clones its immutable source and recalculates the plate plan. It refuses changes in pose and leaves session source information intact. The new mesh consumes retained geometry budget. Native tests ran 63 detachments on a 64-copy plate and undid 48 steps before branching. For a linked pair with settings and labels, run the [v35 acceptance case](validation/everyday218/README.md#make-one-rail-independent) with four workers. Full X1C programs differed in 40 object label comments from 16 to 30. All remaining bytes matched. CLI and MCP editable archives matched byte for byte. The checked independent program survived reopening.

For a larger local check, open an eight-object actuator assembly and clone object 5 with `clone-near`. Choose Fit. Right-click object 5 on the plate, dismiss, then Control-click the ninth name in Objects. A live attempt to detach it while its menu was open failed. Choose **Make independent** and check the project. Undo and check again. Replay the same edits through CLI export and package each offline with the corresponding checked hash. Both programs had 79 layers, estimated 3,207.32 s and 11.019 g. Both warned of a 37.232 mm isolated outer wall on object 8 at layer 2. Exactly 75 object label comments changed from 121 to 135. All remaining program bytes matched. Undoing the clone restored the original input digest and clean state. These checks concern internal program consistency. Physical fit and Studio equivalence remain unproven.

The cached release build took 2.67 s. The uncached native suite passed 1,306 tests in 87.74 s during concurrent checks. All 37 acceptance cases, 25 verifier tests and 31 Mac kit checks passed. The Mac walkthrough used simulated input on the native window. Physical mouse and trackpad comparison remains open.

## Build 262 Studio source inventory

[The reader](studio_attributes.blood) counts marks in the worker before allocating mesh buffers. It shares the triangle-attribute iterator with the indexed geometry decoder. The extra pass inflates and scans each model again when the user confirms a conversion. Cancellation is checked between files and every 256 XML tokens. ZIP inflation and the bounded [profile inventory](studio_settings_inventory.blood) can still delay cancellation. This pass cannot diagnose mesh topology.

A warm local CLI listing of six private Studio files covered 26 plates, 55 root items and 1,774,916 source triangles. Wall times were 47, 89, 110, 18, 34 and 16 ms in one run. Each timing includes process startup, archive reads, hashing and JSON output, without mesh conversion. The 110 ms file contained 752,432 triangles. These single samples do not establish tail latency or cold disk performance. Repeat with `time build/engineering-slicer studio-parts INPUT.3mf > listing.json` and record `attributes.triangles`, `attributes.instances` and `settings.project_keys`. The [public fixtures](validation/everyday218/README.md#check-studio-import-diagnostics) exercise correctness on much smaller geometry.

The cached release build took 3.95 s. The uncached native suite passed 1,319 tests in 52.94 s. All 38 workflow cases, 25 offline verifier tests and 31 temporary Mac kit checks passed. Adding pre-conversion counts exposed a synthetic chooser test that had added 63 items without updating the build count. The test now checks refusal of the mismatch before exercising both buttons with a consistent 64-item plate. The Mac checks used simulated clicks. The UI and CLI checks on plate 9 returned identical import reports, program digests and the same skipped-wall warning. No print was attempted.

## Build 263 Skipped wall coverage

A short [outer probe](wall_probe.blood) on layers 40 and 41 of a converted 50-layer Studio part returned zero outer skips while the full job reported four skips. The [shared inner step](classic_wall_step.blood) identified two second-wall candidates per layer. Each needed a 0.60208 mm cumulative inset. The four rejected boxes span 0.006 to 0.102 mm in X and 0.078 to 0.096 mm in Y. The same-part nominal model beads covered all four boxes. This is evidence about the rejected centerlines. It cannot exclude gaps elsewhere in the source section.

The [coverage pass](skipped_loop.blood) runs on the final ordered planned strokes for a marked part and layer. A straight segment or directed arc, expanded by its nominal radius, gives a signed distance at a point. The minimum across strokes changes by at most the distance traveled. An unambiguous center distance proves a rectangular bound. Otherwise the check bisects along the longer dimension, leaving inconclusive boxes unknown at a 0.001 mm half diagonal. The point and box passes have separate limits of 250,000 work units per marked part-layer. The first charges source coordinates and strokes per mark. The second charges strokes per subdivision test. Travel, supports, adhesion and neighboring parts cannot cover a mark. These are planar estimates before printer rounding and extrusion physics.

[Reproduce both synthetic controls](validation/everyday218/README.md#compare-skipped-inner-and-outer-loops) with the public runner. Builds 262 and 263 produced byte-identical embedded G-code for each of the converted plate (193,176 bytes), the inner spur (35,797) and the uncovered outer spur (28,130). Each program was extracted from a separate checked package and compared using `cmp`. These comparisons are between local builds. Studio byte equivalence remains a separate test.

The cached Blood release build took 5.50 s. The uncached native suite passed 1,327 tests in 92.47 s during concurrent checks. All 39 integrated cases, 25 verifier tests and 31 temporary Mac kit checks passed. The Mac walkthrough used simulated input. Physical printing remains untested.

## Build 264 Per-instance Arrange pins

[Reproduce the linked-post case](validation/everyday218/README.md#pin-one-linked-post) with the four-worker native runner. The pin alone changed the document identity while preserving the program digest. The 4 mm arrangement moved the free post and bridge. A 250 mm request failed without a partial project. The [storage checks](pinned_storage_checks.blood) compare an unpinned document, 3MF and recovery header against Build 263 with the same build marker. Adding a default field to a Blood JSON record can change all three encodings. The writer omits the false pin on these paths.

The [solver](pinned_pack.blood) reserves the fixed footprints before placing free parts. Trials share a budget of 8,192 projected candidates, four million faces and twelve million visits. The [tests](pinned_pack_checks.blood) cover an exact 86 mm opening between anchors, an orientation-dependent fit, a cutter conflict and interlocking elbows. A failed bounded search cannot prove a plate is impossible.

An eight-part assembly provided a separate Mac check. The original and pin-only checks agreed byte for byte by program SHA-256. The toolbar and CLI agreed after Arrange on the 79-layer program. Both layouts warned about isolated walls. The longest flagged span changed from 37.232 mm on layer 2 to 16.749 mm on layer 44. The measurement depends on the planned paths. Neither result establishes physical strength or printability.

With the pinned Blood compiler, four workers, installed profiles and local fixtures, the incremental release build took 6.03 s concurrent with the uncached native suite. All 1,336 tests passed in 108.96 s. The integrated run passed 40 cases, 25 verifier tests and 31 temporary Mac kit checks. The Mac walkthrough used simulated pointer input. No physical print was attempted.

## Build 265 Selected alignment and equal gaps

The [shared operation](align_parts.blood) computes proposed XY centers from the transformed bounds and validates the whole plate. The preview holds a placement vector, the ordered member numbers and a tab and edit identifier. It shares the immutable meshes with the document. A human can change an AI proposal in the same panel. Apply checks the identity again, replans and commits once. The preview stays outside the slice identity, project and Undo stack.

[Run case 41](validation/everyday218/README.md#align-against-a-pinned-post) with the native runner. Two free objects align to the pinned post. Spacing the bridge between the posts yields 19.5 mm on both sides and exactly the same program SHA-256 as using explicit coordinates. The [geometry tests](align_parts_checks.blood) exercise six alignments, separate spacing intervals and an interlocking pair that clears at 2.00 mm and fails at 1.99 mm. The [protocol tests](alignment_protocol_checks.blood) check a 64-member proposal over two inspection pages.

On a separate eight-object Mac project, two mounts moved to share a front edge with a third one. The resulting 79-layer check matched a CLI replay by program SHA-256. It warned of a 37.232 mm isolated outer wall span on object 8 at layer 2. In a second trial, measuring the edge gaps from the four applied placements yielded 23.995428 mm three times. Neither check measures real deposits.

The first uncached run passed 1,347 of 1,348 tests. A shortened conflict message no longer used the same Pinned label as the object list. Restoring that label and rerunning with four workers, installed X1C profiles and the local fixtures passed all 1,348 in 51.42 s. The concurrent incremental release build took 6.33 s. These wall times include variable load. All 41 integrated cases, 25 verifier tests and 31 temporary Mac kit checks passed. No physical print was attempted.

## Build 266 Object visibility and plate membership

Visibility belongs to the live desk, outside its immutable meshes, placement plan, edit history and disk representation. The [render tests](hidden_render_checks.blood) exercise full and reduced resolution, an occluded pick, measurement, grid and cut views, and identical Preview output. [Case 42](validation/everyday218/README.md#hide-objects-and-copy-a-selection) checks a hidden bridge against a full three-object slice and compares a two-object plate with a CLI removal control. The new plate copies only the mesh sources needed by the selected instances. Copies retain their links within that plate. A separate plate consumes additional memory.

On an eight-object Mac project, hiding five objects and slicing retained the full program SHA-256. The new three-object plate matched the program from removing parts 8, 7, 5, 4 and 3 in decreasing order in a separate CLI run. Both checks covered 79 layers. Original and subset warned of isolated walls at layers 2 and 49 respectively. These are offline comparisons between two paths in this application.

The Mac walkthrough caught a menu regression. The input handler registered after the new Hide button received secondary clicks there instead of on the object name. Binding the handler immediately after the name fixed it. A [headless test](object_visibility_checks.blood) now dispatches a native secondary click at the name's measured bounds. The live walkthrough also repeated that click and checked the isolated instance.

With four workers, installed X1C profiles and local fixtures, the final uncached native run passed 1,361 tests in 59.14 s. The concurrent incremental release build took 5.46 s. All 42 workflow cases, 25 verifier tests and 31 temporary Mac kit checks passed. Mouse events were simulated. No physical print was attempted.

## Build 267 Named selections

Each instance stores a plate-local selection name. The project encoder omits empty names to preserve existing bytes. Editing a name changes the document identity. Recalling a set only changes the live selection and reveals its members. [Storage tests](group_storage_checks.blood) cover UTF-8 and embedded quotes, older defaults, recovered history, duplicate behavior and collisions during transfer. [Window tests](named_selection_ui_checks.blood) exercise the shortcut and text field.

The compiler rejected string addition in a new boundary test and an unhandled missing map key in a transfer test. Using interpolation and handling the missing key explicitly brought the uncached native suite to 1,369 passes in 57.508 s with four workers, installed profiles and local fixtures. The concurrent incremental release build took 8.911 s. These are elapsed times on a shared Mac, with no claim about relative speed.

[Case 43](validation/everyday218/README.md#recall-a-named-selection) reproduced the original 30-layer program after saving, renaming and reopening a two-object selection. All 43 workflows, 25 verifier tests and 31 temporary Mac kit checks passed.

In a light 1440 × 900 pt test window, a simulated click and keyboard input named three members of an eight-object project. A simultaneous live edit during text entry completed zero steps. The first layout wrapped a short group name early. After widening the label, the same edit over live MCP matched the input identity from the text field. Clicking **Select group** on the sixth row restored members 6, 1 and 2 in that order. The original, reopened CLI and live checked slices had the same 79-layer program SHA-256. All retained an isolated wall warning for part 8 on layer 2, with a longest span of 37.232 mm. Undo returned to the original clean input. This was an offline comparison against the same engine. Studio byte comparisons and physical evaluation remain separate.

## Build 268 Exclude objects from print

[Print projection](print_projection.blood) computes new automatic row offsets for the included instances and verifies their centers and up axes against the full layout. The linked mesh pool stays shared. Sectioning, supports, labels, adhesion, motion and archive metadata use only the printed instances. Preview translates the results back to document numbers. [Tests](print_projection_checks.blood) cover a nonfirst instance printed alone, removal of the tallest object, coverage and independent visibility.

[Storage tests](print_storage_checks.blood) check agreement between editable metadata and the XML build list. Project version 2 marks print exclusions. A separate run of Build 267 rejected a version 2 file. Projects without exclusions keep the original metadata format. A checkpoint with an excluded object in Undo or Redo still needs version 2.

[Case 44](validation/everyday218/README.md#exclude-a-linked-post) matched all six tested entries between checked archives from exclusion and explicit removal. Re-enabling the linked copy recovered the original program. The native, CLI and MCP paths agreed. This uses a same-engine control. The Studio byte checks remain independent.

On an eight-object project, excluding five objects preserved the three remaining centers and matched a separate CLI removal of the same five parts. The three printable rows measured 98, 79 and 66 layers at 0.16, 0.20 and 0.24 mm respectively. At 0.20 mm the three-object slice warned of an isolated wall on part 1, layer 49 (15.392 mm). Undo restored the original 79-layer program and its warning on part 8, layer 2 (37.232 mm). No physical print was attempted.

With four workers, local fixtures and installed X1C profiles, 1,377 uncached native tests passed in 66.93 s. The concurrent incremental release build took 8.832 s. All 44 workflow cases, 25 verifier tests and 31 offline kit checks passed. Shared-machine timings include contention.

## Build 269 Object locks and alignment

[Case 45](validation/everyday218/README.md#lock-a-linked-post) locks one linked post and reopens it. The lock changes the editable input identity. The checked program stays identical. The native app refused five edits without consuming a revision, then aligned two other parts against the reference. The CLI and MCP projects matched byte for byte. Explicit center coordinates yielded the same program. Undo restored the saved lock and both original centers.

[The edit guard](object_lock.blood) compares the affected plan before publication. Deleting an earlier row can change an object's index and offsets. The check uses source, absolute placement and protected properties. On these plates it compares at most 64 objects with 64 candidate placements. Editable projects use version 3 for locks. Workspace history counts toward the version requirement. A separate run of Build 268 rejected a locked project. The lock flag is omitted from printer metadata.

In a light Mac window, locking the fourth object on an eight-part assembly preserved the 44,638-move program. A live nudge failed without changing the revision. A live front alignment proposal with selection 2, 4, 5 held object 4. A simulated click applied it. The checked 79-layer program matched CLI replay at 44,578 moves. One Undo restored the locked input and a second restored the clean document. The isolated wall warning on part 8 remained. This is offline agreement, with no physical test.

The first full run caught a compact sidebar click regression. Moving the single-part control beside Select all restored the existing reset action test. With four workers, the repeat passed all 1,385 uncached native tests in 57.202 s. The concurrent incremental release build took 9.341 s. All 45 integrated cases, 25 verifier tests and 31 Mac kit checks passed. These timings include shared-machine contention.

## Build 270 Mirror preview

[The native draft](mirror_preview.blood) temporarily appends new sources while computing the ordinary mirror layout. It detaches them before returning to the event loop. Drawing borrows the original and provisional mesh pools. Apply transfers the validated sources and plan in one revision. An axis change discards the previous draft before building another. Preparation is synchronous. Responsiveness on large mesh selections remains unmeasured.

Run [the elbow exercise](validation/everyday218/README.md#mirror-one-linked-elbow) and the native tests filtered by `mirror preview`. The renderer checks raw pixel and depth buffers against the committed view. The first test version compared a desktop view with a view cube to a model-only buffer. The cube writes depth. The corrected comparisons include the cube on both desktop views and exclude it from both geometry views.

In a 1440 × 900 pt light window, select three mounts on an eight-object assembly. X would place parts 1 and 3 too close. The sidebar identified the conflict, kept the original and hid Apply. Changing to Y showed three new centers. Comparing with the original and cancelling left history empty. An MCP proposal for the same Y reflection produced identical targets. The window refused a second live edit. A simulated local click applied all three moves. The checked program matched CLI replay at 79 layers and 44,533 moves. Undo returned to the clean input. Cancelling a subsequent Z reflection retained Redo.

**Unresolved opening warning.** On the same local assembly, both Builds 269 and 270 produced the same program and two warnings. The existing isolated wall on part 8 remained. The Y reflection also put a bridge across part 6's opening on layer 11. The nominal path check reported 0.047 mm clear out of 4.195 mm. Isolating the reflected part at its new center reproduced this result. Reflecting it in place at its old center or reversing its reflection at the new center each left 4.195 mm clear. The cause remains open. These are offline path estimates. Keep this assembly out of physical trials pending investigation. The local models are outside the public corpus.

With four workers, the uncached repeat passed all 1,390 native tests in 56.498 s. The release build took 14.617 s during the first native run. All 45 integrated cases, 25 verifier tests and 31 Mac kit checks passed. These are local timings under variable load.

## Build 271 Skin and bridge partitions

The [sloped shelf](validation/everyday218/README.md#inspect-the-sloped-shelf) reproduces a placement-sensitive loss of the outer boundary when subtracting sparse infill from the fill region. The remaining clockwise hole had negative signed area. The next Boolean treated the hole as material to bridge. The old program closed the opening on layer 4. The new one leaves a nominal 3.994 mm through all five layers. The native review jumps to layer 4 and the tightest opening is on layer 2. CLI and MCP agree.

[Skin partitioning](skin_partition.blood) now checks ordinary X1C splits before bridge detection. Valid area splits keep the existing result. A failed split retries at 512 subdivisions per micron. Check the rounded result against the parent, removed region and area budget of 0.05 mm² plus 0.001% of parent area. For bridge remainders, a conservative sum of swept triangle areas can bound rounding directly when two almost coincident outlines make Boolean comparison fragile. The bridge stays fixed. For eligible ordinary SuperTack jobs the fallback can recompute the sparse core and skin together within the same budget. Check emitted straight fill strokes against the source on recovered ordinary layers. Unverified splits stop slicing. Equal-area mistakes can evade the first test. Centerline containment does not establish full bead coverage.

On the isolated local mount, layer 11 had 98.24927 mm² of fill and 56.9520845 mm² of core. The skin changed from −25.86986 to 41.2966085 mm², leaving 0.000577 mm² residual. An independent scan of positive-extrusion bridge and internal solid infill moves in the archive found 10 bridge and 28 solid lines within 2.86 mm of the bore axis before repair and zero afterward. Neither set contained arcs. The nearest such line moved from 0.224 to 2.868261 mm. The 15-layer nominal opening went from 0.047 to 4.195 mm. On the eight-part plate, Show focused part 6 on layer 11 and Undo restored the original input. The isolated wall on part 8 still needs review.

Comparing Builds 270 and 271 on 42 local files including repeated variants changed eight programs, all with recorded repairs. The held wedge stayed held. A separate four-plate belt workspace reopened byte-exactly against each newly generated program, with warnings on all four plates. On the first belt, five of nine repairs adjusted the core and the largest absolute residual among those five was 0.032323 mm². Review changed programs afresh. No physical trial or new Studio equivalence claim follows from this check.

Four workers on this Mac under concurrent load took 17.337 s for a frozen release build and 90.67 s for 1,396 uncached native tests. The v45 runner passed 46 cases, the offline verifier passed 25 tests and the Mac kit passed 31 checks. The private fixtures stay local. The public shelf, rounding and partition tests exercise the failure and rejection paths independently.

## Build 272 Inner perimeter recovery

[Reproduce the bevel plate](validation/everyday218/README.md#inspect-the-recovered-inner-wall) on the ordinary SuperTack profile. A shallow edge caused the second perimeter to lose its outside boundary on layer 2. Only the clockwise hole survived, with signed area −27.081616 mm². Build 271 reported a clear review. The archive contained four inner wall moves and no solid fill on that layer. Build 272 encloses 74.318654 mm² after subtracting the hole. The checked archive contains 11 inner wall moves and 90 solid fill moves. The same editable bytes produced 816 and 913 moves respectively. The new program SHA-256 is `452F190EC2C458035B8CBF50DADF1216C0918D047E98B96EB3C04C257B437DCE`.

[Classic wall stepping](classic_wall_step.blood) now retains the open-walk signal through inner offsets. For a negative remainder on the ordinary 0.4 mm SuperTack path, a single clockwise loop can serve as an exclusion witness. The retry uses 512 subdivisions per micron and checks the rounded region, ring orientations, absence of overlap with the surviving hole, clearance from the previous shell and clearance at full depth from the source. The permitted centerline shortfall is 0.007 mm. Unverified retries stop slicing. [Tests](inner_restore_checks.blood) include a false hole, ambiguous rings, inadequate clearance and unmodified adjacent cuts. The probe shares the same step. Positive fragments and closed but incomplete walks remain outside this detector.

The mirrored local assembly reproduced the error on part 8, layer 2. The original −18.122186 mm² became 60.9272055 mm². Counting positive XY extrusion moves for that object and layer in the two checked archives gave 17 outer wall moves in both, 3 then 69 inner wall moves and 0 then 73 internal solid fill moves. The longest isolated wall changed from 37.232 mm on part 8 to 16.749 mm on part 3 at layer 44. The two measured bore sections on part 8 retained their nominal 3.593 mm openings. Ten of 42 local file comparisons changed, all variants of this assembly. Each added 139 moves. First-layer contact and opening reports were unchanged. The wedge remained held. Review new programs separately. No hardware trial was performed.

The frozen release build took 4.629 s and 1,399 uncached native tests took 102.19 s with four workers during concurrent checks. All 47 v46 workflow cases, 25 offline verifier tests and 31 Mac kit checks passed. A native trial rotation matched the program after Apply and fresh replay. Undo restored the original input. These are local timings under variable load.

## Build 273 Horizontal bore tangencies

Reproduce the [horizontal bore fixture](validation/everyday218/README.md#inspect-the-horizontal-bore-tangent) with the ordinary X1C SuperTack profile. At Z 2.5 mm the bottom of the opening touches the cut. Two rings share a boundary. Material lies on both sides of that edge, so a winding test on just one side could misclassify half of the bracket as a hole. Across 16 cyclic orders of the intersecting triangles, Build 272 gave nine cuts at +72 mm², five at zero and two at −72 mm². All 16 now give +72 mm². The next cut is 69.6 mm² and the opening is visible. In checked archives from identical project bytes, positive XY extrusion endpoints on layer 13 went from 0 left and 29 right of X 128 mm to 22 on each side.

The directed mesh walk supplies the orientation when a multi-ring cut disagrees with the source triangle integral and material borders both sides of the suspect edge. The repaired area must agree with that independent integral within the grid allowance. The fine-facet path needs a single rounding after intersection. A second simplification shifted shallow edges on a belt at layer 118. A separate local ray check sampled 14 repaired cuts on the bracket, two frame variants and the belt. All 28,144 classified samples agreed, including 12,510 inside. The test excluded 4,348 ambiguous edge hits. Sampling and net area cannot rule out compensating local errors.

Of 42 local inputs, 14 changed program. All 14 passed replay, retained their opening and first-layer contact reports and had shorter isolated wall totals and maxima. The mirrored frame grew from 44,670 to 44,917 moves. On part 3, layer 43 the signed area changed from −0.0026005 to 104.5598795 mm². The longest isolated wall moved from 16.749 mm on part 3, layer 44 to 1.386 mm on part 2, layer 68. The belt grew from 317,975 to 334,419 moves. Its longest isolated wall still measures 36.858 mm. Skipped inner loops rose from three to nine with two outer loops still skipped. The wedge remained held. These are offline checks. Hardware performance remains untested.

The frozen release built in 3.835 s. All 1,403 uncached native tests passed in 122.42 s with four workers under variable load. All 48 v47 workflows, 25 verifier tests and 31 Mac kit checks passed. A native trial rotation matched the checked result after Apply. Undo restored the original input.

## Build 274 Partial outer walls

Reproduce the [faceted rails](validation/everyday218/README.md#inspect-the-faceted-rails) using case 49 of the v48 runner. The sloping edge on one rail contains a cluster of short facets. On layer 2 the offset walk broke and returned just the second rail. The first rail lost 12 mm of reach along X. The next layer had a 40.425 mm isolated wall. The checked program grew from 411 to 473 moves after recovery. Both the inner and outer walls now have five extrusion moves on one rail and four on the other. The longest isolated span is zero. The 0.15 mm first-layer setback remains.

The retry uses a 0.0015 mm maximum chord deviation on the original rings. It requires preserved ring count and orientation, a closed new offset, centerlines inside the source, minimum clearance within 0.007 mm of the nominal inset and continuous distance checks in both directions. The reach cap is 2.5 inset lengths plus 0.007 mm to allow acute corners. The older single-ring retry retains its tighter square-corner limit. A failed partial retry holds checked export. Each layer still needs a fill containment check.

On each of two local belt cuts, 74 rings touched along 72 shared spans. Canceling only exact opposite directions preserved every exterior edge and the original signed area. The second cut needed a new fill split. Repeated rounding between neighboring layers left a 0.077288 mm² discrepancy. Keeping the core on the fine grid until both children were computed reduced that to 0.002656 mm² on a 619.615906 mm² parent. When an exterior comparison opens at a rounded contact, the fine-grid spill and the absolute area swept by rounding must fit the same tolerance together. The layer 118 rounding bound was 0.046140 mm² against 0.056196 mm² total. Overlap and containment checks still apply.

One of 42 local programs changed. The belt went from 334,419 to 319,832 moves. The longest isolated wall fell from 36.858 mm to 0.879 mm. Total isolated length remained 450.530 mm. The six new skipped loops on layers 43 and 118 disappeared. Three inner and two outer skips on other layers remain. All four plates in the local workspace replayed with warnings. The wedge stayed held.

An independent offline sample compared the retained exterior edges to positive outer-wall moves in the two checked archives, applying the X1C Y offset of −2 mm. At spacing up to 0.1 mm, 559 of 45,547 layer 43 samples were more than 0.4 mm from a centerline before recovery and zero afterward. Layer 118 had zero of 43,644 in both archives. Arcs were sampled at up to 0.02 mm. This measures nominal proximity, with no guarantee of full bead coverage, adhesion or part strength. No hardware trial was performed.

The frozen release took 6.802 s. All 1,407 uncached native tests passed in 86.88 s with four workers under concurrent load. All 49 workflows, 25 verifier tests and 31 Mac kit checks passed. Live review, checked replay and the extracted archive program matched byte for byte by SHA-256.

## Build 275 Normal supports

Use [case 50](validation/everyday218/README.md#adjust-support-under-the-ledge) on a 0.20 mm X1C SuperTack plate. In the checked archives the ledge support moved from layer 159 to 158. Its nearest upper centerline moved from X 115.63 to 115.81 mm with 0.6 mm XY clearance. Increasing spacing gave 2.92 mm pitch and 2,528 support extrusions instead of 3,972. Centering every layer independently left 45.48 mm of support beyond the contact threshold. Explicit spacing now uses a shared grid through the wider first layer. The revised archive measured zero on that test, down from 250.14 mm on Auto. The 59.11 mm isolated overhang wall remains under review.

The flat ledge alone cannot establish that the angle changes paths. On [SupportRamp.obj](examples/SupportRamp.obj), a 45° underside grows 0.20 mm per layer. The 0.42 mm keepout originally erased the projection before enough material accumulated. For an explicit angle or XY gap, solid material stops a projection and the XY band excludes deposition at each height. Run the same export with `--support-angle 30` and `--support-angle 60`. Checked replay found zero and 45 support planes respectively. [Native tests](normal_support_checks.blood) also cover the 45° boundary, disabled supports, rounding at three heights and a shelf blocking a deeper projection.

On an eight-object local plate, the ledge settings changed support layers from 39 to 59 and support length past the contact threshold from 48.484 to 93.799 mm. Separate support regions remain unclassified. Review focused the revised gap on part 4, layer 45, deposition 292. Undo and a fresh check recovered the starting program. These observations give no physical evidence of adhesion, ease of removal or strength.

Blood’s numeric parser needed an explicit fallback for incomplete text. An invalid optional pattern in a draft caused 58 test refusals. The final uncached run passed all 1,416 native tests in 61.23 s with four workers. The frozen release took 4.906 s under variable load. All 50 v49 workflows, 25 verifier tests and 31 Mac kit checks passed. A draft of 0.41 mm showed three layers before Apply. Cancel retained the prior value. Live edits were refused during typing. CLI and MCP created identical editable ledge projects. One Undo reversed the four-setting live group and reproduced the Auto program. All 42 local comparison programs matched Build 274, including the held wedge.

## Build 276 Support starts in Preview

Repeat [case 51](validation/everyday218/README.md#inspect-the-support-start) with four workers. With the 15.5 mm floor, 9.779 mm of the support start on layer 11 was outside the 0.40 mm model threshold. The first such segment was move 2. Replace the four 15.5 mm X coordinates with 16 mm and repeat. All 102.660 mm were near model and Show selected the first move. Both projects retained their respective Build 275 program digests. Contact remains unknown.

The existing landing scan already has the prior model paths. Blood can retain one fixed-size result and one command ordinal before dropping the tessellated layer. The longest restart is selected independently of the 128-entry diagnostic list and the paired support score. A test places an arc on restart 129. A changed endpoint elsewhere on the same layer suppresses the move number. The local cross is kept out of the shared project report.

On the same eight-object plate as Build 275, Auto had two separate groups with 122.497 mm near model and 18.291 mm unexplained. The longest run started on part 8, layer 23, move 459. With 50°, 0.40 mm top gap, 0.60 mm XY distance and 2.50 mm spacing, one group remained. It had 90.950 mm near model and 0.246 mm unexplained. Show selected part 6, layer 44, move 185. Paired misses increased from 48.484 to 93.799 mm. All five edits were undone and replay reproduced the original program. These are different support paths. The two scores cannot determine which will print better.

A native check exposed two independent settings guards, one for live IDs and one that hid all Process destinations when any finding was unknown. Case 51 now checks the shortcut with the selected extrusion and history intact. In a four-worker run the frozen incremental release took 5.50 s, case 51 took 527 ms and 1,418 uncached native tests took 104.37 s with other checks running. All 51 workflow cases, 25 offline verifier tests and 31 kit checks passed. Across 42 local controls the program digests matched Build 275 and the wedge remained held. No physical trial.

## Build 277 Plate-only support

Run [case 52](validation/everyday218/README.md#restrict-support-to-the-build-plate) on a standard single-spool X1C 0.4 mm SuperTack job. The existing top-down planner supplies the requested support masks. The optional bottom-up pass starts at the printable first-layer inset and intersects the reachable area with each successive mask. Repeated inputs reuse the clipped result. A 0.46 mm strip beside a wider tower tests the change from 0.50 to 0.42 mm line width. A separate test checks a shelf beside a tower, a gap and a later attempted restart.

A first implementation rotated the first vertex of a completely unchanged ledge. This reversed the order of some hatch paths, added three estimated seconds and changed the program digest. Keeping the original mask when its difference from the reachable region is empty restored the exact ledge and 60° ramp programs. The ledge still has 250.14 mm of paired misses. Restricting the footprint cannot guarantee that each extrusion sits on one below.

With a 15.5 mm floor the short step lost all 19 support layers. A 10 mm floor under the same 16 mm roof retained 54.66 mm of support paths on the bed and all 29 support planes. The largest reduction was 60 mm² on layer 11. Across the 28 support pairs, missed length went from 55.70 mm to zero. The packaged program on each side was reopened for inspection. The native overlay uses a separate layer field so omitted footprints do not contribute to paths or extrusion counts.

On the local eight-part plate the toggle removed support from 39 distinct layers. The report counted 142 affected part-layer combinations and located the largest loss on part 2 at layer 51. A click and a combined AI edit gave the same input and program digests. One Undo after the click restored the unrestricted supported program. Nothing was sent to a printer.

With four workers the frozen incremental release took 3.436 s. All 1,427 uncached native tests passed in 57.708 s. The placement case took 1.272 s. All 52 workflow cases, 25 offline verifier tests and 31 kit checks passed. All 42 control program digests matched Build 276, including the held wedge. These timings measure the edit and verification runs on this Mac. Physical removal and support quality remain untested.

## Build 278 Top support interfaces

A conventional PLA ledge on SuperTack with a 0.4 mm nozzle provides an end-to-end check. Request two top layers and a 0.20 mm line gap. Below the underside on layer 161, layer 160 remains empty at the contact and layers 158 and 159 get 37 horizontal and 56 vertical passes. Closing the line gap reduces pitch from 0.62 to 0.42 mm and increases the interface path from 2,543.28 to 3,752.28 mm. Both programs retain 3,930 ordinary support moves. The package check counts both roles from emitted moves and verifies the interface count against the plan. Native Preview, CLI and MCP agreed on the program digest. Undo restored the original program.

The first implementation cut a narrow strip on an eight-part plate into 0.299 mm strokes. If no pass reaches a line width, trying the other axis now gives a 4.735 mm first pass and reduces interface moves from 130 to 46. The measured path length farther than 0.4 mm from support below increased from 58.57 to 65.38 mm. On the ledge, adding the spaced interface raised that measure from 250.14 to 899.83 mm. Crossing sparse support leaves stretches between contact points. These distances measure geometry only. Print quality, adhesion and removal remain untested. Top interfaces default to zero layers.

With four workers the incremental frozen release took 2.597 s. All 1,437 uncached native tests passed in 67.49 s. All 53 everyday cases passed, including the interface case in 1.880 s. The 42 comparisons with Build 277 preserved program digests or the prior hold with the feature off. These checks measure regression against our own slicer. Byte-exact Studio comparisons remain separate.

## Build 279 Support painting

[Case 54](validation/everyday218/README.md#keep-a-bore-clear) checks a bracket with two roofs at different heights. The automatic program has 190 support moves inside the bore and 966 under the ledge. Blocking the bore ceiling and enforcing only the ledge both remove those 190 moves while retaining the ledge's 9,325.62 mm of support. The two painted programs match byte for byte. The CLI and offline MCP agree on the editable archive. The native window restored the original program on Undo.

The first implementation yielded equal support areas but started the perimeter at a different vertex. The difference changed travel and time estimates. When a mark confirms an automatic roof, the planner now keeps its contour. After a blocker trims a roof, residual strips entirely consumed by the receiving layer's keepout no longer enter the union with another column. Applying that second rule to *all* roofs on a marked object changed an unrelated program even when the mark missed the support. Scoping it to trimmed transitions fixed the unintended change.

A local eight-part assembly provided both checks. Marking two inactive facets on part 7 preserved the program digest. Blocking 14 facets along an upper arc reduced support volume for that part from 38.928 to 19.469 mm³. The other seven support volumes were unchanged. Total top interface moves dropped from 46 to 44. The review still reports unknown. No physical tests establish whether the bore will bridge accurately, the surface finish is acceptable or the support can be removed.

The native tool uses the existing depth picker and fills across shared edges within one coplanar patch. It stores sorted, one-based triangle identifiers per instance. Editable version 4 binds those marks to the ordered source mesh. The overlay uses a forward index in the existing draw pass. The [tests](paint_continuity_checks.blood) cover mismatched geometry, archive round trips, history and shared copies. Per-request patch discovery still scans the selected shell. Brush latency on multi-million-triangle meshes remains unmeasured.

With four workers, the incremental frozen release took 10.676 s while other tests ran. All 1,448 uncached native tests passed in 62.65 s. All 54 everyday workflows passed, including the bracket in 1.145 s. The 25 offline tests and 31 kit checks passed. Across 42 comparisons with Build 278, unpainted program digests were unchanged and the wedge remained held. Studio comparisons remain separate.

## Build 280 Preview colors and layer timing

The X1C motion predictor carries the layer number on queued motion blocks so that delayed processing charges each block to its original layer. Waits contribute once. Startup and finishing time outside the layer markers are reported separately. Archive inspection replays the saved program with move progress disabled. It retains constant-size progress storage alongside the per-layer totals. The CLI, native view and live inspection use the same estimator. Their agreement checks bookkeeping and serialization. Elapsed printer time remains unmeasured.

On the [three-object plate](validation/everyday218/README.md#compare-preview-colors-and-layer-times), 400 layers at 0.20 mm totaled 4,869.562 s plus 460.510 s outside layers. The feature breakdown agreed within 0.00001 s. The 500-layer variant with a 0.20 mm first layer and 0.16 mm thereafter totaled 6,175.852 s including 460.512 s outside layers. Every layer estimate matched the independent archive read. Clicking the second chart bar in the 500-layer view selected layer 46 at 156.47 s. The longest layer was layer 1 at 375.72 s. The chart uses up to 16 spans and jumps to the maximum in each. No physical test resolved the isolated wall warning.

With four workers the incremental frozen release took 18.854 s. All 1,458 uncached tests, 55 everyday cases, 25 offline tests and 31 kit checks passed. The native Preview case took 0.682 s including process launch and temporary file I/O. All 42 comparisons with Build 279 retained their program digests and the wedge remained held. These comparisons are separate from the Studio reference suite.

## Build 281 Cooling and fan commands

The [X1C fan reader](fan_program.blood) shares the prediction pass. M106 and M107 update the commanded PWM. Only a positive extrusion along a path outside a wipe samples the pair. Startup, primes and final fan shutdown cannot substitute for deposited moves. Conditional commands invalidate the affected channel until an explicit reset. The table keeps one pair and a validity flag per layer, including for archive inspection. All 400 and 500 rows on the [mixed plates](validation/everyday218/README.md#compare-cooling-on-the-post) matched the live app, CLI and inspected archives. The live reply limit increased to 512 KiB to fit long jobs.

Use the linked mixed plate export at 0.16 mm. Repeat with the flags below. For each variant check the project, package the checked digest and read back the X1C archive. On layer 100 follow modal F through the fifth depositing XY move. The three variants keep the same fan commands. These estimates include other objects and machine time.

| CLI settings | Saved F in mm/min | Layer 100 in s | Whole job in s | Layers below target |
|---|---:|---:|---:|---:|
| `--cooling-seconds 8 --minimum-speed 20` | 1661 | 8.243 | 6175.852 | 0 |
| `--cooling-seconds 8 --minimum-speed 37.5` | 2250 | 6.214 | 5284.230 | 445 |
| `--cooling-seconds 0 --minimum-speed 20` | 11668.2 | 1.962 | 3379.648 | Disabled |

The planned slowdown uses the integer feed before final formatting. In the disabled case the planner reads 11668 mm/min and the writer retains the fractional nominal feed. Both display as 194.47 mm/s. The shortest timed layer at the higher floor was 432. The cooling calculation budgets path time and the separate motion estimator includes acceleration and waits. Neither measures temperature, fan RPM, part strength or surface quality. No printer test has resolved the layer 26 warning.

With four workers the incremental frozen release took 5.630 s. The uncached native suite passed 1,465 tests in 80.05 s while other checks ran. All 56 everyday cases passed in 67.29 s including the cooling case in 1.134 s. The 25 offline tests and 31 bundled kit checks passed. Across 42 paired projects program digests matched Build 280, including the held wedge. Studio byte comparisons remain separate.

## Build 282 Motion events

The [predictor](prediction.blood) already decodes the complete quantized X1C program. It now counts movement in the same pass. The native slice asks it to retain only non-deposit events, each with the number of deposits already emitted on that layer. An archive query keeps event records only for the requested layer and serializes at most 128 per page. Estimates keep counts. The native trace still grows with movement count and its peak memory on a full-height dense plate remains unmeasured.

Reproduce the [mixed plate checks](validation/everyday218/README.md#follow-the-nozzle-between-extrusions) with the pinned compiler and profiles. Check the saved archive with `--x1c-audit true --event-layer 100`. The native acceptance case independently classifies G0 through G3 rows, tracking modal feed and coordinates. It verifies every event on layer 100 against CLI, MCP and the running window. A separate command count on two larger local projects also agreed with archive inspection. Those inputs are private. Counts include scan primes between layer markers and exclude startup and shutdown.

| Project | Layers | Deposits | Travel | Retract | Wipe | Prime | Lift |
|---|---:|---:|---:|---:|---:|---:|---:|
| Mixed 0.20 | 400 | 22767 | 4981 | 2835 | 4131 | 2834 | 3234 |
| Mixed 0.16 | 500 | 26195 | 5950 | 3404 | 5022 | 3403 | 3903 |
| Local part | 899 | 210733 | 94610 | 64578 | 61401 | 64577 | 65476 |
| Local assembly | 79 | 45087 | 13480 | 7635 | 12248 | 7634 | 7713 |

The existing cursor clipping test removed a later object's paths. Indexing the full trace against that shorter view triggered a native bounds trap. The filter now marks the missing tail hidden. The original test passes unchanged. The [raster checks](event_draw_checks.blood) distinguish the real wipe departure from a straight connector and test projection of a rising arc. Hardware paths remain unobserved.

With four workers, the incremental frozen build took 4.691 s. All 1,474 uncached native tests passed in 69.39 s and all 57 everyday cases passed in 68.02 s, including the new case in 1.197 s. All 25 offline tests and 31 kit checks passed. Across 42 comparisons with Build 281, program digests stayed the same and the wedge remained held. Studio comparisons remain separate.

## Build 283 Preview picking

The [picker](preview_pick.blood) projects the active layer through the rendering camera. It shares the renderer’s chord count and helical interpolation. Reusing the original cursor addresses avoids a pick buffer and a second toolpath representation. The cost of a click scales with visible segments and trace filtering on that layer. [Seam navigation](seam_cursor.blood) walks the layer once with two candidate cursors. Neither operation changes the sliced program.

Run the [mixed plate exercise](validation/everyday218/README.md#pick-a-wall-and-step-through-seams). The 400-layer native case located move 2 again at canvas coordinates (424.0824, 540), visited seams at 5 and 1, then verified two refusals with hidden walls. The 500-layer window also picked a G3 lift with a 0.40 mm rise. The light-window tests cover cancellation, a changed revision, pan, orbit and Shift-arrow selection. Input was synthesized. Dense-layer click latency and human pointing accuracy remain unmeasured.

With Blood 0.0.28, four workers and local X1C profiles, a frozen incremental release build took 3.827 s. The uncached native suite passed 1,481 tests in 85.69 s. All 58 everyday cases passed in 69.82 s, including path picking in 0.746 s. These runs overlapped. All 25 offline tests and 31 temporary Mac bundle checks passed. The 42 program digests matched Build 282, including the wedge that still failed checks. No physical print was attempted.

## Build 284 Wall sequence and sparse infill

[Case 59](validation/everyday218/README.md#compare-wall-order-and-infill-direction) measures the saved printer motion, including wall order and the two grid families. Existing Job fields now flow through the [process editor](process_numbers.blood), [Changed](choice_changes.blood), [preset reader](process_recipes.blood), native live actions, CLI and MCP. Version 5 preset slots store both settings. A legacy slot without either value keeps the target plate’s choices when applied, including after another slot is rewritten.

A first implementation passed all 59 workflows, but reviewing the Post G-code revealed 282 bottom surface lines instead of 280 at 0°. The planner used a single direction check for both sparse diagonal routes and fitted solid rasters. [The fix](paths.blood) separates these paths. A [regression test](path_setting_checks.blood) now compares the first and last surface strokes, including their endpoints. Diagonal grid crossings and dependent bridge placement still require the matching infill direction.

With the Y-up Post, extract `Metadata/plate_1.gcode` from each checked package. On layer 1 take Bottom surface lines and on layer 80 take Top surface lines. Compare G1/G2/G3 lines containing an X or Y coordinate and an E word. All 280 bottom and 179 top lines matched exactly for inner-first at 45°, 0° and −30.5°. The whole programs had 6,642, 5,835 and 6,699 moves respectively. In the native window changing both settings to outer-first and 0° increased estimated use from 8.70 to 9.37 g and time from 1,374.71 to 1,381.58 s. These are model estimates. The simpler move count does not predict either cost on this example.

Blood 0.0.28 with four workers built the corrected frozen release incrementally in 6.183 s. All 1,488 uncached native tests passed in 70.42 s. The 59 everyday cases took 71.74 s, including 1.129 s for the new case. Runs overlapped. CLI alone passed 34 and skipped 25 window-only cases. Empty profiles returned exit 2 with all 59 unavailable. The offline suite passed 25 tests and the temporary signed Mac bundle passed 31 checks. The 42-project regression sample kept all Build 283 program digests, including the held wedge. Older jobs with custom angles can change as described above. Hardware was not exercised.

## Build 285 Native navigation, handoff and shell depth

The [guide](studio_guide.blood) reuses process search and sends existing window commands. Only the person at the computer can open the export and copy dialogs. A receipt binds copy verification to a saved and checked archive. [File tests](desktop_files_checks.blood) accepted the original archives and rejected each with one appended byte. [Guide tests](studio_guide_checks.blood) check keyboard entry, field selection, draft protection and confirmation. Layout checks use 1120 and 1440 pt widths, with a 1280 pt toolbar case as well. An initial toolbar test used a fixed array for arguments. Blood required an explicit growable vector before adding a flag.

In the light 1440 × 900 pt Mac window, typing “support” showed available fields, partial painting and missing tree supports. Show revealed Top Z distance without touching the plate. Preview retained layer 74 and the identical Post program through a Device visit. Canceling export wrote nothing. The Studio layout reference was limited by the first-run wizard. Bambu Connect import, actual removable media, firmware recognition and printer behavior remain untested.

[Shell resolution](shell_depth.blood) keeps edited counts separate from millimeter minima. New nonzero values require editable metadata v5. Zero preserves legacy bytes. Presets use v6. [Case 60](validation/everyday218/README.md#compare-shell-thickness) measures actual extrusion intervals. For the 0.20 mm Y-up Post, 1.21 and 0.81 mm minima changed the count from 6,642 moves to 7,822 and the estimate by 69.5 seconds and 0.93 g. Three undos after selecting 0.16 mm restored the original program.

To test a raised bottom, export the supported Z-up ledge at 0.16 mm with both motion limits on and SuperTack. Compare five bottom layers, three with a 0.81 mm minimum, and six. Count G1, G2 and G3 with X or Y and positive E in the saved program. The first two have 18 sparse moves on layer 6. The last two have 210 internal solid moves on layer 206. All three have 37 sparse moves on layer 207 and retain an isolated-wall warning.

Blood 0.0.28 with four workers built the integrated frozen release in 14.23 s. The final uncached native run passed 1,501 tests in 58.36 s. All 60 everyday cases passed in 69.99 s, including 1.145 s for case 60. The CLI run passed 35 with 25 native cases skipped. An empty profile directory reported 60 unavailable and exit 2. The offline suite passed 25 tests and a temporary signed bundle passed 31 checks. The 42-case replay against Build 284 showed no changed program results. One wedge remained held. These are local wall times, with some runs overlapping.

## Build 286 Read back the printer handoff

[Device](device_file.blood) reads a selected sliced file on a Blood worker. The result contains the actual decoded small image, archive and program identities and local comparison data. The worker never receives the document. The owner joins it on completion or shutdown. Dismissing the file removes the result immediately, while a pending read may run to completion. A new request waits for that worker and cannot receive its old result.

The [archive reader](handoff.blood) reconciles 3MF links, plate records, slice information, slot mapping, displayed estimates, G-code and two thumbnail decodes. The full-file digest remains a separate comparison. The saved diagnostic record uses a digest for the ordered object metadata and omits object names. The live document remains editable when a previous inspection is dismissed.

Two integration failures helped define the contract. The tapered part emits 39 of 40 scheduled layers. The layer range in the archive refers to emitted layers. Using the scheduled count masked the existing narrow-tip finding, so the check now distinguishes actual and scheduled counts and keeps the hold. Another test caught a source name in the report. The archive rows are now compared internally before hashing. XML token attributes already decode entities. Comparing against escaped text rejected names containing an ampersand or angle brackets.

With Blood 0.0.28 and four workers, a frozen incremental build took 5.49 s. The final uncached native suite passed 1,508 tests in 71.77 s. All 60 everyday cases passed in 69.97 s. Runs overlapped. The CLI lane passed 35 and skipped 25 native workflows. Missing profiles returned exit 2 with all 60 unavailable. A separate 42-case replay preserved program digests and kept the wedge held. The offline suite passed 25 tests and the temporary signed Mac bundle passed 31 checks.

[Studio comparison and reproduction](validation/handoff286/README.md) cover the Y-up Post across three settings-matched captures. The CLI could read the geometry in both archives. There is no physical or network qualification. The native Device layout was checked using headless light scenes and a simulated file picker at both window sizes. A live development document changed during the manual check and the guarded batch refused before any edit. No live screenshot qualifies the new panel.

## Build 287 Select settings from a portable process preset

The native comparison, live inspection, CLI and eight offline MCP tools share one typed preset. The decoder checks original JSON keys before normalizing values. A preset cannot choose a model, change the destination, supply a script or install a printer profile. [Replay two jobs](validation/presets287/README.md).

With Blood 0.0.28 and four workers, a frozen release build in a fresh source checkout took 20.25 s with cached packages. The uncached native test verdicts took 100.44 s for 1,520 passes. The native everyday runner completed 60/60 in 73.06 s. These runs overlapped and include contention. They do not measure a speedup. The offline kit passed 25 tests and 31 checks on the locally signed bundle. The comparison with Build 286 found zero G-code digest changes in 42 inputs. Both versions held the same narrow wedge.

A light Blood scene exercised scrolling, per-setting selection and the resulting edit at widths of 1120 and 1440 points. The file tests used the in-memory desktop host with real disk I/O. They covered a canceled filename correction, a Unicode name, changed input after review, stale commands, Pause and Undo. Real Finder panels and manual visual acceptance remain open. No new Studio byte match or printer test is claimed.

## Build 288 Gyroid through the ordinary slicing pipeline

The [two-plate exercise](validation/gyroid288/README.md) reopens both projects, checks the saved program and verifies the real sparse moves around all three rail bores. An agent edit and Undo reproduced the original Grid program and preview. The upper density range exposes a cost in segment count. This build emits Gyroid as linear chords. The signed Mac app uses the same engine.

Each benchmark used four Blood workers, a warmup and seven measured package runs. Times are specific to this Mac. Each row reproduced 7/7 programs and 7/7 archives from the warmup.

| Part | Pattern | Deposits | G-code bytes | Archive bytes | Median ms | P95 ms |
|---|---|---:|---:|---:|---:|---:|
| Post | Grid | 6,642 | 277,815 | 42,267 | 5.98 | 6.34 |
| Post | Gyroid | 104,108 | 3,530,115 | 721,796 | 49.30 | 49.82 |
| Rail | Grid | 4,364 | 444,767 | 75,450 | 12.48 | 12.62 |
| Rail | Gyroid | 31,197 | 1,349,797 | 291,440 | 24.19 | 24.29 |

At 75% the rail reached 413,778 deposits. Before compacting the paths, require a bound on deviation from the underlying curve and independent validation of the emitted arc extrema against the clipped region and bore clearances. Studio uses arcs in the sparse region. Its three rail captures also changed ordering in the first layer, an independent source of comparison failures.

The incremental frozen release build took 3.09 s. All 1,532 native tests passed in 93.60 s and the 60 native everyday workflows passed in 72.86 s. The two suites overlapped with other work. The offline kit passed 25 tests and 31 bundle checks. Compared with Build 287, the 42 existing program digests were unchanged and the narrow wedge stayed held. Tests of the picker used light headless scenes at widths 1120 and 1440 and the actual renderer. Manual usability and printer behavior remain unverified.

## Build 289 Gyroid arc fitting

[Reproduce these measurements](validation/gyroid289/README.md) using Blood 0.0.28 and four workers on Apple Silicon. Seven runs of each variant gave identical machine programs and archives within that variant. The 0.012 mm comparison uses the same tolerance and wall settings for both variants. The fine variant reduces the shared tolerance to 0.006 mm.

| Part | Gyroid | Median ms | p95 ms | G-code bytes | Predicted seconds |
|---|---|---:|---:|---:|---:|
| Rail | Straight | 25.13 | 25.32 | 1,349,797 | 1,188 |
| Rail | 0.012 mm | 19.92 | 20.12 | 726,213 | 1,161 |
| Rail | 0.006 mm | 22.38 | 22.57 | 992,368 | 1,169 |
| Post | Straight | 52.16 | 58.21 | 3,530,115 | 1,601 |
| Post | 0.012 mm | 34.12 | 40.63 | 1,530,818 | 1,510 |
| Post | 0.006 mm | 44.02 | 48.26 | 2,321,736 | 1,542 |

The fitter adds a search over at most twelve chords at a time. On both parts, the whole benchmark ran faster with fewer emitted moves. These short samples include concurrent development activity. They do not isolate the cost of fitting, establish sustained throughput, or measure physical print time.

A compatibility regression surfaced during integration. The first motion audit serialized a new count whenever sparse arcs were present. The existing Starter Grid job already had 257 of them. Its G-code stayed exact while the ZIP changed. Restricting the sidecar field to jobs with fitted Gyroid restored the complete Starter archive. The readback still counts arcs in older files. Keep both archive and program checks in the development loop.

The final incremental release compile took 9.74 s. The native test suite covered 1,541 cases, including a headless selection check at 1120 × 720 and 1440 × 900. The offline kit passed 25 tests and 31 signed-bundle checks. Across 42 earlier cases the program digests stayed unchanged and the wedge remained held. [Studio comparisons](validation/gyroid289/README.md) and physical qualification remain open.

## Build 290 commanded speed inspection

[Reproduction and input files](validation/everyday218/README.md#inspect-commanded-speeds) use the public ledge and thin rib on a common 180-layer plate. The native program tracks the first peak of each class during the existing modal G-code replay. The inspection reads ten fixed records regardless of plate length. Preview uses layer-local deposit numbers or a travel event to select a path. Startup and shutdown commands are outside this measurement.

| Four workers, seven release runs | Deposits | Median ms | p95 ms | G-code bytes | Archive bytes | Model estimate including startup, s |
|---|---:|---:|---:|---:|---:|---:|
| Default speeds | 10,567 | 9.07 | 9.35 | 946,357 | 74,897 | 2,556 |
| Five adjusted speeds | 10,565 | 9.06 | 9.42 | 916,006 | 72,827 | 3,192 |

All seven programs and archives within each variant matched. The timing difference is too small to interpret. Changing only outer wall speed accounted for the two-deposit difference. The slicer grades speeds near overhangs and can split a wall run. Single-setting checks also confirmed that Auto interface inherits an adjusted base speed, while setting only the interface target leaves the base peak unchanged. Applying the portable preset produced the same editable bytes as direct settings through CLI and MCP.

Changing travel speed alone from 500 to 180 mm/s increased predicted duration from 2,329 to 2,352 s with cooling slowdown disabled. With the usual eight-second minimum it decreased from 2,556 to 2,514 s. The cooling calculation budgets travel before slowing deposits. The final estimate also accounts for acceleration. Repeat with `--travel-speed` set to 500, 350, 180, 100, 50 and 10 and `--cooling-seconds` set to 0 and 8 on the control. All twelve retained 10,567 deposits and approximately 15.62 g of material. This does not establish real printer timing.

The incremental frozen release build took 5.12 s. All 1,552 native tests passed in 127.28 s, overlapping the 61 workflow cases that passed in 72.45 s. The signed local bundle passed 31 checks and the offline harness passed 25 tests. The CLI-only run passed 36 and skipped the 25 window-only cases. Without profiles all 61 reported unavailable. Replacing the rail in a temporary copy with a malformed mesh caused the expected two failures with no archive digests. The earlier 42 program hashes remained unchanged and the wedge stayed held.

## Build 291 Studio process review

The [Studio diagnostics case](validation/everyday218/README.md#check-studio-import-diagnostics) checks a five-wall import against a manual edit. Both paths produced the same editable bytes. Reopening reproduced a 30-layer program with 4,079 moves, compared with 3,701 moves at two walls. A separate two-plate example used the same geometry with a 0.16 mm setting. Height alone gave 37 layers and 4,029 moves. Taking both values gave 37 layers and 4,789 moves. All four programs replayed exactly. None establishes equivalence to Studio's toolpaths.

Three local Studio archives exposed all 23 recognized keys. The largest individual geometry entry occupied 121,173,524 bytes, above the ZIP reader’s default 64 MiB. [The importer](import.blood) now allows Studio model XML up to the scanner limit of 128,000,000 bytes. The 128 MiB total, ordinary project limits and 2 MiB project settings read limit remain in place. [Boundary tests](studio_adoption_checks.blood) cover the ceiling, other entries and non-Studio files.

For the private 23,675,238-byte input with 1,417,566 source triangles, run `/usr/bin/time -l build/engineering-slicer studio-parts "$source" > listing.json` seven times on the release build. Each run reported 0.20 s elapsed to two decimal places. Peak resident memory reached 367,640,576 bytes. This measures listing, including process launch and JSON output. Geometry conversion is separate. Arrange converted three instances where the unmodified layout exceeded margins. On another source the second plate had the same missing tip at layer 97 with and without the selected shell minimum. Private files stay outside the repository.

With four workers the incremental release build took 5.07 s. All 1,563 native tests passed in 75.93 s, overlapping 61 workflow cases in 73.32 s. The signed bundle passed 31 checks and the offline harness passed 25 tests. CLI-only passed 36 and skipped 25 native cases. Missing profiles marked 61 unavailable. A damaged example caused two expected failures. All 42 comparison projects kept their Build 290 program hashes, including an existing held wedge. Physical validation and human feedback on the new controls remain open.

## Build 292 terminal strips and wall clearance

[Detect thin tips](README.md#check-a-missing-tip-without-rotating-the-part) is opt-in. The public wedge stays held at layer 39 by default. A 0.299 mm line at Z 8.0 mm covers a nominal 99.26% of the missing cut, with a 0.063 mm maximum gap. A second fixture with a taller post retains all 400 layers while recovering the wedge at deposit 22 on layer 40. [Independent motion checks](thin_tip_audit.blood) follow the emitted object order, coordinates, width, feature, relative extrusion and speed. [Negative cases](thin_tip_audit_checks.blood) include tampered moves. The release CLI and offline MCP agreed on editable project bytes. Checked packaging and archive readback passed for the wedge, mixed heights and a two-part plate.

On plate two of a local Studio assembly, the prior 97-layer result omitted two terminal strips and held 29 compound outlines. [The new boundary retry](wall_sweep.blood) runs after existing repair fails on an ordinary X1C plate with both motion limits enabled. The path subtracts rounded edge sweeps on a 1/512 micron grid, preserves winding through rounding and checks at least 0.203 mm clearance on the resulting 0.21 mm inset and linear outer deposits. The first version issued 88,216 deposits and discarded 1,077 inner loops. Using the existing trail simplifier at 0.004 mm, with closure, area and clearance checks and an unsimplified fallback, reduced those counts to 47,581 and 272. This remains above the held baseline of 38,609 and 91. Simplification can change subsequent inner offsets. Check discarded loops independently.

With this repair alone the plate still stops at 97 layers. Enabling thin tips adds two deposits at Z 19.6 mm, covering a nominal 3.322 of 3.675 mm², at least 90.06% on each strip. Largest gap 0.495 mm. Both workspace plates replay with warnings. The first plate retains the prior program. The second still reports 272 skipped inner loops, a 23.756 mm unsupported wall span and a 2.125 mm shortfall on −Y. No print, dimensional or strength claim follows from this result.

For repeatability, export the [test wedge](validation/everyday218/README.md) with thin tips, then run `BLOOD_THREADS=4 build/engineering-slicer benchmark "$project" --plate supertack --runs 7`. Release medians and nearest-rank P95 after warmup were 5.81 and 5.95 ms for the wedge, 144.96 and 148.37 ms for the private pair. All seven programs and archives per project matched. The two models exercise different path and layer counts. Timings exclude opening a window and printer communication.

The incremental four-job build took 4.56 s. Native tests passed 1,574/1,574 in 76.54 s overlapping 61/61 workflows in 73.50 s. A first integration run caught the new Quality row displacing Wall order at 1120 × 720. Moving the row down preserved the existing click test. The offline harness passed 25 tests and the signed Mac app passed 31 checks. All 42 previous comparison programs retained their digests, including a held wedge. CLI-only passed 36 and skipped 25, absent profiles reported 61 unavailable, and a broken rail isolated two failures.

## Build 293 per-object time and PLA

[Time & PLA](README.md#estimate-time-and-pla-by-object) attributes the existing X1C prediction to labeled objects and a shared machine row. Each queued block retains a stable object index, even across a layer boundary or a partial lookahead flush. The schedule records positive deposited E from straight and curved paths using the same float32 section products as the original estimate. Standalone primes and wipes add no mass. The [accounting code](plate_usage.blood) sorts labels after the queue drains, validates against planned labels and restores editing indices for excluded rows. Unlabeled model deposits, inconsistent totals, extra labels or missing objects withhold the breakdown. No additional toolpath pass is required. The optional window price does not enter the project or machine program.

The public 400-layer mixed example totaled 5,330.07 s and 23.0791 g. The model intervals used 743.21, 3,087.67 and 990.46 s including travel, with 508.73 s shared. [The acceptance reader](validation/everyday218/usage.blood) independently summed 5,123, 9,791 and 7,853 tagged deposits from the archive. At an illustrative 27.50 per kg, material cost was 0.634674 before rounding. The CLI, MCP, native window and reopened file agreed on the usage rows. The 60- and 98-layer private workspace estimates retained both program hashes. Across 42 comparisons to Build 292, 153 objects accounted for 2,098,530 deposits, including the held mixed-height wedge. All 42 program hashes matched.

Use `BLOOD_THREADS=4 build/engineering-slicer benchmark "$project" --plate supertack --runs 9` on the same editable file in Build 292, 293, 293, 292 order. Each invocation warms up once. Pooled medians from 18 measured runs per build on a 22,071-move plate were 31.75 and 31.91 ms, with nearest-rank P95 of 32.96 and 32.24 ms. The 47,581-move pair took 141.65 and 141.82 ms, with P95 of 144.97 and 142.97 ms. All measured programs and archives matched the corresponding warmup and both builds had the same hashes. Sub-millisecond median changes on these inputs are too small for a general performance conclusion.

The incremental release build took 4.57 s. All 1,580 native tests passed in 111.27 s with overlapping checks. The 61 everyday cases passed in 74.33 s. A focused repeat added native typing of the decimal price at 1120 × 720 and 1440 × 900. The signed bundle passed 31 checks and the harness passed 25 tests. CLI-only passed 36 with 25 native skips. Missing profiles yielded 61 unavailable cases and the invalid rail caused only the expected two failures. Actual X1C times, unmeasured waste and physical spool usage remain unverified.

## Build 294 native file selection

[Open Recent and Paste from Finder](README.md#open-recent-files-and-paste-from-finder) run in the same Blood window. The pinned macOS host exposes clipboard file URLs but does not deliver file-drop events. The picker holds live edits, keeps the selected paths local and uses the existing background worker. The app remembers a source after a successful document change. Selecting a path, canceling an import or merely reading a Studio archive index leaves the list alone. A failed list write cannot reverse a successful project save.

Run `blood test --engine native --frozen -k 'recent files'` and repeat with `-k 'Finder files'`. The tests cover Unicode paths, stale entries, lock contention, symlinks, damaged data, undo, workspace restore, selection review and dirty replacement. The first layout test set Preview without generating layers and hit a bounds check. The corrected test slices the two-plate fixture's active plate before checking controls at widths 1120, 1250, 1390 and 1440. Headless scenes and the memory clipboard exercise the controls. The [native runner](validation/everyday218/native.blood) separately checks startup recording in temporary Mac homes. A manual Finder paste and drag and drop remain unverified.

Repeat the previous benchmark on the same 400-layer mixed plate and 98-layer pair in Build 293, 294, 294, 293 order. Each build contributed 18 timed runs per example. Mixed medians were 33.27 and 33.64 ms, pair medians 145.12 and 144.53 ms. The full test run overlapped these measurements. All 72 programs and archives matched their warmups and each example retained the same hashes across builds. These measurements check engine stability and do not measure clipboard latency.

The release build took 20.08 s. The final uncached four-worker native run passed 1,591 tests in 62.16 s. The 61 everyday cases passed in 73.77 s. The ad hoc signed bundle passed 31 offline checks and all 25 offline harness tests passed. Across 42 saved projects, the programs matched Build 293, including the unchanged hold on the default wedge. No printer connection or print was attempted.

## Build 295 empty plate and headless workflow checks

A blank document has no mesh pool, items, selection, toolpath or export permission. A separate plan supplies the bed extent for orbit and zoom. An explicit new project advances the document target and keeps Pause in effect. Empty setup steps are temporary. [Headless tests](empty_plate_checks.blood) cover two viewport sizes, five process tabs, plate and color choices, Finder add, sample replacement, failed and canceled imports, recovery readback, undo after saving and rejection of stale actions. The first Add publishes all the parts in one edit. Multi-plate storage and recovery keep only occupied revisions.

[Case 62](validation/everyday218/blank.blood) starts with no input file. It sets motion limits and four walls, adds the rail and Post, undoes to the configured empty bed and redoes both models. The configured and restored input hashes match. So do the two occupied hashes. The checked 400-layer program with 17,459 moves and the ordered review match a separately exported CLI project.

Use `BLOOD_THREADS=4 build/everyday-acceptance --headless "$PWD/build/engineering-slicer"` from the repository root. Each live child uses a separate temporary home, a Blood scene with no window handle and a memory desktop. The runner checks the socket owner PID and the headless flag. It still exercises viewport rendering, document changes, live commands, job polling and recovery. It skips Cocoa event delivery and presentation. There is no fallback to opening a desktop window. A direct headless launch without the test home marker exited 2. Manual input, accessibility, compositor latency and actual Finder interaction are outside this evidence.

All 62 headless workflow cases passed in 62.24 s, including 0.557 s for Case 62. The CLI-only run passed 36 and skipped 26. With the profiles absent all 62 were unavailable. With a damaged rail the CLI run failed the two dependent cases. The uncached test run passed 1,595 tests in 119.65 s under overlapping load. All 25 offline harness tests and 31 bundle checks passed. The 42 archived programs matched Build 294 including the held wedge. No X1C connection or physical print was attempted.

Repeat the Build 294 benchmark on the mixed plate and pair in 294, 295, 295, 294 order. Each build contributed 18 timed runs per plate. Mixed medians were 33.87 and 33.97 ms. Pair medians were 146.42 and 145.24 ms, with P95 of 157.79 and 176.01 ms. All measured programs and archives matched their warmups. The overlapping test load makes these observations unsuitable for claiming a speedup.

## Build 296 reconnecting an original mesh

[Relink source](mesh_relink.blood) compares one unplaced asset against the decoded file in the import worker. The snapshot copies just that mesh, skipping other geometry, toolpaths and history. Comparing ordered vertices avoids accepting an edit inside unchanged bounds or a difference smaller than the archive grid. Equality permits either sign of zero. The worker returns the hash of the bytes it actually decoded. Publishing only the link leaves the content revision and slice identity intact. Large files still incur a mesh copy, decode and linear comparison. No interactive latency claim follows from this test.

The [six relink tests](relink_checks.blood) use memory file dialogs and headless scenes. The reopened rail retained both copies, overrides, layers and redo. The missing STL regained its link with byte-identical cached paths. Independent copies, rejected files, cancellation during import, selection changes and a changed CAD export after relinking were also exercised. Search for “relink” in the feature guide is covered separately. The native macOS picker and physical printer were not exercised.

Run the Build 295 headless command and `BLOOD_THREADS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --timeout 360` with the local fixtures. All 62 workflows passed in 61.82 s and 1,601 tests passed in 66.11 s. CLI alone passed 36 and skipped 26. Removing access to the profiles made all 62 unavailable. Corrupting a temporary rail caused both dependent CLI cases to fail. All 25 offline harness tests and 31 signed bundle checks passed. All 42 saved program hashes matched Build 295. The default wedge still holds checked export because its narrow tip cannot fit a wall.

Repeat the mixed plate and pair benchmark in 295, 296, 296, 295 order with nine runs per invocation. Mixed medians were 33.56 and 33.51 ms. Pair medians were 145.32 and 144.64 ms. The pair P95 rose from 147.62 to 152.83 ms. All 72 programs and archives matched their warmups. Concurrent tests and only 18 observations per build and example limit interpretation.

## Build 297 camera framing and scroll direction

[Fit selection](navigation.blood) takes the union of the selected placement boxes once. The camera keeps the center and span in millimeters and projects that box again as the user orbits. This costs one pass over the selected placements and no mesh traversal. The box can include empty space around irregular shapes. It remains fixed until the user reframes or resets the view.

The previous wheel path rounded every delta to an integer, losing small trackpad events. The toolbar also capped zoom at 5× even when a wheel had already reached 8×. [Navigation tests](navigation_checks.blood) reverse a 0.125 point delta, check the cursor position and exercise the buttons above 5×. Headless scenes at 1120, 1440 and 1920 points wide route input through the displayed model and toolbar. Actual mouse feel, Mac hardware scroll direction and trackpad momentum remain unverified.

Run `blood test --engine native --frozen -k navigation` and the [headless workflow runner](validation/everyday218/README.md). All 11 filtered tests and 62 workflows passed. The live selection in case 44 measured 72 × 20 × 6 mm centered at (128, 108, 3) mm. Case 58 retained move 2 on layer 100, its inner wall details and the checked program. The headless run took 64.50 s. The full four-worker uncached suite passed 1,607 tests in 134.73 s under concurrent load. CLI alone passed 36 with 26 skipped. Missing profiles left all cases unavailable and a damaged rail failed the two dependent CLI cases. The signed bundle passed 31 offline checks and the offline harness passed 25 tests.

All 42 saved program hashes matched Build 296, including the held wedge. Repeat the 400-layer mixed plate and 98-layer pair benchmark in 296, 297, 297, 296 order, nine runs per invocation. Mixed medians were 33.18 and 33.19 ms. Pair medians were 144.27 and 144.42 ms. All 72 programs and archives matched their warmups. These are slicing timings under load. They do not measure interactive rendering latency. No printer was connected.

## Build 298 selection copies and deletion

[Selection edits](selection_copies.blood) reuse the [plate transfer](transfer_geometry.blood) offset sweep and final layout checks. Cloning on one plate shares the original mesh indices. It appends the selected instances in anchor order and searches a common translation. The search uses a rectangle per moving and stationary pair. It can miss placements around concave parts. Recomputing automatic origins before publication keeps existing objects in place even when the automatic layout changes after a deletion.

Run `blood test --engine native --frozen -k 'assembly edits'` and [case 63](validation/everyday218/README.md#clone-and-delete-a-linked-selection). Five tests passed, including a full bed, the 64-object cap, redo preservation, locked and excluded parts, independent meshes, recovery, keyboard and sidebar input. An initial full-bed test tried stretching an 8 mm feature to 145 mm, which the 10× limit correctly refused before placement. The final fixture starts from a 16 mm post.

The headless case copied Bridge and Locator together by (−14, −12) mm. CLI and MCP produced identical editable files for copying and deletion. The five-part program starts with digest `20AA62A8C69B`. Deleting both copies restored the three-part program `67A2E07D66FC`. Undo restored the five-part slicing input in one step and the live check reproduced the CLI program. The case took 0.635 s including project and program checks.

All 63 headless cases passed in 67.17 s. CLI alone passed 37 and skipped 26. Unavailable profiles left all 63 unavailable. A damaged temporary rail failed two CLI cases. The uncached four-worker suite passed 1,612 tests in 113.63 s under concurrent load. The offline harness passed 25 tests and the signed bundle passed 31 checks. All 42 saved program hashes matched Build 297, including the existing export hold on the wedge.

Repeat the mixed plate and pair benchmark in 297, 298, 298, 297 order with nine runs per invocation. Mixed medians were 33.75 and 33.62 ms, pair medians 144.79 and 145.20 ms. Pair P95 rose from 146.65 to 156.55 ms under overlapping load. All 72 timed programs and archives matched their warmups. No visible windows, physical input devices or printer operations were used.

## Build 299 · Nesting without shifting originals

On the [160 mm elbow](examples/NestingElbow.obj), Build 298 refused both clone commands. Build 299 keeps rectangular placements when available. For eligible plates it then tries [common XY offsets](rigid_nesting.blood) from bed, cutter and mesh edges. Each axis has at most 80 candidates. Samples propose offsets only. Each overlapping pair needs a full projected gap check, including fine faces. The shared search budget allows 8,192 candidates, four million face charges and twelve million visits. Refusal can mean the search missed a fit. Auto brim still needs a slice.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'rigid nest'`. All four tests passed in 11.29 s, covering exact 2 mm separation, an obstruction, a two-member copy, locked-in-place originals, recovery, transfers, invalid settings and budget exhaustion. The first test helper needed an explicit Vec type for a growable argument list and a borrowed argument at the parser.

[Case 64](validation/everyday218/README.md#nest-a-linked-copy) took 0.658 s. The copy moved by (34, 34) mm. Both clone commands and MCP agreed on editable bytes. The headless live session reported one projected pair and restored the same checked program after undo and redo. The 15-layer result contains 18,228 deposits with program digest starting `76D70795895D`.

With Blood 0.0.28 and four workers the release build took 8.71 s and the uncached suite passed 1,616 tests in 95.29 s under concurrent load. All 64 headless cases passed in 67.96 s. CLI alone passed 38 and skipped 26. Missing profiles left 64 unavailable. A broken scratch rail failed two cases with no archive digest. The offline validator passed 25 tests and the signed bundle passed 31 checks. All 42 saved program hashes matched Build 298, including the held wedge.

Repeat the mixed 400-layer and paired 98-layer benchmark with nine runs per invocation in 298, 299, 299, 298 order. Median time went from 32.33 to 32.49 ms for the mixed plate and 141.42 to 141.40 ms for the pair. Pair P95 went from 142.20 to 144.95 ms. All 72 timed programs and archives matched their warmups. These timings cover slicing saved plates. They do not measure interactive placement latency. No visible app or printer was used.

## Build 300 · Reviewing a retained edit

[History details](history_detail.blood) compare adjacent retained revisions on demand. This keeps the regular live timeline and checkpoint format unchanged. With fixed axes, cached bounds and the shared row planner yield absolute bed centers without rescanning mesh faces. Automatic orientation falls back to stored offsets. Equal-size layouts compare row numbers. Different-size layouts get two inventories. Stable per-instance identity across removal and insertion is still open.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'history detail'`. Four tests passed in 4.80 s, including two redo entries through checkpoint recovery, a discarded branch, an evicted predecessor, automatic orientation, row deletion and pagination in a 1120 × 720 pt light scene. The headless click harness initially read a cached tree. It now invalidates the scene after command dispatch as the desktop event loop does.

The first integrated run passed 63 of 64. The additional MCP check stopped before connection because the test assumed a visible directory prefix. Blood creates a hidden temporary home on this Mac. Reproducing the case in isolation exposed that naming difference. After matching the actual private prefix, the read-only MCP call returned the same seven fields as the isolated live socket. A stale read after undo was refused.

With Blood 0.0.28 and four workers the cached release build took 8.41 s and the uncached suite passed 1,620 tests in 115.62 s under concurrent load. The offline validator passed 25 tests and the signed bundle passed 31 checks. All 42 saved program hashes matched Build 299, including the held wedge.

Run nine repetitions per invocation in 299, 300, 300, 299 order on the mixed 400-layer and paired 98-layer projects. Median slicing time went from 33.37 to 33.60 ms and 144.24 to 144.92 ms respectively. P95 went from 35.64 to 38.45 ms and 153.66 to 154.43 ms under overlapping load. All 72 timed programs and archives matched their warmups. These timings do not measure History rendering. No visible app or printer was used.

The corrected [v65 runner](validation/everyday218/README.md) passed all 64 headless workflows in 68.98 s. The atomic comparison took 1.073 s including the collision check and program replays. The program digest changed from `4E3DC362E69D` to `9D336A9F5D43` and returned to `4E3DC362E69D` after undo, with all 32 bytes matching. CLI alone passed 38 and skipped 26. Empty profiles left 64 unavailable. A private scratch copy with a broken rail failed the two expected cases without archive digests.

## Build 301 · Restoring an interrupted two-plate edit

Run the [recovery test](validation/everyday218/README.md#interrupt-a-slice-and-inspect-recovery) with the current executable and X1C profiles. The compact and wide light scenes checked clicks on both preview arrows, Inspect history, step comparison, pagination and Restore. The two rendered bed pixel arrays differed between plates and matched again on return. Neither the live target nor revision changed during inspection. The saved active plate and its histories survived previewing the other tab.

The initial harness observed only a queued slice. The final test uses eight 400-layer posts and waits for a running stage beyond preparation. The independent four-wall control goes through editable 3MF because the project checker rejects raw model options. On the focused run the last reported stage was Toolpaths 40%. On the full run it was 26%. Each test aborted only its own hostless child, started another in the same private home, verified the pending prompt and denial of remote actions, then exercised local restoration in a memory-backed test window using the same 178,599-byte checkpoint. The recovery test took 7.19 and 7.59 s. Both reopened rail programs matched the original digest starting `9D336A9F5D43`. Both post programs matched the independent four-wall digest starting `125DD7004F6B` and differed from the unedited plate. The earlier workspace remained byte-identical. This covers loss after publication during slicing. Power loss and an interruption during the write remain untested.

With Blood 0.0.28 and four workers, the initial release compilation needed an explicit optional comparison type. The corrected build took 20.08 s. Four focused tests passed in 11.98 s. The full uncached suite passed 1,623 tests in 110.65 s. The v65 runner passed 64 headless cases in 65.88 s, with 38 passed and 26 skipped in CLI mode. Missing profiles left all unavailable. A damaged rail failed the two expected cases. The offline verifier passed 25 tests and the signed bundle passed 31 checks. All 42 saved program hashes matched Build 300, including the held wedge.

Repeat the mixed 400-layer and paired 98-layer benchmark with nine runs per invocation in 300, 301, 301, 300 order. Under overlapping load the mixed median went from 32.92 to 32.80 ms and P95 from 34.37 to 44.48 ms. Pair medians were 143.21 and 142.95 ms. With the suite idle, mixed medians were 31.97 and 31.95 ms, P95 34.64 and 32.69 ms. Pair medians were 141.92 and 141.30 ms, P95 142.52 and 145.83 ms. All 144 timed programs and archives matched their warmups. These small samples do not establish a speed change. No visible app, printer communication or physical print was involved.

## Build 302 · Interrupting an active recovery write

Repeat the [live writer test](validation/everyday218/README.md#interrupt-a-recovery-write) with Blood 0.0.28 and four workers. The compiler rejected a test helper that could leave an atomic file unconsumed if its temporary path failed UTF-8 conversion. A scoped defer closes the file on either exit. Checking the real generated name confirmed the existing numeric cleanup pattern. The new cleanup records interruptions, skips hard links and leaves unrelated entries alone.

The four-plate workspace includes two pairs of linked housing instances. The test stopped its child after a five-wall edit created a temporary file. In both the focused and full runs the earlier 11,932,580-byte file remained intact and the 11,935,980-byte staging file lacked the final trailer. The new child reported the interruption and removed the orphan. The same published data restored four walls with input digest starting `672A776932EF`. The uncommitted five-wall input started `8E144D2302FA`. Both tests compared the full digests. The process case took 853 and 874 ms. This demonstrates process loss before publication. It does not establish physical power-loss behavior or recover edits that never reached disk.

A compact light scene exercised Review recovery from the footer after another document became dirty. The prompt offered inspection, blocked replacement, and routed Close through the unsaved-work prompt. Saving the open project and then restoring the kept one preserved the separate file, Pause state and wheel preference. The confirmed discard path resumed checkpointing on the edited document. Reading the deferred file is synchronous and can delay the prompt on a large project.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'recovery '` with the fixture paths above. All 46 selected tests passed in 23.96 s. The final cached release build took 4.58 s. The full uncached suite passed 1,628 in 115.30 s. The v65 headless runner passed 64 cases in 66.16 s. CLI alone passed 38 and skipped 26. Absent profiles left 64 unavailable. A broken scratch rail failed two cases as expected. All 25 offline tests, 31 signed-bundle checks and 42 saved program comparisons passed, including preservation of the default wedge hold.

Run nine iterations per invocation in 301, 302, 302, 301 order on the mixed 400-layer and paired 98-layer projects. Under load, medians went from 33.14 to 33.15 ms and 143.37 to 144.07 ms. With the suite idle, mixed medians were 31.90 and 32.20 ms and P95 was 34.38 and 34.83 ms. Pair medians were 141.00 and 141.31 ms and P95 was 142.57 and 142.89 ms. All 144 timed programs and archives matched their warmups. No visible app or printer was involved.

## Build 303 · Select objects by dragging a box

The [Prepare gesture](box_selection.blood) uses a four-point threshold at the displayed window size. Drag frames draw only the outline over the normal bed view. Release tests the current camera projection of each non-hidden instance, stopping on the first intersecting facet. This keeps the test independent of raster resolution. A miss can visit every facet on the plate. Release latency on large assemblies remains unmeasured.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'box selection'` with Blood 0.0.28 and four workers. Six [tests](box_selection_checks.blood) passed in 15.86 s. They feed modifier-bearing events into the viewport handler. A 1120 × 720 light scene supplies the actual bed rectangle and Escape binding. Both 720 × 540 and 1440 × 1080 canvases show the outline. A panned, rotated view of two linked rails verifies the hole and web separately. A live edit between press and release keeps its selection. Physical mouse and trackpad behavior remains unverified.

The cached release rebuild took 7.49 s. All 1,634 uncached tests passed in 112.34 s. The v65 runner with `--headless` passed all 64 workflows in 63.88 s. CLI alone passed 38 and skipped 26. Omitting profiles left 64 unavailable. A damaged scratch rail failed the expected two cases. All 25 offline tests and 31 signed-bundle checks passed. All 42 saved program hashes matched Build 302. The wedge remained blocked for a missing tip on layer 39.

Repeat the nine-run benchmarks above in 302, 303, 303, 302 order. Under load, mixed medians went from 36.15 to 36.19 ms and paired medians from 148.75 to 151.03 ms. With the suite idle, mixed medians went from 32.30 to 31.98 ms and P95 from 33.90 to 32.72 ms. Paired medians went from 142.10 to 143.82 ms and P95 from 145.86 to 145.20 ms. All 144 programs and archives matched their warmups. These measurements cover slicing only.

## Build 304 · Uniform selection scale

Using four workers and Blood 0.0.28, run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'group scale'`. Six cases passed in 5.78 s. The [planner](group_scale.blood) rebuilds instance transforms around a common pivot and shares final placement checks with group rotation. An early rejection test exposed a boundary in the fixture. A 40 mm gap at 5% becomes exactly 2 mm, which is allowed. A 19 mm gap at the same scale becomes 0.95 mm and is refused. Both are now asserted. The first full run caught a menu assertion that assumed a selection could never scale. The revised check invokes the group command, checks its ordered members and cancels without history.

For an upper-bound selection check, export `examples/step.obj` with `--machine x1c --plate supertack --orientation z --plate-actions '[{"action":"grid","value":"8,8,8"}]'`. Reopen the editable result and export twice with `scale-parts`. Use `112.5,center,all` and then replace `all` with the comma-separated numbers from 64 down to 1. Each export took 13 ms in one warm run. Both projects were byte-identical. Reopening showed one source, 64 instances and dimensions 18 × 9 × 10.125 mm. Each center offset from (128, 128) mm was exactly 1.125 times its original value. This measures an editable export of small meshes, with no toolpath generation.

The [65th workflow](validation/everyday218/README.md#scale-linked-posts) ran in 418 ms. The live edit, checked CLI archive and independent placement control reproduced the same 45 layers and 6,544 moves. The program SHA-256 was `7595E6D93DBCC43756A3EC8906088185C2758CE483BFF20D2EA182ABDBD4EC3C`. The control compares Engineering Slicer edits. Byte comparisons against Studio remain separate.

The release rebuild took 19.93 s. All 1,640 uncached tests passed in 68.49 s. The v66 headless runner passed 65 workflows in 73.91 s. CLI alone passed 39 and skipped 26. Missing profiles left all 65 unavailable. A damaged scratch rail failed two expected cases. All 25 offline tests and 31 signed-bundle checks passed. All 42 prior program hashes matched Build 303. The wedge still had a blocked tip. No real mouse, trackpad or printer test was run.

Repeat the nine-run benchmarks above in 303, 304, 304, 303 order. Under load the mixed median went from 33.25 to 33.44 ms and the paired median from 144.51 to 144.24 ms. With the suite idle, mixed medians went from 32.09 to 31.74 ms and P95 from 35.28 to 32.56 ms. Paired medians went from 141.46 to 140.89 ms and P95 from 142.79 to 141.49 ms. All 144 programs and archives matched their warmups.

## Build 305 · Check selected workspace plates

The [workspace queue](slice_all.blood) tracks tab numbers separately from positions in a run. An input ticket keeps the row identity, revision, input digest and parked slot. A job on parked tabs also binds the active document. The [selection tests](slice_selected_checks.blood) exercise stale completions, failures, cancellation, pause, row reorder and Undo, plus Results at 1120, 1440 and 1660 points. The [three-tab workflow](validation/everyday218/slice_all.blood) queues 3, 1 with tab 2 active, reuses 1 and holds 3 for a missing tip. Tab 2 retains its preview and receipt. Saved subset reports count only the requested tabs and leave whole-workspace export eligibility false.

Repeat with Blood 0.0.28, four workers and `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'slice selected'`. Six focused tests passed in 19.85 s. The compiler caught a moved label at a read-only call. The release build took 20.56 s and the full uncached run passed 1,646 tests in 110.92 s. The first v67 workflow run rejected a test response because the client checks for request ID 2 and the new request used 3. After correcting the request all 65 headless cases passed in 77.83 s. CLI alone passed 39 and skipped 26. Absent profiles left all 65 unavailable. A damaged scratch rail failed two expected cases. All 25 offline tests and 31 signed-bundle checks passed. All 42 prior program digests matched Build 304, including the held wedge.

On the two-plate tip review workspace run `check-workspace FILE.esplates` followed by the same command with `--plates 2` twice and then another full check. Five such cycles gave ten samples per mode including process startup, file loading and JSON output. Median wall time was 474.19 ms for both tabs and 387.92 ms for tab 2. The second row matched in full. The reader still validates the complete archive before skipping unrequested engine work. Timing depends on the relative cost of individual plates.

Repeat the nine-run slicing benchmarks in 304, 305, 305, 304 order. Under load, mixed medians went from 33.93 to 34.88 ms and paired medians from 153.08 to 148.93 ms. With tests idle, mixed medians went from 31.88 to 32.09 ms and P95 from 32.06 to 32.56 ms. Paired medians went from 140.81 to 140.87 ms and P95 from 141.29 to 141.96 ms. All 144 programs and archives matched their warmups. No visible window or printer was used.

## Build 306 · Diagnose local X1C templates

[One Blood loader](x1c_resources.blood) reads four local JSON files and compares normalized fields against the existing pins. Serializable rows keep the field name, file basename, role, status and hashes. The expanded commands stay in a separate type. An entirely cached batch rechecks the required files before accepting the result. The optional change field has its own status. The panel and live inspection retain the last check until rerun or replaced.

Use Blood 0.0.28 with four workers and `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'local templates'`. Six focused tests passed in 6.28 s after correcting a test that requested live page zero and replacing a string addition with interpolation. The full uncached run passed 1,652 tests in 116.00 s. All 65 v68 workflows passed in isolated headless scenes in 74.89 s. A synthetic profile folder gave identical CLI and MCP rows for changed, invalid field, invalid JSON, missing and invalid JSON. A missing folder made all 65 cases unavailable. The offline kit passed 31 checks on the signed bundle. All 42 saved program hashes matched Build 305, including a wedge that remains held.

For the setup path, repeat `preflight` in 305, 306, 306, 305 order five times. Compare the internal `elapsed_ms` and require every coupon to pass with the same program SHA-256. Median time was 41.56 ms in 305 and 41.54 ms in 306, with maxima of 48.62 and 45.17 ms. On the mixed and paired projects, run `benchmark FILE.3mf --plate supertack --runs 9` in the same build order during testing and again at idle. Under load the medians changed from 34.59 to 33.87 ms and 146.28 to 145.67 ms. At idle the mixed median changed from 32.84 to 31.78 ms and paired from 140.88 to 140.87 ms. All 144 programs and archives matched their warmups. These local samples do not establish a speedup. No on-screen walkthrough, comparison against a new Studio template revision or physical test was performed.

## Build 307 · Delete and restore a workspace plate

[Plate deletion](plate_delete.blood) moves a desk into a bounded in-memory stack with its layers, camera, approval and undo history intact. Reordering and restoration preserve its live target. New tabs receive fresh keys. A saved or recovered file omits deleted desks. For linked moves, the save path runs the existing history retirement logic on a temporary copy of revision metadata, without copying meshes or toolpaths into that copy. The writer collects assets only from reachable survivor revisions. The live history is trimmed after a durable save. Version 3 of the workspace envelope represents one surviving tab. Multi-plate writers still emit version 1 or 2.

With Blood 0.0.28 and four workers, repeat `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'delete plate'`. Eight focused tests passed in 18.97 s, including file conflicts, recovery, both move directions, a three-tab transfer chain, malformed sealed files and CLI/MCP comparison. The complete uncached run passed 1,660 tests in 78.59 s. All 65 v69 headless cases passed in 77.18 s. The [independent plates case](validation/everyday218/plates.blood) took 554 ms including project edits, two checks, deletion, obsolete target rejection and restoration. This is a workflow time. Individual interaction latency and peak memory with twelve deleted complex previews remain unmeasured.

Run `benchmark FILE.3mf --plate supertack --runs 9` on the mixed and paired examples in 306, 307, 307, 306 order. Under test load the mixed median went from 36.50 to 33.80 ms and the paired median from 150.84 to 151.71 ms. At idle the medians went from 32.00 to 32.12 ms and 142.81 to 141.83 ms. All 144 programs and archives matched their warmups. A separate sweep of 42 saved projects found no changed program hashes against 306. Both builds kept the wedge on hold. The signed bundle passed all 31 offline checks. No visible window or physical printer was used.

## Build 308 · Turn a selection by a typed angle

The native [group editor](group_turn_ui.blood) and [action engine](group_angle.blood) stage one mesh for each distinct source and up axis in the selection. Scale and quarter turns stay on instances. Rotating the original translation and compensating for the new mesh origin keeps asymmetric parts on the requested arc. A cancelled gesture restores the prior draft. Atomic groups detach staged sources from the live mesh pool until Apply. Repeated free turns can accumulate rounding when writing 32-bit vertices. Exact quarter turns keep their original representation.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'free group turns'` for six focused checks. They include transformed vertices at three pivots, source sharing, rejection and cleanup, a headless light-mode draft at 1120 × 720 pt and proposal analysis before publication. [Case 66](validation/everyday218/angled_selection.blood) compared a 30° group turn with two independent transforms. The linked CLI and MCP projects matched exactly. The independent program differed in exactly 50 object ID comments across 30 layers and 3,358 moves. Each program retains its own digest.

The full uncached run passed 1,666 tests in 121.79 seconds with four workers. All 66 headless workflows, 25 offline validator tests and 31 signed bundle checks passed. All 42 saved candidates retained their Build 307 program hashes, including the held wedge. Removing the profile path left all 66 workflows unavailable. Damaging the scratch rail input failed the two dependent cases among 40 CLI workflows.

For the mixed and paired projects run `benchmark FILE.3mf --plate supertack --runs 9` in 307, 308, 308, 307 order during testing and again at idle. The mixed median changed from 34.13 to 34.01 ms under load and 31.67 to 31.77 ms at idle. The paired median changed from 144.70 to 144.09 ms under load and 140.83 to 140.78 ms at idle. These measurements cover slicing. Gesture latency on dense meshes, physical printing and on-screen interaction remain untested for this change.

## Build 309 · Search and share saved processes

The [native library](process_library.blood) keeps up to 64 named snapshots. The [store](library_store.blood) validates the portable records, rejects repeated names, checks the previous file digest under a lock and reads the staged bytes back before publication. Only the displayed review reaches live inspection. Search, import and library updates leave the document alone.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'preset library'` with the local X1C resources set. Six focused checks cover private storage, stale writers, batch import, saved speed overrides, headless clicks at 1120 and 1440 pt, live review, undo and preparing a blank plate before adding the first model. The first integration pass exposed a line framing problem in the test runner. A multiline preset must be parsed and encoded as part of a single MCP request. [Case 67](validation/everyday218/preset_snapshot.blood) now compares the CLI file, inline MCP and explicit settings, replaces the preset and checks the stored project. Its 80 layers and 7,822 moves kept the expected program digest, with seven top and five bottom layers.

The full uncached run passed 1,672 tests in 113.89 seconds with four workers. All 67 headless workflows, 25 validator tests and 31 signed bundle checks passed. The 42 saved candidates kept their Build 308 program hashes, including the held wedge. Removing the profile path left 67 cases unavailable. A damaged rail failed two of 41 CLI cases.

Repeat `benchmark FILE.3mf --plate supertack --runs 9` for builds 308, 309, 309, 308 on each fixture during testing and again at idle. With other suites running the mixed median changed from 34.56 to 35.47 ms and the paired median from 145.40 to 157.25 ms. At idle the changes were 31.93 to 31.89 ms and 140.90 to 141.30 ms. The larger difference under load did not repeat at idle. All 144 program and archive comparisons matched their warmups. These samples do not measure library search latency. File dialogs used the in-memory host. No on-screen walkthrough or printer test was performed.

## Build 310 · Locate the lowest and highest commanded feeds

[Motion replay](command_speeds.blood) records the first occurrence of both extremes using modal feed words. It keeps first-layer categories separate from subsequent layers and counts every deposited move once. The first reconciliation on the ledge and rib found 10,547 classified deposits against 10,565 emitted. The missing six overhang walls and twelve floating shells now have separate rows. A second failure traced to an inline cooling comment on a feed word on layer 175. The [independent reader](validation/everyday218/feed_ranges.blood) now removes inline comments before parsing numbers.

With the local X1C resources set, run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'feed ranges'`. Five tests cover category boundaries, exact ties, fractional rates and the advertised MCP settings. They include native clicks in headless light-mode windows at 1120 × 720 and 1440 × 900 pt. [Cases 61 and 68](validation/everyday218/README.md#compare-first-layer-speeds) independently counted 10,565 and 4,672 archived deposits. The live editor selected all 50 low and peak locations, retained the check and reproduced both control programs after Undo. These are requested feeds. Actual acceleration, firmware limits, print quality and on-screen use remain unmeasured.

The full uncached native run passed 1,677 tests in 76.14 seconds with four workers. All 68 headless workflows, 25 validator tests and 31 signed kit checks passed. The 42 saved candidates retained their Build 309 program hashes, including the held wedge. With profiles absent all 68 cases were unavailable. Damaging the scratch rail failed its three dependent cases among 42 CLI workflows.

For each mixed and paired fixture run `benchmark FILE.3mf --plate supertack --runs 9` in 309, 310, 310, 309 order during other tests and again at idle. Under load the mixed median changed from 36.38 to 36.51 ms and paired from 151.77 to 148.49 ms. At idle the mixed median changed from 31.96 to 32.05 ms and paired from 141.48 to 141.31 ms. All 144 programs and archives matched their warmups. The small differences at idle do not establish a speed change.

## Build 311 · Revise a staged group without changing the document

The [proposal editor](proposal_revision.blood) retains the requested steps, the last validated steps and the private editing draft. It reuses the atomic planner for each update. Mesh data stays outside the editor. A successful replay receives a new analysis ID so a late result cannot replace the latest estimates. The cost calculation uses unrounded grams and one price for both plates.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'proposal revision'` with the local X1C profiles configured. Six tests cover native typing and clicks at 1060 × 720 and 1440 × 720 pt, rejected placements, step numbers after omissions, original mesh recovery, stale sessions, undo and a superseded analysis. The full uncached native run passed 1,683 tests in 116.81 seconds with four workers during parallel validation.

Run `benchmark FILE.3mf --plate supertack --runs 9` in 310, 311, 311, 310 order. With other checks running, the mixed plate median changed from 36.62 to 35.85 ms and the paired plate from 150.89 to 149.47 ms. At idle the medians were 31.81 and 31.73 ms for mixed, 141.65 and 141.04 ms for paired. These measure the slicing path. They do not measure editor latency or establish a speed improvement.

The first [live MCP check](validation/everyday218/atomic.blood) used request ID 3 where the isolated client expects 2 after initialization. Correcting that test brought both the release executable and signed development bundle to 68 of 68 headless workflows. The two rails used 10.168 g after the proposed edits. At 27.5 per kg the difference was +0.05068 in the same currency. The agent could read the pending proposal while a rename was refused. The 25 offline validator tests and 31 signed kit checks passed. All 42 saved candidates retained their Build 310 program hashes, including the held wedge. Missing profiles left all 68 cases unavailable. Damaging a scratch copy of the rail failed the three expected CLI cases. No visible walkthrough or physical print was performed.

## Build 312 · Overhang targets in the everyday process

The existing planner interpolates wall speeds using the unsupported fraction of the line width. The new [Speed controls](overhang_settings.blood) edit those inputs in the shared document. They leave the crossing, segmentation and feed calculations in [overhang.blood](overhang.blood). Turning slowdown off keeps the values for later. Version 8 process files track the six settings independently of the five general speed targets from version 7. The tests save a mixed shelf and verify that removing the new entries reproduces the exact version 7 file.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'overhang targets'` with local X1C resources. Six [tests](overhang_settings_checks.blood) include real field and button input in headless 1120 × 720 and 1440 × 900 pt windows, one-setting changes, reset and selective application. They decline ambiguous Studio filament overrides. The first full run found a collision with “overhang slope” in the support search test. Removing the ambiguous alias preserved that shortcut. The final uncached run passed 1,689 tests in 79.10 s with four workers.

[Case 69](validation/everyday218/README.md#check-overhang-speeds-on-five-slopes) checks a new ramp against the recorded Build 311 program hash. A separate comparison also matched the unmodified editable bytes from both executables. Applying each change separately gives the following results. Speed boundaries and smoothing can split strokes, so the deposit count alone cannot establish whether an edit took effect.

| Change from the control | Deposits | Lowest outer wall speed above layer one (mm/s) | Lowest overhang wall speed (mm/s) |
|---|---:|---:|---:|
| Unchanged | 2,881 | 10 | 10 |
| 10% at 22 mm/s | 2,931 | 10 | 10 |
| 25% at 21 mm/s | 2,901 | 10 | 10 |
| 50% at 18 mm/s | 2,890 | 10 | 10 |
| 75% at 13 mm/s | 2,881 | 13 | 10 |
| Full at 9 mm/s | 2,881 | 10 | 9 |
| Slowdown off | 2,740 | 20 | 50 |
| Five targets together | 2,929 | 13 | 9 |

All eight checked programs had distinct digests. The independent archive check for the combined edit verified the extrema and deposit ordinals for ten features. The native workflow selected all 20 locations and recovered the baseline after undo. Layer 52 retains an isolated wall warning. This is offline evidence only. No physical print or new Studio byte comparison was performed.

Both the development executable and signed copy passed 69 headless workflows. The CLI passed 43 with 26 skipped. All 69 cases were unavailable with missing profiles. A damaged scratch rail failed the expected three cases. The 25 offline validator tests and 31 signed kit checks passed. All 42 saved candidates retained their previous program hashes, including the held wedge.

Run `benchmark FILE.3mf --plate supertack --runs 9` in 311, 312, 312, 311 order. During other tests the mixed median changed from 38.27 to 36.85 ms and paired from 150.55 to 148.32 ms. At idle the mixed median changed from 31.62 to 31.56 ms and paired from 140.46 to 140.84 ms. Differences at idle were below 0.3%. These timings cover slicing only.

## Build 313 · Multiply across plates

[Prepare](multiply_ui.blood) and [live control](live.blood) use the same [planner](multiply_layout.blood). One count repeats a rigid set. Separate counts assign priority by selection order. Two fixed-orientation packing passes try rectangular bounds with the plate margins. A binary search limits how many identical units to try on each tab. The planner rechecks actual placements, reserves space for the saved workspace and builds every new desk before committing the tab list. An over-capacity request reports leftovers without publishing a partial result. This is a conservative fit test. It can miss interlocking arrangements.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'multiply across plates'` for six [focused checks](multiply_checks.blood). These include native input, a 68-instance save and reopen, linked groups, prior marks, stale requests and refusal to discard later edits. The full native run passed 1,695 tests. Offline validation passed 25 tests and 31 bundle checks. The [everyday runner](validation/everyday218/README.md) passed all 70 cases with `--headless` against the development executable and the ad hoc signed bundle. All recorded program hashes matched. CLI alone passed 43 and skipped 27. Missing profiles made all 70 unavailable. A malformed rail in a disposable fixture copy failed three checks.

[Case 70](validation/everyday218/multiply.blood) took 547 ms and 567 ms respectively, including control export, archive readback, process startup, private MCP and socket requests, subset slicing and undo. Three new tabs each reproduced the 9,114-deposit control. A separate saved workspace with three additional elbows and eight rails reopened with 2, 9, 1 and 1 objects on its four plates. Both tabs with rails retained an isolated wall warning at layer 21.

Across 42 saved projects, all 2,098,530 deposits reconciled and program hashes matched Build 312. The blocked wedge stayed blocked. To compare slicing time, run `benchmark FILE.3mf --plate supertack --runs 9` in 312, 313, 313, 312 order. During other checks mixed medians were 33.40 and 34.18 ms, paired medians 145.34 and 144.66 ms. At idle these were 31.04 and 31.38 ms, then 140.65 and 140.22 ms. These small differences do not establish a speed change. Interactive latency at the copy limit, on-screen use and physical results remain unmeasured.

## Build 314 · Seam painting on individual copies

[Seam painting](seam_paint.blood) reuses connected planar patches from the support brush, with independent per-copy marks. Section heights determine which painted triangles matter on each layer. Ranking considers existing exterior wall vertices within one outer line width of a painted span (0.55 mm on layer one). Avoid outranks Prefer at the same vertex. When the configured start ties for best it stays in place. An empty set of marks skips intersection and ranking. Face numbers bind to the ordered source geometry. The project and checkpoint version moves to 8 only when a saved state includes seam paint. Build 313 and 314 wrote identical unpainted Post projects.

Use `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'seam painting'` for seven [focused tests](seam_paint_checks.blood). A test held a view into a desk while clearing its paint. Blood rejected the mutation at compile time. Cloning the expected item before editing fixed the test. Cases include a light-mode scene and pointer hit, preferred and avoided faces with four global modes, history, recovery, a transformed post and a ledge with markings on only the top 20 layers. The native suite passed 1,702 tests. The offline validator passed 25 tests and 31 bundle checks.

[Everyday case 71](validation/everyday218/seam_paint.blood) independently checked the start of the outer wall on all 400 control and 400 painted layers of the archived Post. In Preview, move 5 on layer 100 was the painted start. Undo restored the original program. The CLI and MCP editable files matched. This case took 706 ms on the development executable and 753 ms on the ad hoc signed bundle, including archive I/O, process launches and the native replay. Both passed 71 headless workflows with matching program hashes. The CLI alone passed 44 and skipped 27. Missing profiles yielded 71 unavailable results. A broken rail failed three cases. The signed app checked the [two-post example](README.md#paint-a-seam-on-one-part) with 18,092 deposits. Both instances shared the mesh. Each had 400 starts at its requested end.

Use `benchmark FILE.3mf --plate supertack --runs 9` in control, painted, painted, control order on the Post. Medians were 7.75 and 8.13 ms across 18 samples per condition. This measures the complete slice including changed travel. For unpainted mixed and paired projects in 313, 314, 314, 313 order, idle medians went from 31.47 to 31.46 ms and 140.81 to 140.46 ms. All 42 regression projects retained their program digests. The blocked wedge remained blocked. The current scan scales with candidate vertices and marked spans. It rejects more than 512 marked intersections per part per layer or 500,000 per plate. Dense curvature, physical surface finish and an on-screen walkthrough remain unverified.

## Build 315 · Wall loops and sparse infill by height

[Height ranges](height_modifier.blood) use integer microns and thousandths of a percent. The editor and slicer both resolve half-open intervals against the layer center. Workers share the base jobs. A matching layer uses a local settings table for path generation and footprint review. This keeps adjacent layers and linked instances independent. First-contact preparation, skipped-loop checks and the wall probe also resolve their local settings. Version 9 protects saved projects and checkpoints with ranges. The unmodified Post project still matched Build 314 byte for byte.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'height ranges'` for seven [focused tests](height_modifier_checks.blood). The headless light-mode test caught a conversion mistake when proposing the preceding layer. The draft showed 0.1% instead of 100%. The test now checks the typed value, resolved percentage, affected layer and extra deposits. Other checks cover alternating object order, 0.16, 0.20 and 0.24 mm schedules, per-field inheritance, replacement, atomic failure, history, recovery and workspace reopening. All 1,709 native tests passed, with 25 offline validator tests and 31 signed bundle checks.

[Case 72](validation/everyday218/README.md#reinforce-a-post-by-height) took 963 ms on the development executable and 1,007 ms on the ad hoc signed bundle, including process launches, archive checks, live editing and undo. Both passed all 72 headless workflows with matching program hashes. CLI alone passed 45 and skipped 27. Missing profiles reported 72 unavailable cases. A damaged rail failed three. All 42 regression programs retained their hashes and the held wedge stayed blocked.

For the [Post example](README.md#reinforce-a-height-range), repeat the export with the second range omitted or with its infill changed. The longest reported isolated span on layer 21 was 4.290 mm before adding the preceding range, 2.095 mm at 35% and 0.399 mm at 60%. Both 85% and 100% cleared the warning. The stock control used 9,046 deposits. The two-range example used 9,774. As a separate comparison, on [bolt-rail.obj](examples/bolt-rail.obj) with Z up, the stock 17.548 mm warning at layer 21 remained after setting 45%, 85% or 100% on layer 20. With four loops and 45% from 3–5 mm the span reached 22.668 mm. Splitting that band at 3.8 and 4 mm and changing the middle density alone did not resolve it. The measurements describe computed contact. Physical strength and adhesion remain untested.

Run `benchmark FILE.3mf --plate supertack --runs 9` in stock, two-range, two-range, stock order. Post medians were 6.95 and 7.18 ms across 18 samples each. These include the different paths. At idle on unchanged mixed and paired projects in 314, 315, 315, 314 order, medians went from 31.16 to 30.95 ms and 140.05 to 140.17 ms.

For a full plate, export 64 Z-up copies of Post.obj with both flow and wipe limits enabled. Compare three global loops to a default plate with `0-80:walls=3` on each object. Apply four batches of 16 select and height-range pairs to the editable plate, reopening between batches. Both checks returned 400 layers, 678,272 deposits, identical object usage, a clear review and program SHA-256 `3A45D0B9A3D2011E9053532373B6F4D9194C31F7B8124FB81E1FE4DE799515E1`. With four Blood threads, measure `/usr/bin/time -l build/engineering-slicer estimate FILE.3mf --plate supertack` in global, ranges, ranges, global order. Global took 0.27 and 0.26 seconds with peak resident sizes of 143,392,768 and 144,736,256 bytes. Ranges took 0.26 and 0.25 seconds with 144,703,488 bytes both times. Two samples each can expose a large regression but cannot establish a speed advantage. These are command-line estimates on simple posts. Native interaction with complex assemblies remains unmeasured.

## Build 316 · Trace the isolated wall over a recess

[Wall review](wall_opening.blood) retains the existing contact audit’s longest isolated run when reading the checked program. It clips the first and last chords at the sample boundaries and converts machine Y to plate Y once. The scene owns at most 8,192 segments. Larger runs retain only the cross. The report contains the part, move and optional opening measurements without the trace. The step check requires measured adjacent zones on one axis and the full sampled centerline inside the lower opening with a 0.025 mm margin. A partial opening scan gives no attribution. This is a conservative screen for circular openings, with no sag or adhesion model.

Run `blood test --engine native --frozen -k 'wall opening'` with the Studio profiles available. Three [tests](wall_opening_checks.blood) cover clipping, missing evidence, intervening extrusion, stale replay and drawing the checked rail in both headless canvas resolutions. The full run passed 1,712 tests, 25 offline validator tests and 31 kit checks. The [two-rail workflow](validation/everyday218/README.md#edit-and-reopen-two-rails) took 1,342 ms from the development build and 1,313 ms from the ad hoc signed bundle. Both runs passed all 72 headless workflows. The focused warning identified part 2, axis 2, layer 21, deposit 145 on the edited pair. Flipping both cleared 324.093 mm of estimated isolated wall across the plate, adding an estimated 88.35 seconds and 0.121 g of PLA. No physical test or visible window was used.

With Z up, 0.4 mm X1C SuperTack PLA and both speed limits enabled, compare [one rail](examples/bolt-rail.obj) to the same rail with `3.8-4:infill=100`. In each checked archive the longest isolated span was 17.548 mm on layer 21, move 5. The minimum openings were 8.388 mm below and 4.393 mm above. Repeat on [Post](README.md#reinforce-a-height-range) with the four-loop range. Its 4.290 mm span had no step attribution and cleared with dense backing.

Run `benchmark FILE.3mf --plate supertack --runs 9` in 315, 316, 316, 315 order. At idle, mixed-plate medians were 31.91 and 31.89 ms and paired-plate medians were 140.28 and 140.50 ms, 18 samples per version. These measure slicing, excluding the interactive overlay. All 42 compared program hashes matched, including the held wedge. The wall summary gains a nullable field.

## Build 317 · Fixed sparse infill patterns

[The lattice generator](lattice.blood) projects one part center into each family of scan lines. Rotating the coordinate frame once per family lets the existing polygon clipper reuse its edge bins, hole handling and travel ordering. With three families the row spacing triples to preserve the requested average line length per unit area. Tri-hexagon offsets the third family by half a pitch. The [focused tests](lattice_checks.blood) bound line length error on two large rectangles to 2.5%, exercise signed rotation, compare 0% and 100% programs to rectilinear and measure the swept sparse width against every rail opening. Small clipped regions are outside that density bound.

Use the [case 73 settings](validation/everyday218/README.md#compare-three-fixed-infill-patterns) to export each project, then run `benchmark FILE.3mf --plate supertack --runs 15`. Each program and archive matched on all 15 repetitions.

| Pattern | Median slice, ms | Deposits | Estimated PLA, g | Estimated time, s |
|---|---:|---:|---:|---:|
| Grid | 13.11 | 4,780 | 5.076 | 1,248 |
| Triangles | 13.27 | 4,854 | 4.831 | 1,253 |
| Tri-hexagon | 13.16 | 4,820 | 4.808 | 1,243 |
| Aligned Rectilinear | 12.57 | 4,378 | 5.015 | 1,180 |

Run the same benchmark with nine repetitions per batch in 316, 317, 317, 316 order on unchanged mixed and paired plates. Idle medians were 32.06 and 31.96 ms for the mixed plate and 140.64 and 140.72 ms for the pair. The comparison set retained all 42 program hashes. These timings do not establish a speedup. Strength, material buildup at crossings and printer execution remain untested.

The first full run exposed a search collision between “angle” and “triangles”. Matching word prefixes for pattern terms restored the unique direction result. All 1,716 native tests passed after the correction, plus 25 offline validator tests and 31 kit checks. Both builds passed all 73 headless workflows. The four-pattern case took 1,408 ms in development and 1,507 ms with the signed bundle, including CLI and MCP export, archive readback, isolated live edits, replay and undo. The checks ran without a visible app.

## Build 318 · Assemble independent plates

[Batch assembly](assemble_workspace.blood) loads each model into a fresh desk and checks the workspace storage budget. The offline command encodes the result, decodes it and verifies the active tab, tab names and every input digest before writing a new file. The native importer stages the complete selection in its worker, checks that the receiving document is still current and publishes a single plate-list change. It reuses the same group undo as Multiply. [Four focused tests](assemble_checks.blood) cover the memory file chooser, Finder selection, mixed inputs, live target changes, cancellation, rejected files, edit protection and save boundaries.

Use the [four patterns from case 73](validation/everyday218/README.md#compare-three-fixed-infill-patterns) in Grid, Triangles, Tri-hexagon and Aligned Rectilinear order. Time `assemble-workspace grid.3mf --add triangles.3mf --add tri-hexagon.3mf --add aligned-rectilinear.3mf` without an output. For 12 tabs append the same four inputs twice more. Across 11 launches each, elapsed medians were 16.75 ms for four tabs and 31.57 ms for twelve. Each group produced one repeatable workspace digest. This includes process startup and in-memory verification, excludes file publication and slicing and measures small inputs. The four saved tabs reproduced all four previous programs. The isolated wall finding persisted on each.

[Case 74](validation/everyday218/README.md#assemble-independent-projects) took 938 ms with the development executable and 1,012 ms with the signed bundle. CLI and MCP wrote byte-identical workspaces. The live worker refused a missing second file, added two valid projects, retained all three programs on Slice all and returned to the original checked coupon in one undo. Both builds passed 74 headless workflows. All 1,720 native tests, 25 offline validator tests and 31 kit checks passed. These results use isolated scenes, with no physical printing or visible desktop walkthrough.

Run `benchmark FILE.3mf --plate supertack --runs 9` in 317, 318, 318, 317 order on the unchanged mixed and paired fixtures. Idle medians were 31.76 and 31.86 ms for the mixed plate and 141.70 and 140.71 ms for the pair. All 42 compared program hashes matched, including the held wedge.

## Build 319 · Compare two checked plates

[Try flip on new plate](flip_plate.blood) plans on an independent desk, validates the storage budget and publishes one tab change. The checked source stays parked with its own focus and camera. Slice selected can reuse its result. The [comparison](plate_comparison.blood) reads two compact rows in tab order. Neither the UI nor live inspection runs a new wall audit to compute differences. The new desk copies geometry and requires additional memory. Planning and storage checks on large sources can still block the edit.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'flip plate'` with four workers and the matching X1C resources. Four tests passed, including a light 1120 × 720 headless input check, protected copies and missing wall measurements. Removing the filter ran 1,724 tests in 101.59 s with overlapping work. All passed. The 25 offline validator tests and 31 kit checks passed. Across 42 saved inputs, 153 objects and 2,098,530 deposits, all program hashes matched Build 318. The held wedge stayed held.

Run the [everyday suite](validation/everyday218/README.md#compare-a-flipped-step) with `--headless`. All 75 cases passed in 77.26 s with the development executable and 79.37 s with the ad hoc signed bundle. Case 75 took 583 and 610 ms respectively including subprocesses, file I/O and replay. On Step the longest isolated span changed from 13.110 mm at layer 31 to 4.061 mm at layer 16, estimated time increased by 7.668 s and PLA decreased by 0.00831 g. Both checks reported warnings. Hardware, physical adhesion and sag remain untested.

Repeat `benchmark FILE.3mf --plate supertack --runs 9` in 318, 319, 319, 318 order. Without overlapping tests the mixed median changed from 31.42 to 31.49 ms and the paired median from 140.42 to 140.03 ms. Ten preflights per version measured 40.73 and 40.84 ms median. These small changes do not establish an engine speed improvement.

## Build 320 · Select one reference program

[Reference selection](reference_plates.blood) reads program numbers from the archive directory. The picker keeps the original file bytes while the operator decides. On selection the scene moves that buffer into a cancellable worker, which checks the requested member checksum before comparing. This avoids reopening a changed path and retains a compressed archive in memory until the choice ends. The byte oracle for all archive members is unchanged. No selected comparison creates an export receipt.

With the pinned Blood compiler, four workers and matching X1C templates, run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'reference plate selection'`. Four tests passed. They include two offscreen button selections, a replaced path, rejected checksums, cancellation and a preserved comparison. Without the filter 1,728 tests passed in 124.36 s under concurrent load. The 25 offline validator tests and 31 kit checks passed. All 42 saved program hashes matched Build 319 across 2,098,530 deposits, including the held wedge.

[Case 76](validation/everyday218/README.md#select-a-numbered-reference-program) took 918 ms in the development build and 1,005 ms in the signed bundle. All 76 headless workflows passed in 75.68 and 78.39 s. A separate private check placed three existing single-plate programs and their unchanged checksum files into a temporary archive as plates 3, 6 and 9. Compare each member to the separately extracted original with `reference-plates FILE.3mf --source-plate N --candidate ORIGINAL.gcode --compare-walls true`. All 31,490,366 bytes matched and 236, 84 and 236 non-bed wall planes aligned. This checks member selection and measurement against the same programs. A multi-plate archive created directly by Studio, physical output and an on-screen walkthrough remain untested.

Repeat `benchmark FILE.3mf --plate supertack --runs 9` in 319, 320, 320, 319 order. Without overlapping tests the mixed median changed from 31.80 to 31.85 ms and the paired median from 140.54 to 140.92 ms. Ten preflights per build gave medians of 41.89 and 42.43 ms. These are engine controls. The additional archive selection step does not participate in slicing.

## Build 321 · Independent selection dimensions

With Blood 0.0.28, four workers and matching X1C profiles, run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'independent group dimensions'`. All six passed. Coverage includes grips at 1120 × 720 and 1440 × 720 offscreen, mixed turns and scales at three pivots, the 5% lower bound at 2 mm clearance, rejection, proposal dismissal and undo. Without the filter all 1,734 tests passed in 119.09 s under concurrent load. The 25 offline validator tests and 31 kit checks passed. All 42 saved program hashes matched Build 320 across 153 objects and 2,098,530 deposits. The held wedge remained held.

[Case 77](validation/everyday218/README.md#resize-linked-posts-independently) took 514 ms in development and 541 ms in the signed bundle. All 77 headless workflows passed in 76.31 and 76.46 s respectively. CLI alone passed 50 and skipped 27. Missing profiles left all 77 unavailable. A damaged rail fixture produced four failures, 46 passes and 27 skips in the CLI run, with no archive produced for the damaged input.

On the starting plate, compare `scale-parts` with `size=108:keep:8,center,2,1` and `size=108:20:8,center,2,1` through offline MCP. The editable 3MF bytes matched. Two linked 12 × 20 × 6 mm posts at X 98 and 158 became 18 × 20 × 8 mm posts at X 83 and 173. The bridge stayed fixed and Locator kept three walls and 25% infill. The live proposal in the isolated host gave the same 40-layer program after undo and redo. A control that sized and placed each post separately broke the link and gave a different program hash. Only 60 object ID comment lines differed, 40 changing from 16 to 30 and 20 from 31 to 45. All printer instructions matched. Preserve both raw hashes in the comparison.

Repeat `benchmark FILE.3mf --plate supertack --runs 9` in 320, 321, 321, 320 order without overlapping tests. Mixed medians were 31.97 and 31.82 ms, paired medians 140.97 and 140.49 ms and ten preflights per build about 41 ms each. These controls measure slicing. The host still stages transformed meshes synchronously. Large assembly interaction latency, visible use and physical fit remain untested. Unequal axis factors can turn round holes into ellipses.

## Build 322 · Browse first-layer contact patches

With Blood 0.0.28 and four workers run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'contact patches'`. Five passed. Without the filter, 1,739 passed in 73.98 s. The 25 offline validator tests and 31 kit checks passed. The 77 headless workflows took 77.92 s in development and 76.36 s in the ad hoc signed bundle, including 713 ms and 725 ms for the [missing feet](validation/everyday218/README.md#measure-planned-first-layer-contact) live case. The CLI run passed 50 and skipped 27. With missing templates all 77 reported unavailable. The broken rail produced four failures without archives, 46 passes and 27 skips.

The same row sweeps now carry source intersection and squared distance to the Prepare cutter corner through component joins. A sorted index breaks exact area ties by discovery order. Totals still include every measured component. The report stores eight summaries per part and Preview retains up to 4,096. A split and rejoin test separates a real 0.04 mm gap from an overlapping bounding box. The offscreen light scenes at 1120 × 720 and 1440 × 900 exercise both arrows, wrapping, camera fit, invalid requests and Fit part. A first test read a stale button after dispatch until the harness invalidated the scene between clicks. The comb test visits all twelve feet through the shared live command and inspects each reported point.

For an offline comparison, export [ContactComb.obj](examples/ContactComb.obj) twice with `--orientation z --plate supertack --limit-flow true --limit-wipes true` and `--foot-compensation 0.15` or `--foot-compensation 0`. Run `check-project FILE.3mf --plate supertack` on each. The 816 mm² source yielded 754.98 and 815.21 mm² of estimated model contact. Both 25-layer checks retained an isolated wall warning at layer 16 with a 2.6 mm span. The controls without those motion limits were blocked for excessive wipe speed. Do not infer adhesion or print readiness from contact area. The cutter gap uses model strips only. Brim, support, shifted machine motion, hardware and an on-screen walkthrough remain unverified here.

Rechecking 42 saved projects against Build 321 matched all program digests and previous contact summaries across 153 objects, 156 patches and 2,098,530 deposits. One held project stayed held. Run `benchmark FILE.3mf --plate supertack --runs 9` in 321, 322, 322, 321 order without overlapping tests. Medians changed from 32.02 to 31.78 ms on the mixed project and 140.39 to 140.70 ms on the pair. These small controls do not characterize the worst-case cost of sorting thousands of patches.

## Build 323 · Brim, support and skirt footprints

With Blood 0.0.28, the matching X1C templates and four workers, run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'bed footprints'`. Five passed. Without the filter 1,744 passed in 80.08 s while other checks ran. The offline validator passed 25 tests and 31 kit checks. The 77 headless workflows passed in 79.20 s in development and 78.40 s in the ad hoc signed app. The skirted rail took 1,147 and 1,178 ms and the support interface case took 2,082 and 2,102 ms. CLI alone passed 50 and skipped 27. With missing profiles 77 were unavailable. The damaged rail control produced four failures without archives, 46 passes and 27 skips. Replaying 42 saved projects matched Build 322 programs and earlier contact summaries for 153 objects, 156 patches and 2,098,530 deposits, with one held project.

[Bed paths](bed_footprints.blood) reuses the model row sweep and gives auxiliary roles a separate shared budget. A malformed arc or exhausted budget withholds the breakdown while preserving a complete model map. [Tests](bed_footprint_checks.blood) cover partial and complete overlap, opposing directions, circular support, negative margins, cutter contact, absent roles and stale requests. Offscreen light scenes at 1120 × 720 and 1440 × 900 verify buttons, isolation colors and a 19 mm skirt distance in the overview. The first [rail run](validation/everyday218/bed_rates.blood) sent request 3 to a test helper requiring reply 2. Direct CLI and MCP reports agreed. Correcting the request ID restored both suites without changing expected program hashes.

Export [the rail](examples/bolt-rail.obj) with `--machine x1c --plate supertack --orientation z --limit-flow true --limit-wipes true --brim-type outer_only --brim-width 4 --skirts 1 --skirt-distance 3 --initial-speed 29.125 --first-fill-speed 55.25`. The check reports 770.73 mm² of model and 575.17 mm² of brim. Combined area excludes 102.76 mm² of skirt. For [the ledge](examples/ledge.obj) keep the machine, plate, orientation and motion limits, then compare the plain model with `--support` and `--support --skirts 1 --skirt-distance 3`. Support adds 264.48 mm² to 228.72 mm². The skirt leaves the union unchanged. All examples retain isolated wall warnings and the supported ledge also has support gaps. This measures planned geometry per object. It does not establish adhesion, support removal or hardware clearance.

Repeat `benchmark FILE.3mf --plate supertack --runs 9` on those rail and supported skirted ledge projects in 322, 323, 323, 322 order without other tests. Medians across 18 runs per build changed from 13.83 to 13.80 ms for the rail and 9.48 to 10.23 ms for the ledge. The latter adds about 0.75 ms on this small job. Mixed and paired controls changed from 32.02 to 31.87 ms and 141.12 to 141.21 ms respectively. All timed program and archive checks matched within their runs. Worst-case memory and latency on dense support remain unmeasured.

## Build 324 · Studio object walls and sparse infill

With Blood 0.0.28, matching X1C profiles and four workers, run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'Studio strength'`. Five passed in 16.60 s. Without the filter 1,749 passed in 122.43 s. The offline validator passed 25 tests and 31 kit checks. Run the [everyday runner](validation/everyday218/README.md) with `--headless`. All 77 workflows passed in development (78.50 s) and in the ad hoc signed bundle (79.15 s) with concurrent checks. Studio conversion diagnostics took 360 and 348 ms. The CLI run passed 50 and skipped 27. With missing profiles all 77 were unavailable. Damaging the rail produced four expected failures without archives, 46 passes and 27 skips.

[Object metadata](studio_strength.blood) follows the mesh through import. The ordinary per-instance values on a snapshot carry accepted edits through undo and project serialization. [Offscreen checks](studio_strength_checks.blood) exercise the light sidebar at two sizes, linked instances, two tabs, stale actions, Pause and Undo. The [public example](validation/everyday218/studio_strength.blood) produces two clear 30-layer programs on SuperTack. The geometry control starts with program digest `823C2768` and the reviewed copy starts with `8BE2F8ED`. Both replay exactly. The selected CLI and MCP projects match manual edits byte for byte.

Six locally readable Studio listings had no relevant object overrides. On a temporary copy of a 15-instance assembly with injected metadata, two plates matched manual edits byte for byte. One replayed 170 layers with a wall clearance hold and the other replayed 79 with warnings. The third did not fit even in the unmodified source. This exercises real placement with synthetic settings. User-authored object settings, per-volume support, on-screen usability and physical prints remain unverified.

Across 42 saved projects, program hashes, usage and contact reports matched Build 323 for 153 objects, 156 patches and 2,098,530 deposits including one held project. Repeat `benchmark FILE.3mf --plate supertack --runs 9` in order 323, 324, 324, 323. Medians over 18 runs per build changed from 31.55 to 31.59 ms for a mixed plate and from 140.75 to 140.23 ms for a paired project. These measure saved project processing. They do not establish import speed or UI latency.

## Build 325 · Stop and retry AI proposal analysis

The [window and proposal worker](group_worker.blood) now share the engine progress counter. Stop signals both task cancellation and long-running geometry scans. A separate attempt number distinguishes a fast retry from a late completion targeting the same document and revision. Only the current attempt can publish estimates and findings. The UI samples elapsed time in tenths of a second. These updates leave the proposal model image and live revision alone.

With Blood 0.0.28, four workers and X1C profiles, repeat the [eight-rail interruption test](validation/everyday218/README.md) with `ENGINEERING_SLICER_PROPOSAL_PROJECT` set. The four tests include offscreen clicks at 1060 and 1440 pt, private draft retention, two cancellation signals, a completed result racing with Stop, a byte-identical prior printer program and three interrupted attempts on the supplied plate. Without the variable the assembly exercise returns early. The public 40-layer plate reached 20–25% toolpath progress in 286–292 ms. The worker finished draining in 1–2 ms after Pause, a clean close request or Stop. Retry took 6,572 ms and retained warnings.

On a private six-object, 170-layer plate the same three operations at 20% took 1–3 ms to drain in both focused and integrated runs. Retry took 9,800 and 9,739 ms with a blocked review. A worker completing does not clear a print hold. Times are integer milliseconds from the command through reaping the worker, excluding input delivery, rendering and app startup. The tests open a fresh workbench from disk between operations. A real process restart, other stages, window latency and peak memory remain unmeasured.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360` with the local kits. All 1,753 passed in 133.88 s while other checks ran. The offline validator passed 25 tests and 31 kit checks. All 77 headless workflows passed in 79.30 s in development and 77.91 s on the ad hoc signed bundle. The two-rail proposal took 116 and 124 ms through collection. CLI alone passed 50 and skipped 27. Missing profiles made 77 unavailable. The corrupt rail produced four expected failures without archives, 46 passes and 27 skips.

Across 42 saved projects, program identities, material totals and contact reports matched Build 324 for 153 objects, 156 patches and 2,098,530 deposits including one held project. Repeat `benchmark FILE.3mf --plate supertack --runs 9` in order 324, 325, 325, 324. Median times across 18 runs per build were 32.11 and 32.00 ms for a mixed plate and 140.73 and 140.58 ms for a pair. These are saved project benchmarks. They exclude proposal review.

## Build 326 · Faster project checks on repeated parts

The six-second eight-rail retry in Build 325 used Blood's default development test mode. Repeating the proposal with `blood test --release` took 1,290 ms. Temporary stage sampling in a release build put 1,020 ms of 1,277 ms in path contact. In a second diagnostic run, splitting Y rows into XY cells brought that stage to 142 ms. Rechecking the most recent near stroke before a cell search brought it to 72 ms. These single observations guided the work. The repeatable comparison below covers the full project check.

[Path bins](path_bins.blood) retain the one-millimeter Y rows. Planes below 48 strokes keep one column, up to 255 use 32 and larger planes use 128. More than one million additional references falls back to one column. That cap excludes the original row storage. Padded boxes include candidate strokes in original order. The exact point-to-segment tests, wall widths, sample spacing, earlier-neighbor cutoff and witness selection remain in effect. A recent stroke can settle both fixed thresholds only after a fresh distance check. The [tests](path_bins_checks.blood) exercise boundaries, reversed strokes, a long-diagonal fallback, exhaustive distance comparisons, width and order, and the stop signal.

### Fresh-process project checks

Apple M4 Max, macOS 27.2, Blood 0.0.28 release builds, four workers, matching X1C profiles. Repeat the [review benchmark](validation/everyday218/README.md#compare-project-review-times). Two ABBA cycles start four checks per build and plate. Each measurement excludes process launch. All 24 reports matched the first report for their plate after excluding only the top-level elapsed time. The public files are generated from repository examples. The third is a local assembly with edited process settings.

| SuperTack plate | Deposits | Build 325 median | Build 326 median | Speedup | Review |
|---|---:|---:|---:|---:|---|
| 8 bolt rails, 6 walls, 21% infill | 45,456 | 1,280.01 ms | 311.50 ms | 4.11× | Warning |
| 44 counterbores, 4 walls | 404,374 | 3,150.91 ms | 1,029.18 ms | 3.06× | Warning |
| 6 objects, 170 layers | 161,459 | 1,570.91 ms | 1,237.84 ms | 1.27× | Blocked |

This measures checking a saved project, including slicing and verification. It excludes interaction latency and does not establish a cached edit speedup. Power mode, thermal conditions, peak memory and the longer multi-worker study remain open. The ordinary `benchmark FILE.3mf --plate supertack --runs 9` controls in order 325, 326, 326, 325 gave medians over 18 runs per build of 32.10 and 32.07 ms for a mixed plate and 140.71 and 141.04 ms for a pair.

### Correctness and cancellation

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360` with local kits and the optional proposal assembly. All 1,758 passed in 103.38 s. The five path-bin checks took 4.71 s with the filter `-k 'path bins'`. Two comparison-runner tests, 25 offline validator tests and 31 kit checks passed. All 78 headless cases passed in development (65.79 s) and with the ad hoc signed release (65.28 s). CLI alone passed 51 with 27 skips. Missing profiles made all 78 unavailable. A broken rail produced five failures without archives, 46 passes and 27 skips. All fields except elapsed time matched across 42 prior project checks covering 153 objects, 156 patches and 2,098,530 deposits with one held project.

The shared [contact scan](bearing.blood) now receives the worker stop signal through X1C readback. Stop during Path contact at 20% drained in 2 ms on the eight rails in release mode and 6 ms on the local assembly in development mode. The retries retained the warning and hold respectively. Times start at command handling and exclude display latency. Cancellation is cooperative at layer boundaries. A single expensive layer can still delay it.

## Build 327 · Locate open edges before slicing

The [diagnostic](mesh_diagnosis.blood) runs on demand or after a failed validation in the import worker. An edge table records incidence and two oriented uses. Disjoint sets collect edge-connected surfaces and face fans at each vertex. A second traversal emits examples in retained triangle order. The import worker passes at most 4,096 background triangles to the [review panel](mesh_review.blood). The report contains up to three examples per issue type. The job and target checks discard stale results before the panel can open. Accepted imports take the ordinary validation path.

Reproduce the mesh measurement with release executables from the source root.

```sh
build/everyday-acceptance --history-obj > build/history-housing.obj
awk '/^f / && !removed {removed=1; next} {print}' build/history-housing.obj > build/gap.obj
for mesh in build/history-housing.obj build/gap.obj
do
  for run in 1 2 3 4 5 6 7
  do
    /usr/bin/time -p build/engineering-slicer mesh-check "$mesh" > "$mesh.$run.json"
    cmp "$mesh.1.json" "$mesh.$run.json"
  done
done
```

On this Mac the housing had 81,620 triangles and 40,810 vertices in one connected surface. Removing the first triangle left three open edges. The seven reports per input were byte identical. Fresh processes took 0.03 s on the intact part and 0.03–0.04 s with the gap, including launch, parsing and hashing at 0.01 s timer resolution. The scan uses memory proportional to retained faces and declines detail above 500,000. These measurements exclude drawing, geometric crossings and repair.

With local fixtures, `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360` passed 1,763 tests in 124.49 s under concurrent load. Use `-k 'mesh diagnosis'` for five focused cases, including clicks at 1,060 and 1,440 points in memory. The development executable and ad hoc signed app each passed all 79 [headless cases](validation/everyday218/README.md). All 25 offline validator tests and 31 kit checks passed. The CLI run passed 52 and skipped 27. With missing profiles 79 were unavailable. A damaged rail fixture produced five expected failures without archive hashes.

All 42 saved project checks matched Build 326 after dropping elapsed time, including 2,098,530 deposits and one existing hold. With nine benchmark repeats in each leg of a 326, 327, 327, 326 sequence, median mixed plate time changed from 32.05 to 32.01 ms and paired plate time from 140.69 to 141.26 ms. All 72 program and archive comparisons matched. No physical window or printer test ran.

## Build 328 · Surface checks on the selected object

The [worker](mesh_worker.blood) copies one loaded resource. It reads no original file and never replaces the plate. The [surface pass](mesh_spatial.blood) follows successful local topology analysis. The local edge tables go out of scope before the bounding volume tree is built. Each face has a short in-plane axis perpendicular to its longest side. Projecting tree bounds and candidate triangles onto this axis removes many false candidates on thin radial faces. Signed volume is accumulated relative to a local vertex. Solid angles distinguish enclosed components from merely overlapping bounds. The screen reports a depth and expected direction only when the pair scan and containment checks finish without contact.

Repeat the seven fresh-process checks from Build 327 on the generated history housing, `examples/bolt-rail.obj` and `examples/coupon.stl`. Compare `/usr/bin/time -p` wall times on the same machine.

| Resource | Triangles | Candidate pairs | Build 327 local median | Build 328 local and spatial median |
|---|---:|---:|---:|---:|
| Housing | 81,620 | 579,845 | 0.03 s | 0.49 s |
| Rail | 2,176 | 18,256 | 0.01 s | 0.01 s |
| Coupon | 960 | 8,437 | Below 0.01 s | 0.01 s |

Timing resolution was 0.01 s. Reports were byte identical across seven repetitions of each build and input. Local counts matched across builds. The first axis-aligned implementation reached two million pairs on the housing before finishing. With projected rejection and a 64 million node visit ceiling the same housing finished in 0.49–0.53 s. This additional cost applies to requested diagnostics, outside ordinary slicing. The full check runs on a worker. Snapshot and rendering delays have not been timed independently. The [limits and adjacency exclusions](README.md#check-an-object-on-the-plate) matter for damaged and highly tessellated parts.

Run the Build 327 test command with the same fixtures and `ENGINEERING_SLICER_HISTORY_OBJ` set to the generated housing. The first full run caught a 684 pt context menu in a 672 pt space. Row sizing now allows for both commands and dividers. The final run passed 1,770 tests in 132.56 s under concurrent load. Use `-k 'surface screen'` for seven cases. Blood also rejected an early test with a fallible exit while it owned a worker handle. The test now handles command errors locally and drains the worker.

Development and ad hoc signed builds each passed 80 [headless cases](validation/everyday218/README.md). The isolated live MCP check read the selected 960-triangle resource with the same geometry digest and surface report as the coupon file. Layer 10, deposit 2 and the checked program survived. All 25 validator tests and 31 kit checks passed. The CLI-only run passed 53 with 27 skipped. Missing profiles left 80 unavailable. A damaged rail produced the five expected failures with no archive hashes.

The 42 saved reviews matched Build 327 except elapsed time, including one hold and 2,098,530 deposits. Nine benchmark repeats per leg in order 327, 328, 328, 327 produced mixed plate medians of 32.006 and 32.004 ms and paired plate medians of 140.672 and 140.664 ms. All 72 program and archive checks matched. This does not establish a slicing speedup. No physical window or printer tests ran.

## Build 329 · Reversible winding repair

The [solver](winding_repair.blood) uses the existing directed edge table to build one parity constraint per paired edge. A component traversal assigns compatible face directions or rejects a contradiction. The surface screen determines depth and corrects the sign of each component independently. Another scan verifies the candidate before publishing a proposal. The report compares coherent material volume, per-shell volume magnitude, depth, face count, topological handles and enclosed cavities. Inconsistent original winding has no meaningful signed volume. The [scope and limits](README.md#fix-reversed-faces) apply.

[Seven focused tests](winding_repair_checks.blood) exercise all 16 subsets of a tetrahedron, interleaved shells, refusal cases, editable history, recovery, 3MF, a headless button click at two widths and in-memory save dialogs. Blood rejected keeping a borrowed report alive across a mutable command in an early test. Cloning the small report lets the test compare before and after state. Mesh candidates remain outside live JSON, save files and undo until explicitly applied.

On this Mac the final `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360` passed 1,777 tests in 118.24 s with the previous local fixtures. Use `-k 'winding repair'` for the focused group. The development binary and detached ad hoc signed app each passed all 82 [workflows](validation/everyday218/README.md) headlessly. All 25 offline validator tests and 31 kit checks passed. The CLI-only run passed 54 with 28 skipped. Without profiles 82 were unavailable. The corrupted rail produced six expected failures with no archive digests.

[Cases 81 and 82](validation/everyday218/winding.blood) compare one flipped face and a reversed shell against a separately sliced intact rail. Both repairs preserved three through holes, 6,929.885 mm³ of material and the control's 40-layer, 4,364-move print program. The live test applies the proposal via MCP, rejects a stale revision, undoes, redoes and rechecks it. The copy test checks source hash drift, CLI and MCP STL equality, refusal to replace an existing file and independent archive readback.

### Reproduce the winding measurements

Use a fresh scratch directory for each run of this block. Output publication requires a filesystem with hard links.

```sh
scratch=$(mktemp -d)
build/everyday-acceptance --history-obj > "$scratch/housing.obj"
for part in examples/bolt-rail.obj "$scratch/housing.obj"
do
  name=$(basename "$part")
  awk '$1=="f"{print "f",$2,$4,$3;next} {print}' "$part" > "$scratch/reversed-$name"
  for run in 1 2 3 4 5
  do
    /usr/bin/time -lp build/engineering-slicer repair-winding "$scratch/reversed-$name" -o "$scratch/$name-$run.stl"
    cmp "$scratch/$name-1.stl" "$scratch/$name-$run.stl"
  done
  build/engineering-slicer mesh-check "$part"
  build/engineering-slicer mesh-check "$scratch/$name-1.stl"
done
```

| Reversed input | Wall time range | Median | Highest resident bytes | Handles |
|---|---:|---:|---:|---:|
| Rail, 2,176 faces | 0.01–0.02 s | 0.02 s | 10,223,616 | 3 |
| Housing, 81,620 faces | 0.94–0.98 s | 0.95 s | 56,508,416 | 1 |

These fresh process measurements include decoding, checking, correction, file write and readback. Resolution was 0.01 s. All five output files per part were byte identical and the restored geometry digest and spatial report matched the intact model. A [new file](winding_copy.blood) contains geometry only. The measurements exclude UI response time and do not qualify crash durability or physical fit.

All 42 saved project reviews matched Build 328 after excluding elapsed time, including one hold and 2,098,530 deposits. Nine benchmark runs per leg in order 328, 329, 329, 328 gave mixed plate medians of 31.205 and 31.312 ms and paired plate medians of 139.604 and 139.998 ms. All 72 program and archive checks matched. No physical window or printer tests ran.

## Build 330 · Saved motion preview

The [motion reader](prediction.blood) can now retain a byte offset, modal state and cumulative deposit count at each layer boundary. Device keeps the decompressed, verified program in its read-only file session. A seek runs the same reader over the selected interval. Only one layer of individual motions is retained. This avoids a second whole-job drawing model at the cost of decoding each newly selected layer. The native canvas draws a top view with illustrative widths. Layer changes render on the UI thread and interactive latency on dense layers remains unmeasured. There is a 250,000-motion ceiling per preview layer.

Use a checked single-spool archive and the same installed templates as the export. For a layer-by-layer comparison, repeat this invocation with N from one through the reported layer count.

```sh
N=2
build/engineering-slicer inspect saved.gcode.3mf --handoff true --archive-layer "$N" --archive-move 1 --event-layer "$N"
```

Compare `archive_preview.counts` with `motion_events.counts` and add the deposit count to the non-deposit total. On a paired plate with 98 layers, all 73,342 motions including 47,581 deposits were accounted for. Each layer started with a non-deposit. Its kind, feed and both endpoints matched on every layer. Those checks share a parser. [Case 83](validation/everyday218/saved_paths.blood) separately pins a literal coupon command, feature and position. [A synthetic arc test](archive_preview_checks.blood) checks inherited feed, XY, wipe classification, arc pixels, cursor clipping and shutdown exclusion.

With N=98, omit the event page and prefix the command with `/usr/bin/time -l`. Five fresh processes took 0.03 to 0.04 s each at 0.01 s resolution and used at most 24,870,912 bytes of peak resident memory. Output was byte identical. These figures include archive verification and exclude window rendering.

All 1,778 native tests passed. The [headless Device test](device_file_checks.blood) exercised both sliders and returned to the same receipt and history at 1120 and 1440 points. All 83 acceptance cases passed headlessly on the development executable and the detached ad hoc signed bundle. The offline validator passed 25 tests and all 31 kit checks. CLI-only ran 55 cases with 28 skips. Missing profiles yielded 83 unavailable cases. A damaged rail fixture caused six expected failures, each without a saved digest.

All 42 saved project reviews matched Build 329 apart from elapsed time, including one held review and 2,098,530 deposits. Nine benchmark runs per leg in order 329, 330, 330, 329 gave mixed plate medians of 31.679 and 31.538 ms and paired plate medians of 141.062 and 140.626 ms. All 72 program and archive checks matched. These small differences do not establish a speedup. No visible window or printer tests ran.

## Build 331 · Recover an editable project from a checked printer archive

The [recovery reader](recover_plate.blood) validates a single-spool handoff, rebuilds a clean editable container from the model, project, shell and paint members, then uses the ordinary Preview and editor replay paths. The new copy must reproduce the reviewed program and plate evidence and pass export checks. It receives no approval state. A separate digest compares the regenerated project against the clean editable container built from the printer archive. It cannot establish whether an earlier editable document had additional objects or locks.

The [Device worker](recover_device.blood) uses a snapshot from inspection. It retains the compressed input alongside the decompressed Preview program until recovery or dismissal. Recovery consumes the snapshot. A successful result holds the verified editable bytes instead. Dismissing a running job discards its result when it finishes. The two saves use new filenames, staged readback and same-volume hard links. No overwrite fallback. The JSON review includes the current build and digests of both files, the program, the normalized process and the ordered local machine scripts. It contains neither machine scripts nor project paths.

For an ordinary checked single-spool file, run five separate processes, capturing stdout and timing output separately. Compare the JSON results byte for byte. Repeat for the second sample.

```sh
/usr/bin/time -l build/engineering-slicer recover-project saved.gcode.3mf
```

| Plate | Layers | Deposits | Elapsed per run | Maximum resident bytes |
|---|---:|---:|---:|---:|
| Public coupon | 40 | 7,096 | 0.05 s | 37,191,680 |
| Paired plate | 98 | 47,581 | 0.37 s | 80,838,656 |

All five outputs per sample matched. Time resolution was 0.01 s. These measurements include decoding, slicing, saving in memory and checking the reopened project. They exclude output publication, open-window memory and UI latency.

All 42 saved project reviews matched Build 330 apart from elapsed time. One remained held. On the 41 eligible exports, all 151 printed instances, 2,085,366 deposits and 211,733 arcs were covered by archive rechecks. Each recovered copy matched the embedded project. A fresh check against the corresponding printer archive matched the original program and recovery findings in every case, including 31 with warnings. Against the original editable files, 38 copies were byte identical. Two originals had edit locks and one had excluded objects. Those fields and objects were absent in the printer files. The [public recovery case](validation/everyday218/recovered_plate.blood) verifies byte identity for the coupon and refusal when the wall count changes but the program stays fixed.

All 1,779 native tests, 25 offline validator tests, 31 kit checks and 84 headless acceptance cases on both the development executable and detached ad hoc signed bundle passed. The CLI-only run passed 56 cases with 28 skips. Missing profiles yielded 84 unavailable cases. A damaged rail produced six expected failures without saved archive digests. Nine benchmark runs per leg in order 330, 331, 331, 330 gave mixed plate medians of 32.136 and 32.323 ms and paired plate medians of 141.062 and 140.834 ms. All 72 program and archive checks matched. No visible window or physical printer tests ran.

## Build 332 · Paint on a revised CAD source

The [review worker](replacement_paint.blood) indexes just the marked source vertices and scans both meshes once for those triangles. A match requires the same decoded coordinates, cyclic vertex order and unique incidence in both meshes. Positive and negative zero compare equally. A reversed face cannot inherit the old mark. Extra duplicates in either winding make the assignment ambiguous. The source index is shared by linked copies. Rebuilding and sorting each instance's two mark lists keeps opposing instructions independent. This differs from the placement overlay, which rounds to microns and ignores winding.

[Four focused tests](replacement_paint_checks.blood) cover reordering, tiny displacements, winding, duplicates, loss of all manual enforcers, user approval, cancellation, history, serialization and independent instance rules. Run from the repository root with the pinned Studio resources configured.

```sh
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'paint transfer'
```

On the public ledge with manual support and a preferred seam, rotating the vertex order and moving the underside triangles to the end preserved the entire X1C program byte for byte. A raised top plane displaced two seam assignments. The headless scene held Apply until the local decision at both 1120 and 1440 points. The [isolated live case](validation/everyday218/paint_transfer.blood) exercised two copies and refused remote removal and Apply. In the everyday runner, read `cases[84].elapsed_ms`. This took 207.34 ms on the development executable and 212.95 ms on the detached ad hoc signed build. These are individual runs including startup, file I/O and the live protocol. They do not measure large-mesh latency. Changed tessellations still require manual review and repainting.

All 1,783 native tests, 25 offline validator tests, 31 kit checks and 85 headless acceptance cases on each executable passed. CLI-only ran 56 cases with 29 skips. Missing templates yielded 85 unavailable cases. A damaged rail produced six expected failures with no saved archive digests. All 42 saved project reports matched Build 331 apart from elapsed time, including 2,098,530 deposits and one held project. Nine benchmark runs per leg in order 331, 332, 332, 331 gave mixed plate medians of 32.211 and 32.344 ms and paired plate medians of 140.991 and 141.466 ms. All 72 program and archive checks matched. No visible window or printer tests ran.

## Build 333 · A new triangulation on a painted surface

Run the Build 332 paint filter with the same local profiles. The [eight tests](replacement_paint_checks.blood) include a diagonal swap, an interior vertex, partial selections, opposite rules, invalid faces, budget holds and an editable project round trip. The painted ledge produced byte-identical X1C instructions before and after replacing two underside triangles with four. Only this fixture establishes that result.

The [worker](replacement_patch.blood) indexes directed edges only when exact triangle matching leaves unresolved marks. Shared edges partition the two meshes. A transfer requires identical directed boundary edges and consistent orientation on an axis-aligned plane. Per-copy, per-tool votes preserve uniform assignments and leave partial or mixed patches for review. Indexing stops at a combined 200,000 triangles. This bounds extra memory by construction. Peak memory and latency near that limit remain unmeasured. Input precision matters. The OBJ importer converts vertices to 32-bit floats, so a 0.000000001 mm change at Z32 vanished on import. The warped fan test uses 0.000004 mm at that height. The separate in-memory test still checks a 0.000000001 mm displacement.

[Case 86](validation/everyday218/paint_transfer.blood) changed four support assignments to eight on linked copies while holding two displaced seam marks. Read `cases[85].elapsed_ms` in the headless report. Including startup and live communication, this took 189.44 ms on the development build and 220.07 ms on the separate ad hoc signed bundle. These are individual observations.

All 1,787 native tests, 25 offline validator tests, 31 kit checks and 86 headless workflows on each executable passed. CLI-only passed 56 with 30 skips. Missing templates yielded 86 unavailable cases. The damaged rail produced the six expected failures with no archive digests. All 42 saved project reports matched Build 332 except for elapsed time, including 2,098,530 deposits and one held project. Nine benchmark runs per leg in order 332, 333, 333, 332 gave mixed plate medians of 31.988 and 32.064 ms and paired plate medians of 141.133 and 141.564 ms. All 72 program and archive comparisons matched. These timings cover slicing. No visible windows or physical prints were used.

## Build 334 · Two PLA colors in Prepare

The [project filament editor](project_filaments.blood) shares its validation and state changes between native controls, the live document, CLI and offline MCP. The planner and editable 3MF format already supported slot numbers. The missing work was an undoable edit path, directional flushing fields, review and evidence that the different entry points agree. A missing matrix remains distinct from two explicit zeros. A slot swap moves assignments and directed volumes with the colors.

With Studio templates configured, run the [five focused tests](project_filaments_checks.blood) and then the full suite.

```sh
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen -k 'project filaments'
```

The first layout passed the new interaction tests but failed three existing compact scene checks. A separate Add PLA row pushed the Gyroid, infill and object override controls too low. Moving the button into the Project Filaments header restored all three original checks. The headless scene clicked the slot, volume and change navigation buttons at 1120 × 720 and 1440 × 720 points. The paired text edits were delivered through window commands. Physical keyboard and mouse behavior remains unverified.

[Case 87](validation/everyday218/filaments.blood) exercised the [two-rail example](README.md#preview-two-pla-colors). Its 40 changes requested 8,400 mm³. CLI project readback and offline MCP agreed on every direction, layer and volume. The live edit, inspection, stale request, undo, redo and preview checks ran in an isolated home. The entire case took 386.16 ms on the development executable and 344.69 ms on the ad hoc signed bundle, including process startup and I/O. In a separate signed run, replacing the second copy with `--add examples/Post.obj` gave 40 and 400 layers. The last change on layer 41 requested 120 mm³ from 1 to 2, for 8,520 mm³ total. Both examples use synthetic flushing values. These are planned volumes with no physical calibration.

Checked packaging refused a two-color plate even with SuperTack selected. Combining explicit filament IDs and project slot edits also failed without an output file. Returning both rails to slot 1 and removing slot 2 reproduced the original printer instructions byte for byte. A mesh shared by objects assigned to different slots reopens as separate resources. Imported profiles, hardware tray mapping and printer operation still need separate qualification.

All 1,792 native tests, 25 offline validator tests, 31 kit checks and 87 headless workflows on each executable passed. CLI-only passed 56 with 31 skips. Missing profiles reported 87 unavailable. A damaged rail triggered the six expected failures without archive digests. All 42 saved project reports matched Build 333 apart from time, including 2,098,530 deposits and one held project. Nine runs per leg in order 333, 334, 334, 333 gave mixed plate medians of 32.021 and 32.502 ms and paired plate medians of 141.956 and 141.428 ms. All 72 program and archive comparisons matched. No visible app windows or physical prints were used.

## Build 335 · Follow the incoming filament

[Case 88](validation/everyday218/slot_order.blood) pairs the short rail with a 400-layer post. The [path audit](slot_audit.blood) walks the non-travel strokes in object order and checks each change against the planner. The [focused tests](slot_schedule_checks.blood) compare the two orders by object and layer. All 13,410 deposits retained their stored geometry. This comparison covers path placement, not speed, emitted machine instructions or a printer replay.

Starting with slot 1 required 41 changes and requested 8,520 mm³ of flushing. Auto selected slot 2, requiring 40 changes and 8,400 mm³. The last change moved from layer 41 to layer 40. The signed executable reproduced the Auto plan and audit after reopening the editable 3MF. Live MCP selected incoming move 90 on layer 1 and 313 on layer 40 and rejected change 41. On the supported ledge and rail with one skirt, both slots recorded support and adhesion. Their non-model totals reconciled with support, adhesion, tower and requested flushing across 15,507 object deposits. Checked packaging refused the two-slot example.

Run `blood test --engine native --frozen -k 'slot schedule'` for five focused checks. The full native run passed 1,797 tests in 128.24 s. All 25 offline validator tests, 31 kit checks and 88 isolated headless workflows passed on their respective targets. Case 88 took 282 ms in development and 296 ms from the signed bundle. CLI-only passed 56 and skipped 32. Missing profiles reported 88 unavailable. The damaged rail produced the six expected failures and no archive digests.

Across 42 saved projects, all report fields except elapsed time matched Build 334, including 2,098,530 deposits. In two nine-run batches per build in 334, 335, 335, 334 order, every benchmark program and archive matched. Median time changed from 31.20 to 31.17 ms on the mixed plate and 140.22 to 140.75 ms on the pair. These measurements cover the existing single-spool path. No visible window, printer connection or physical print was used for these checks. Two-slot output remains preview only.

## Build 336 · Prime tower placement on a busy plate

[Find space](tower_position.blood) uses a tower at a neutral location to establish the envelope and wall offsets. The search steps across a 2 mm grid from the rear of the bed. Each modeled return must reach a point in the envelope, so the shortest distance from the chute to the rectangle times the number of changes limits which candidates can improve the score. Reconstructing the four repeating routes from the contour corners avoids rebuilding the foundation and shell at each candidate. Recheck the selected site with the ordinary tower planner before committing. The result is a grid proposal, with no claim of continuous optimality.

[Case 89](validation/everyday218/tower_position.blood) starts from the 41-change rail and post. The total XY return distance fell from 6,465.79 to 1,937.75 mm at X 156, Y 220. CLI export and readback matched offline MCP. Live MCP refused a placement at X 30.5, Y 50 that crosses the rail margin on return 3. The successful edit, undo and redo reproduced their expected input identities. The case took 286 ms in development and 327 ms with the ad hoc signed executable.

For a tighter test, center the rail at (45, 229) and the post at (170, 229). Save the plate with the original tower at (15, 220) and reopen it. The signed executable reported a collision. Applying `tower,auto` and reopening the result moved the tower to (122, 220) with 2,356.59 mm of return travel. Both placements, all 41 changes and the incoming path timeline stayed identical. Packaging refused the two-slot job without writing a printer archive.

Run `blood test --engine native --frozen -k 'tower position'` for six focused checks. The native tests include compact and wide headless scenes, a click on the plate, rendered route colors, restoration of the original frame after Cancel, a full bed, a common skirt and refusal of a late isolated swap. All 1,803 tests passed in 130.50 s. Both executables passed 89 headless workflows. All 25 offline validator tests and 31 kit checks passed. CLI-only passed 56 with 33 skips. Missing profiles produced 89 unavailable cases. Damaging the rail produced the six expected failures with no archive digests.

All 42 saved project reports matched Build 335 apart from elapsed time, covering 2,098,530 deposits. Across 18 samples per build in two nine-run batches in 335, 336, 336, 335 order, every benchmark program and archive matched. Median time changed from 31.92 to 31.79 ms on the mixed plate and 141.57 to 141.10 ms on the pair. These benchmarks cover single-spool jobs. The tower check uses padded object rectangles and modeled XY returns. Support extents, outgoing motion and physical head clearance remain unverified. No visible window or printer was used.

## Build 337 · When a brim reaches the tower

[Reproduction](README.md#inspect-a-tower-overlap) uses a rail and the [10 mm square post](examples/BrimPost.obj). Build 336 accepted a tower at (116, 184) after placing the post at (128, 170). The nominal margin was 3 mm but the automatic brim extended 9.263 mm. The top of the brim reached Y 184.241 and the lower tower bound was Y 180.530. Build 337 sections the base through the contact repair range before accepting a position. The direct placement now fails without producing an editable output. An existing project with this problem remains reviewable.

The [streaming survey](tower_clearance.blood) follows the deposited strokes after ordering, skips travel and retains one minimum per role group and target. It tests the full tower rectangle and the four recurring returns. Each return must still be pending when the deposit is laid down. The return that precedes an incoming deposit is excluded unless its route repeats later. A box hit triggers [same-layer bead tests](tower_beads.blood) using the planned widths and the rounded tower coordinates. Finite segments and directed arcs use endpoint, intersection and stationary distance candidates. A positive projected gap cannot qualify physical clearance. Outbound motion, toolhead shape, thermal distortion and Z remain outside this check.

[Case 90](validation/everyday218/tower_clearance.blood) found 141 paths touching the box and 120 touching same-layer beads. The first contact was layer 1, part 2, deposit 329 against tower bead 196. A live MCP jump to this brim preserved the undo count. Relocation reduced the count to zero with all 20 loops and the 14,118-deposit schedule retained. The case took 390 ms in development and 385 ms in the ad hoc signed bundle. Packaging refused both plates. With a supported ledge, rail and one skirt, the survey measured 10,858 model deposits, 4,641 support deposits and eight adhesion deposits, including 504 arcs overall. The signed executable reproduced all six closest paths after 3MF readback.

Run `blood test --engine native --frozen -k 'tower clearance'` for five focused tests. One compact headless test initially put the contact button below the visible region. Moving it above the change list exposed the first contact at both tested widths. The full suite passed 1,808 tests in 126.91 s. Both executables passed 90 isolated headless workflows. All 25 offline validator tests and 31 kit checks passed. CLI-only passed 56 with 34 skips. Missing profiles reported 90 unavailable. The damaged rail produced six expected failures without archive digests.

For each dual plate, run `plan` in four batches of ten fresh processes in 336, 337, 337, 336 order. Compare the reported elapsed_ms, placements, tower plan and slot review. The table shows median and nearest-rank p95 in ms. All placements, tower plans and slot reviews matched within each example.

| Input | 336 median | 337 median | 336 p95 | 337 p95 |
|---|---:|---:|---:|---:|
| Overlapping brim | 13.67 | 17.54 | 13.79 | 17.70 |
| Relocated tower | 13.74 | 17.11 | 15.70 | 17.34 |
| Ledge, rail and skirt | 15.01 | 16.61 | 16.18 | 16.79 |

The new checks increased median dual planning time by 1.60–3.87 ms on these examples. The base section pass also runs in Prepare on eligible two-slot plates. Large assembly input latency remains unmeasured. Across 42 saved single-spool projects, all fields except elapsed time matched Build 336, covering 2,098,530 deposits. In two nine-run batches per version in the same order, median single-spool benchmark time changed from 32.06 to 32.33 ms on the mixed plate and 141.22 to 142.72 ms on the pair. All benchmark programs and archives matched. No visible window or printer was used.

## Build 338 · Model acceleration in the native Speed tab

Reproduce with the [rail example](README.md#set-acceleration-limits), then omit all nine acceleration flags for the control. The customized project uses version 10. The control still uses version 1. Both recovered the same 4,364 deposits, 4,277 travels and 4.326 g. The estimated time rose from 1,168.46 to 1,410.54 seconds. In the fixture spool every G command matched. The focused tests altered each of the nine M204 values separately and required rejection. The pinned scripts, negative-E wipes and physical acceleration are outside the measured limits.

Blood's derived JSON initially added the peak report to reviewed archive bytes. The frozen archive test caught that regression. Recomputing peaks on readback and omitting them from the saved motion sidecar restored the hashes. The process baseline now covers 49 numeric fields. A live batch changes all nine ceilings in one revision with undo and per-field reset. The headless light-layout test covers the order and bounds of their inputs at 1120 and 1440 pt. Portable preset fields, observed window interaction and X1C timing and quality still need separate work.

With four workers, the three focused tests and all 1,811 native tests passed uncached. Both release and ad hoc signed executables passed all 91 cases of everyday218/v100 headlessly. Every program and archive hash field in the prior 90 cases matched Build 337. CLI alone passed 57 and skipped 34. Missing profiles left all 91 unavailable. A damaged rail failed seven CLI cases without an archive hash. The offline validator passed 25 tests and 31 kit checks. Across 42 saved projects and 153 objects, the 2,098,530 deposits had no missing M204 value. Excluding elapsed time and the new acceleration report, all fields were unchanged, including one existing hold.

For the same mixed plate and paired parts used in the preceding runs, invoke `benchmark PROJECT.3mf --plate supertack --runs 9` in 337, 338, 338, 337 order with four workers. All 18 package runs per build and input matched their warmups. Median and nearest-rank p95 in ms follow.

| Plate | 337 median | 338 median | 337 p95 | 338 p95 |
|---|---:|---:|---:|---:|
| Mixed | 32.51 | 32.46 | 32.89 | 32.83 |
| Pair | 143.11 | 143.34 | 143.96 | 143.75 |

The median differences on these stock projects were under 0.3 ms. This does not establish throughput for customized acceleration on large assemblies. All tests ran offline without opening a desktop window or sending a printer job.

## Build 339 · Reusable acceleration limits

The [portable rail](README.md#reuse-acceleration-limits) reproduces the manual Build 338 project byte for byte. The CLI file, inline MCP preset and manual overrides produce the same program as nine live edits submitted together. Undo restores the original program. Case 92 adopts two of three available global settings on a Studio-style linked plate. It skips a zero, a percentage, unequal tool values and an excessive top setting. Including one invalid field rejects the whole selection before writing. Use the [headless runner](validation/everyday218/README.md) to repeat both cases.

The preset uses the existing review and apply projection. A missing acceleration group leaves the plate alone. An explicit group can restore individual defaults after deselection. The typed JSON decoder handles values and the original cursor checks for duplicate, missing or unexpected keys. Legacy versions omit the added null group on output. A mixed shelf returns to the original version 8 bytes after removing its version 9 slot. A compiler diagnostic caught a borrowed check report spanning a later plate edit in a test. An owned snapshot preserves the before state across the edit.

On one local Studio X1C project the reader found six acceleration keys. Four matched the current defaults and two were skipped. Selecting the four yielded the same two-plate workspace bytes as geometry alone. The second plate kept its narrow-tip hold at layer 97. In separate scratch exports, Detect thin tips reached layer 98 and passed project replay with both stock and reduced limits. Both programs had 47,581 deposits, 4.094 g estimated and matching command speed reports. Estimated time increased from 1,787.25 to 2,294.29 seconds. The outer-wall peak changed from 10,000 to 1,200 mm/s². No personal source files, archives or printer commands are included.

The stock emitter can leave a previous M204 active for a move labeled Outer wall. That can exceed the nominal 5,000 default. Preserving reference bytes and warning from actual replay avoids silently changing old programs. Reproduce on the public wedge with `estimate examples/tapered-tip.obj --orientation z --plate supertack --thin-tips true --limit-flow true --limit-wipes true`. The focused test checks the 10,000 peak, warning in the headless Preview and the lower peak after applying the rail preset. Physical acceleration, finish quality and printer time remain unmeasured.

With four workers, all 1,817 native tests passed uncached, including the six focused acceleration preset checks. Both the development and ad hoc signed executables passed all 92 headless workflows in everyday218/v101. Program and archive hash fields matched Build 338 on all 91 prior cases. The offline validator passed 25 tests and 31 kit checks. The CLI ran 58 cases and skipped 34. With missing profiles all 92 were unavailable. A damaged rail failed seven CLI checks without recording an archive hash. Across 42 local projects, all previous report fields except elapsed time matched, covering 2,098,530 deposits and one existing hold. Six reports gained an outer-wall warning in the new acceleration_note field.

Repeat the preceding mixed and paired package benchmarks in 338, 339, 339, 338 order. For the rail use `benchmark` with the [manual options](README.md#set-acceleration-limits) and the [preset](README.md#reuse-acceleration-limits), replacing `-o` and its path with `--runs 9`. Run manual, preset, preset, manual. The table gives medians and nearest-rank p95 in ms for 18 in-memory package samples per column. Each batch matched its own warmup for both the archive and program. All four rail batches also shared the same archive and program hashes.

| Plate | Baseline median | New median | Baseline p95 | New p95 |
|---|---:|---:|---:|---:|
| Mixed, 338 to 339 | 32.59 | 32.76 | 33.35 | 33.58 |
| Pair, 338 to 339 | 142.93 | 143.05 | 146.83 | 144.13 |
| Rail, manual to preset on 339 | 13.63 | 13.69 | 15.29 | 14.03 |

The rail comparison measures packaging after option resolution. It excludes file chooser latency, preset parsing and application startup. All tests were headless and no print was sent.

## Build 340 · Locate peak commands and enforce stock limits

The [model audit](acceleration.blood) records the first location of each of nine M204 peaks. The interactive [trace](motion_trace.blood) retains one u16 per deposit and the travel limit on positioning events. [Preview](acceleration_review.blood) checks the selected move against that separate trace before navigating. A stale location must leave the view unchanged. The plate switch uses project version 11 when on. Off preserves older project bytes and still honors customized numeric limits.

Run [case 93](validation/everyday218/default_limits.blood) or export examples/tapered-tip.obj with `--orientation z --plate supertack --limit-flow true --limit-wipes true --thin-tips true` and vary `--enforce-acceleration` between false and true. Run `check-project` on both with SuperTack. The stock outer-wall maximum occurs at layer 40, deposit 1. Enabling all defaults reduces the peak from 10,000 to 5,000 mm/s², first reached on layer 2, deposit 5. Both programs have 4,119 deposits, the same feed summaries and 1.344 g estimated material. One Undo and reslice recovers the stock program.

All 1,820 uncached native tests passed with four workers, including three focused [review tests](acceleration_review_checks.blood). Both the development and ad hoc signed builds passed all 93 headless workflows in everyday218/v102. Program and archive hash fields matched Build 339 for all 92 prior cases. The offline validator passed 25 tests and 31 kit checks. CLI alone passed 59 and skipped 34. Absent profiles made all 93 unavailable. A damaged rail failed seven cases with empty archive hashes.

Across 42 saved projects and 2,098,530 deposits, only elapsed time, warning wording and the new peak locations differed in the check reports. One pre-existing hold remained. Enabling the switch on the six flagged projects reduced every outer-wall peak from 10,000 to 5,000 mm/s². All six passed exact checks with unchanged feed summaries, deposit counts and material estimates. The largest estimated time increase was 0.0381 s. These are commanded limits and planner estimates. No physical print was run.

Repeat the preceding mixed and paired package benchmarks in 339, 340, 340, 339 order with nine runs per batch. All programs and archives matched their respective warmups. Values in ms are the median and nearest-rank p95 of 18 samples per build. This benchmark excludes interactive trace capture and rendering.

| Plate | 339 median | 340 median | 339 p95 | 340 p95 |
|---|---:|---:|---:|---:|
| Mixed | 31.75 | 31.85 | 32.67 | 32.99 |
| Pair | 142.25 | 142.32 | 145.72 | 143.18 |

## Build 341 · Object identity in History

[Case 94](validation/everyday218/history_rows.blood) starts with two linked rails. A group removes the first rail, renames and edits the second, duplicates it and names the copy. Counting objects or comparing mesh indices would pair the wrong rails. [History](history_rows.blood) composes previous row numbers through the trial steps, then retains the final list on the undo edge. The map for this group is [2, 0]. It costs one u64 per resulting object in a changed list, up to 64 entries on an ordinary plate. No triangle data is copied into the map. History and MCP agree about the survivor's name and wall override. Undo keeps the redo comparison available. Redo restores the same input. This isolated case took 146.7 ms in development and 153.1 ms in the ad hoc signed bundle, including startup and IPC.

Two regressions surfaced during development. Three linked copies revealed stale visibility when an AI group removed and added objects with the same mesh. The [focused checks](history_rows_checks.blood) cover that edit and jumps over multiple steps. Blood's derived JSON writer included an empty array even when every row stayed in place. This changed the legacy checkpoint digest. Omitting empty maps in [checkpoint metadata](recovery_archive.blood) restored the original [Build 263 bytes](pinned_storage_checks.blood). The [Build 237 recovery copy](history_fixture_checks.blood) also passed. Older grouped removals without a row map show separate lists. A map only relates adjacent states of one plate.

With four workers, 1,824 uncached native tests passed including four focused history row checks. The [retained geometry test](validation/history238/README.md) completed 100 replacements in 18,037 ms with 3,999,380 retained faces during the integrated run. Both development and signed executables passed all 94 headless workflows in everyday218/v103. All 93 earlier cases preserved their program and archive hash fields. CLI alone passed 59 and skipped 35. Missing profiles made all 94 unavailable. A damaged rail failed seven checks without reporting an archive digest. The offline validator passed 25 tests and 31 kit checks. On 42 local projects covering 153 objects and 2,098,530 deposits, every report field except elapsed time matched Build 340, including one existing hold.

Repeat the mixed and paired package benchmarks in 340, 341, 341, 340 order with nine runs per batch. Each batch matched its own warmup program and archive. The medians were similar. The slowest paired sample rose by 11.04 ms. With 18 samples per version the nearest-rank p95 is the maximum. These package measurements exclude History UI interaction. No physical print or on-screen interaction was tested.

| Plate | 340 median ms | 341 median ms | 340 p95 ms | 341 p95 ms |
|---|---:|---:|---:|---:|
| Mixed | 32.63 | 32.60 | 33.12 | 32.99 |
| Pair | 143.60 | 143.58 | 144.80 | 155.84 |

## Build 342 · Save and Save As in an open document

The [native save command](save_document.blood) remembers file identity only after a verified, durable project save in this session. Editing, opening a file, selecting a plate and exporting a copy do not grant a new destination. A repeated Save checks the regular file, link count, mode, identity and length before the existing digest, staged readback and replacement checks. A conflict returns the next save to the panel. A file could still change between the final filesystem check and atomic rename. Saving a large project still occupies the UI thread.

Run the [six focused tests](save_document_checks.blood) with `blood test --engine native --frozen -k 'document save'` and the local X1C profiles. They use native light scenes at 1120, 1250, 1390 and 1440 pt in Prepare and Preview. The memory dialog provider accepts, redirects or cancels paths. Disk checks use temporary files, including replacements with identical contents, a missing destination, a symlink, workspace edits on a parked plate and a failed Save & close. A successful direct save also preserves a checked preview and clears the recovery file. The physical Mac file panel and Finder locks remain untested in this build.

[Case 95](validation/everyday218/save_permissions.blood) opened two linked rails and edited Wall loops through the live socket. Five attempted save or discard operations left the file, edited input, revision, target and history intact. One Undo restored the original input. The case took 187.8 ms in development and 195.4 ms in the ad hoc signed bundle, including launch and IPC.

With four workers all 1,830 uncached native tests passed. Both executables passed all 95 headless workflows in everyday218/v104. The prior 94 program and archive hash fields matched Build 341. The offline validator passed 25 tests and 31 kit checks. CLI alone passed 59 and skipped 36. Missing profiles made all 95 unavailable. A damaged rail failed seven checks without recording an archive hash. Across 42 saved projects, 153 objects and 2,098,530 deposits every check report field except elapsed time matched, including one existing hold. The retained geometry test completed 100 replacements in 17,730 ms with 3,999,380 retained faces.

Run the mixed and paired package benchmarks in 341, 342, 342, 341 order with nine runs per batch. Each sample matched its warmup program and archive. Values are medians and nearest-rank p95 in ms for 18 samples per version. These measure packaging only. No printer was contacted.

| Plate | 341 median | 342 median | 341 p95 | 342 p95 |
|---|---:|---:|---:|---:|
| Mixed | 32.78 | 32.62 | 36.19 | 32.94 |
| Pair | 142.98 | 143.54 | 144.28 | 144.55 |

## Build 343 saving before a project switch

[Document switching](document_switch.blood) keeps a pending file selection in the window while the user saves. A revision check rejects stale switch decisions. Choosing discard on Open keeps the current document until the import succeeds. The live status reports the kind of prompt and keeps the chosen path private.

Run `blood test --engine native --frozen -k 'document switch'` with local profiles for the [six focused checks](document_switch_checks.blood). They exercise New, Open, Open Experimental, Recent, pasted Finder files and Close at 1120 and 1440 pt. They cover cancellation, external changes, protecting the incoming file, saving a workspace with an edited inactive tab and retaining preview, history and recovery after a failed Open. The panels use in-memory replies. Physical dialogs and on-screen interaction remain untested in this build.

[Case 95](validation/everyday218/save_permissions.blood) refused ten save and discard requests after a live edit. The original file, edited input, revision, target and Undo remained intact. Launch and IPC included, this took 260.9 ms in development and 275.7 ms in the ad hoc signed app.

All 1,836 uncached tests passed with four workers. Both executables passed 95 headless workflows in everyday218/v105 with the same program and archive hash fields as Build 342. The offline validator passed 25 tests and the kit passed 31 checks. CLI alone passed 59 and skipped 36. Removing profiles made all 95 unavailable. Damaging the rail failed seven cases with empty archive hashes. Across 42 saved projects, 153 objects and 2,098,530 deposits every check field except elapsed time matched, including one existing hold. The geometry test completed 100 replacements with 3,999,380 retained faces in 17,777 ms.

Run the package benchmarks in 342, 343, 343, 342 order with nine runs in each batch. Every program and archive matched its warmup. These are packaging times in ms with 18 samples per build and plate. The nearest-rank p95 is the largest of 18 samples. The small median differences (−0.37 and −0.58 ms) do not establish a speedup. No printer was contacted.

| Plate | 342 median | 343 median | 342 p95 | 343 p95 |
|---|---:|---:|---:|---:|
| Mixed | 32.77 | 32.40 | 37.92 | 32.77 |
| Pair | 143.69 | 143.11 | 145.21 | 143.91 |

## Build 344 closing during background work

Previously, opening the close prompt invalidated a pending job at the next poll. The [window](desktop_close.blood) now keeps the handle until the decision. A completed result stays with its worker. After Escape, the ordinary target, input and cancellation checks still govern publication. After an accepted close, the window signals both cancellable workers before waiting for file reads and recovery. It processes host input while waiting but ignores further commands. A slow filesystem can still delay exit. Saving is synchronous.

Run the [six close checks](validation/everyday218/README.md#close-during-work) with four workers, the local profile directory and a fresh executable. The focused run and full suite used the development executable for child processes. Three more uncached runs used the signed app for those children. All five runs passed. The event-loop tests used headless scenes in the Blood test process. They enter the loop with a job started and a local decision queued. A small job may have finished before the window takes the result. A separate test waits for completion before opening the prompt to exercise that race deterministically.

Across 30 iterations, elapsed time from entering the headless loop with close input queued until worker cleanup and recovery removal was 9–89 ms, median 29 ms, nearest-rank p95 88 ms. Reopening is checked separately. These figures include the loop delay and any save. They exclude file chooser interaction and physical window events.

| Worker | Decision | Range in ms over five runs |
|---|---|---:|
| Slice | Save | 39–54 |
| Reference comparison | Save | 77–82 |
| Check project | Save | 84–89 |
| Nearby angles | Discard | 14–19 |
| Add model | Discard | 12–19 |
| Wider angles | Clean close | 9–14 |

In 15 additional interrupted child sessions the reported stages were Current (process comparison), Packaging preview (Check project) and Toolpaths (Slice all). Every fresh child offered recovery. Local restoration preserved the two tabs and both history directions. No restored job inherited permission to export. Every fresh check of the eight posts produced `125DD7004F6B41148115EF91BC677F2054A70C4E54650D130D210DC54162443A`, also verified against the independent four-wall project in the slice interruption test. Real Mac Quit and physical panels remain untested here.

All 1,842 uncached tests passed. Both executables passed all 95 headless workflows in everyday218/v105 with unchanged program and archive hash fields. Across 42 saved projects, 153 objects and 2,098,530 deposits, all fields except elapsed time matched Build 343, including the existing hold. The geometry test performed 100 replacements in 17,682 ms with 3,999,380 retained faces. The offline validator passed 25 tests and 31 kit checks. CLI alone passed 59 and skipped 36. Missing profiles made all 95 unavailable and a damaged rail failed seven with empty archive hashes. No hardware was contacted.

Each packaging batch used nine runs. The first comparison ran 343, 344, 344, 343. The mixed median increased by 1.53 ms, so a second comparison reversed that order. The difference fell to 0.01 ms. Every program and archive matched its warmup. Values are medians and nearest-rank p95 in ms over 18 runs per version in each row.

| Plate and order | 343 median | 344 median | 343 p95 | 344 p95 |
|---|---:|---:|---:|---:|
| Mixed, first | 32.56 | 34.09 | 36.82 | 37.01 |
| Mixed, reversed | 33.34 | 33.36 | 34.25 | 34.03 |
| Pair, first | 143.22 | 144.64 | 153.17 | 154.18 |
| Pair, reversed | 146.62 | 145.90 | 156.77 | 151.22 |

## Build 345 STL and OBJ unit review

The [import worker](import_worker.blood) decodes ordinary files once. It passes the decoded mesh into the existing topology, arrangement and history paths. A review retains file digests, dimensions and attribute counts. After local approval a second worker pass rereads the files and verifies all reviewed digests against the actual buffers it decodes. An early file can already have contributed geometry to the private draft when a later file changes. The entire draft is then discarded. Approval adds a read and decode pass, without keeping the batch of raw files alive while the user decides.

Conversion happens before the micron grid test and placement. Text input scales before rounding to the f32 exchange representation. Binary STL coordinates are already f32 and a conversion rounds them again. Geometry close to the resolution limit may differ between exports. The initial millimeter decode must still succeed. [Import details](import_units_ui.blood) follows session source links. The chosen dimensions persist in the project geometry. Original paths, conversion receipts and the authority to reload stay out of saved projects.

Use the installed X1C profile directory and run `BLOOD_NO_VERDICT_CACHE=1 BLOOD_THREADS=4 blood test --engine native --frozen --show-output -k 'mesh units'`. Require all [eight checks](import_units_checks.blood) and four Unit control lines. A 12.7 mm cube entered as 12.7 mm, 0.5 inches, 1.27 cm and 0.0127 m produced identical editable input identities and checked printer programs. With SuperTack, PLA, a 0.4 mm nozzle and both flow and wipe limiting enabled, each program had SHA-256 `C6A85906437A844ECD886C9557BE1B868D81599D00CA532E85421BE4F1B1AF31`. The initial unrestricted control was held. No hold was overridden. Other checks cover binary STL attributes, ASCII STL solids, OBJ material and group records, mixed units on one plate and separate tabs, source changes, a stale target, Undo, revised geometry and a saved project. Keyboard and pointer tests use 1120 and 1440 pt native scenes with in-memory dialogs.

[Case 96](validation/everyday218/import_units.blood) started Add from a private live session on two edited rails. Five attempted remote decisions left the pending review, input, target, revision and Undo unchanged. This took 241.2 ms in development and 228.1 ms in the signed app including process startup. In the existing 344,064-triangle import case the completed retry took 125 and 112 ms respectively, compared with 117 ms in Build 344 development. Zoom took 9.1 ms in both new runs. These are individual observations under concurrent load. The opened geometry identity matched across the three runs.

All 1,850 uncached tests passed with four workers. Both executables passed 96 headless workflows in everyday218/v106, with the previous 95 program and archive hash fields unchanged. The validator passed 25 tests and all 31 offline kit checks. CLI alone passed 59 and skipped 37. With no profiles all 96 were unavailable. A damaged rail failed seven checks with empty archive hashes. All report fields except elapsed time matched across 42 saved projects with 153 objects, 2,098,530 deposits and one existing hold. The retained geometry test completed 100 replacements in 18,144 ms with 3,999,380 retained faces.

Run nine packaging iterations per batch in 344, 345, 345, 344 order. All programs and archives matched their warmup. Median and nearest-rank p95 times in ms below use 18 samples per version per plate. Median changes were under 0.1 ms for both plates. No physical dialogs, printer or hardware fit were tested.

| Plate | 344 median | 345 median | 344 p95 | 345 p95 |
|---|---:|---:|---:|---:|
| Mixed | 32.48 | 32.58 | 32.92 | 33.25 |
| Pair | 142.84 | 142.93 | 143.57 | 143.41 |

## Build 346 CAD revisions and scripted source units

A source link belongs to an in-memory mesh. Saved geometry uses millimeters. [Relink](mesh_relink.blood) now uses the largest extent to skip implausible conversions after a millimeter mismatch. Even a plausible conversion must match every ordered triangle, including fine faces. The approval pass checks the digest and geometry again. Relink leaves history alone. Replacement can change one object or all instances of an asset and stays undoable. Repeated decoding on a converted relink costs extra time and memory. Large converted relinks have no separate performance measurement yet.

Run the Build 345 mesh units filter again. All 12 checks passed, including [four new cases](revision_units_checks.blood) covering wrong units, a changed file, cancellation, approval, subsequent Reload, linked revisions, desktop startup options and a workspace with mixed sources. During development Blood refused a test that tried to infer one error type for a call with multiple failures. Explicit optional results fixed the test. The workflow compiler also caught a moved output path before the acceptance run.

[Case 97](validation/everyday218/units.blood) changed a 20 × 20 × 50 mm block into a 2 × 2 × 5 cm source and kept a 12 × 12 × 10 mm insert. CLI and MCP export matched the original project byte for byte. Four invalid arrays produced no output files. The checked archive replayed 250 layers and 9,519 moves. Case time including child processes was 193.3 ms on the development build and 245.6 ms on the signed app during concurrent validation.

With the same compiler and profiles, all 1,854 uncached Blood tests passed in 136.6 s. The 100-replacement check took 17,841 ms with 3,999,380 retained faces. Both headless runs passed 97/97 and matched prior program and archive hash fields across cases 1–96. CLI alone passed 60 and skipped 37. Missing profiles made all 97 unavailable. The damaged rail failed seven cases without archive hashes. All 25 validator tests and 31 kit checks passed. The 42 saved-project reports matched Build 345 apart from elapsed time, including one held project and six stock warnings.

Repeat the packaging test in 345, 346, 346, 345 order with nine runs per batch. All 72 programs and archives matched their warmup. Median times differed by less than 0.04 ms. This measures packaging of saved projects. It does not measure source conversion. All testing used offline tools or isolated headless hosts. Native file dialogs and physical prints remain untested.

| Plate | 345 median ms | 346 median ms | 345 p95 ms | 346 p95 ms |
|---|---:|---:|---:|---:|
| Mixed | 32.57 | 32.61 | 33.92 | 32.83 |
| Pair | 143.32 | 143.28 | 146.57 | 144.29 |

## Build 347 separate OBJ solids

The [shared OBJ reader](import.blood) resolves indices against one vertex table. On the first face after a declaration, [the section tracker](obj_sections.blood) selects a destination. It keeps returning groups together within each declared object and checks the 64-object ceiling. The normal combined path still writes one triangle buffer. On a reviewed separation, the second pass streams triangles into per-part buffers, validates every part and hands the complete board to the usual placement code. A component cannot use the full OBJ as its Reload file.

Blood rejected a temporary string view escaping its expression during development. Scanning up to the comment marker now borrows the original line for the entire label check. The compiler also required an explicit nested vector type in the refusal tests and the window host in the headless click test.

With the installed profiles, run `BLOOD_NO_VERDICT_CACHE=1 BLOOD_THREADS=4 blood test --engine native --frozen --show-output -k 'mesh units'`. All 17 checks passed, including [five separation tests](obj_sections_checks.blood). The simulated clicks at 1120 and 1440 pt changed settings on only the right foot. [Case 98](validation/everyday218/obj_sections.blood) took 143.7 ms on the development build and 137.4 ms on the signed bundle during concurrent validation. CLI and offline MCP saved identical editable bytes. Reopened X1C output contained 50 layers and 4,697 moves.

To repeat the larger comparison in an empty output directory, use the [everyday runner](validation/everyday218/README.md) with `--history-obj` to make housing.obj. Its 40,810 vertices and 81,620 faces form the first group, named housing.obj. Append [Post.obj](examples/Post.obj) as the group Post.obj, adding 40,810 to each of its positive vertex indices. Export with `--obj-parts groups --machine x1c --orientation z --plate supertack --limit-flow true --limit-wipes true`. For the control, use housing.obj as the model and `--add examples/Post.obj` with the same printer settings and orientation. Both 81,632-triangle projects had SHA-256 `ed87903f48932dbda2b7fe0c4efc4a20363c14fa39afc6ce2d49d22b241c9c89`. Exact replay took 835 ms once for 400 layers and 31,707 moves. A separate limit probe accepted 64 cubes with the same group name in different objects and rejected 65 without saving.

The full uncached run passed 1,859 tests in 132.53 s. Retaining 3,999,380 faces during 100 replacements took 17,721 ms. The offline validator passed 25 tests and 31 kit checks. Both headless builds passed 98 workflows. The previous 97 retained their program and archive hash fields. CLI alone passed 61 with 37 skipped. Missing profiles made 98 unavailable. A damaged rail failed seven cases with no archive hashes. All 42 saved reports matched Build 346 apart from elapsed time, including one held project and six stock warnings.

Packaging in 346, 347, 347, 346 order with nine iterations per batch matched all warmup programs and archives. Median changes were under 0.4 ms for the two saved plates. These samples measure packaging only. Testing used isolated headless hosts and offline checks. Physical interaction and printing remain unverified.

| Plate | 346 median ms | 347 median ms | 346 p95 ms | 347 p95 ms |
|---|---:|---:|---:|---:|
| Mixed | 32.65 | 32.87 | 34.11 | 34.43 |
| Pair | 143.56 | 143.17 | 147.49 | 143.87 |

## Build 348 preserve OBJ layout

[Keep layout](obj_layout.blood) translates upright parts with a common base as a set. It reuses the plate transfer search, including its bounded projected-footprint fallback. [Offset rebasing](part_transform.blood) now accepts the asset pool directly, so a worker can use the same arithmetic before creating a document. A final plan checks the printable area, orientations and every center. The search processes files in order and can miss solutions that require moving earlier arrivals. No fallback silently rearranges a rejected assembly.

Run the Build 347 mesh units filter with installed profiles. All 22 checks passed. [Five tests](obj_layout_checks.blood) cover clicks in simulated 1120 and 1440 pt windows, independent per-tab choices, mixed additions beside a locked rail, Undo and Redo, copies, stale approvals, geometry failures and conflicting options. While writing the tests, the compiler required an explicit f64 vector type for the three reference offsets. The new approval action also joined the seven live refusal checks.

[Case 99](validation/everyday218/obj_layout.blood) took 197.7 ms in development and 165.6 ms in the signed build under concurrent load. Both runs checked the source layout against an independent placement using offsets (−21, 9), (−19, 9) and (20, −9) mm on the automatic rows. All three centers had Y 128 with X 98, 118 and 148 mm. The two methods produced the same 50-layer program with 4,380 moves. CLI and offline MCP exported identical editable projects. A two-tab workspace reopened with distinct checked programs for Keep layout and Arrange separately.

Repeat the 81,632-triangle Build 347 assembly after translating the housing by (1000, −1200, 32) mm and the post by (1038, −1188, 32) mm before import. Add `--obj-layout keep` to the grouped export. Each part received the same translation of (−888, 1325, −32) mm. The saved project retained both centers and translations. Exact offline replay took 847 ms in one run with 400 layers and 31,345 moves.

The uncached suite passed 1,864 tests in 134.25 s. The 100-replacement test retained 3,999,380 faces in 17,882 ms. Both headless builds passed 99 workflows with unchanged program and archive hash fields for the first 98. CLI alone passed 62 and skipped 37. Missing profiles made all 99 unavailable. A damaged rail failed seven cases without archive hashes. All 25 validator tests and 31 kit checks passed. The same 42 saved-project reports matched Build 347 after excluding elapsed time, including one hold and six stock warnings.

The saved-plate packaging test in 347, 348, 348, 347 order matched all 72 warmup program and archive comparisons over four nine-run batches per plate. The median changes were below 0.21 ms. This benchmark excludes import. No physical prints or on-screen interaction were tested.

| Plate | 347 median ms | 348 median ms | 347 p95 ms | 348 p95 ms |
|---|---:|---:|---:|---:|
| Mixed | 32.75 | 32.54 | 35.11 | 33.23 |
| Pair | 143.04 | 143.21 | 143.47 | 144.32 |

## Build 349 multiply on the active plate

[Fit copies](fit_copies.blood) uses the plate transfer search once per rigid set or independent copy. It stages placements against the shared asset pool, rebases offsets once and checks every center and lock before publishing one revision. The native preview retains only a successful sheet. A shortfall returns remaining counts with no editable partial layout. Search order matters and the search does not prove an optimal packing.

Run `blood test --engine native --frozen -k 'fit copies'` with the pinned profiles. The [five checks](fit_copies_checks.blood) include an in-memory light scene at 1080 × 720 pt, destination changes, group names, explicit counts, stale revisions, a user-reviewed proposal and one-step Undo and Redo.

Repeat the [two locked posts case](validation/everyday218/fit_copies.blood) from the source root.

```sh
build/engineering-slicer export examples/Post.obj --copies 2 --machine x1c --orientation z --plate supertack \
  --limit-flow true --limit-wipes true --plate-actions '[{"action":"object-lock","value":"on:1,2"},{"action":"fit-copies","value":"6:1"}]' -o build/Fitted.3mf
build/engineering-slicer check-project build/Fitted.3mf --plate supertack
```

The locked centers stayed at (128, 116) and (128, 140) mm. CLI and MCP produced identical editable files with six extra linked posts. Reopening preserved all eight placements. The checked program replayed 72,368 moves on 400 layers. Requesting 63 extra posts left no output. Case 100 took 586 ms in development and 611 ms in the signed bundle, including process launches and file checks.

All 1,869 native tests passed in 128.39 s with cached verdicts disabled. Both headless runs passed 100 cases in 72.88 and 72.40 s, with identical program and archive hashes across builds for all 99 prior cases. The CLI-only run passed 63 and skipped 37. Missing profiles made all 100 unavailable. A broken rail failed seven cases with no archive hashes. The offline validator passed 25 tests and 31 kit checks. Across 42 saved projects, 153 objects and 2,098,530 deposits, reports matched Build 348 except elapsed time. Six stock warnings and one existing hold remain.

Use the Build 348 benchmark procedure with 18 runs per plate and build. All 72 program and archive comparisons matched. These timings measure slicing and packaging. They exclude placement search and user interaction.

| Plate | 348 median ms | 349 median ms | 348 p95 ms | 349 p95 ms |
|---|---:|---:|---:|---:|
| Mixed | 32.68 | 32.97 | 36.02 | 37.27 |
| Pair | 143.69 | 143.56 | 153.21 | 148.47 |

All interaction checks were headless. Physical printing, visible window behavior and user familiarity remain unverified.

## Build 350 locate marked source faces

The [Studio inventory](studio_attributes.blood) counts every marked triangle once while keeping separate category counts. It records the first eight examples per category, combining overlapping marks on the same face. The [locator](studio_face_locations.blood) revisits only model entries with new samples. It uses the same decompressed XML, checks for cancellation every 256 tokens and stores at most 120 referenced vertices. The last sampled vertex table ends the second pass on a well-formed mesh. Missing coordinates or incompatible units leave centers unavailable. These are mesh-local coordinates. Mapping through each component and build transform remains open.

Run the [locator tests](studio_face_location_checks.blood) with the pinned toolchain.

```sh
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'studio locator'
```

The public control marks four triangles in memory. A second test supplies 2,000 color marks and then a face with four other tags. Nine examples survive, including the last face. The light-mode scene checks navigation and cancellation at 1080 and 1440 pt. [Case 38](validation/everyday218/README.md#check-studio-import-diagnostics) independently checks four centers, vertex indices and the blocked conversion through CLI and MCP.

For the pressure check, set `ENGINEERING_SLICER_LOCATOR_3MF` to a clean Studio project with ordinary unprefixed triangle tags and repeat the filter. The test inserts synthetic support marks into an in-memory XML copy and checks the samples against the full geometry decoder on the original. One local 752,432-triangle assembly verified eight centers within 0.0000001 mm. The inventory took 784 and 809 ms in two runs, excluding archive generation and the full decoder. Five unmodified projects covering 12 plates, 42 model entries and 1,866,236 triangles retained every earlier listing field. None had genuine paint, so real painted-project coverage remains open.

All 1,873 native tests passed in 85.69 s with cached verdicts disabled. The development and signed headless runs passed 100 workflows in 67.79 and 68.09 s. Program and archive hash fields matched Build 349 across all cases. CLI alone passed 63 with 37 skipped. Missing profiles made all 100 unavailable and a damaged rail failed seven with no archive hashes. The offline validator passed 25 tests and 31 kit checks. All 42 project reports matched except elapsed time across 153 objects and 2,098,530 deposits. Six stock warnings and one narrow-tip hold remain. No visible window or printer was used.

## Build 351 trace Studio placements

The [placement reader](studio_face_routes.blood) collects object and component references while scanning the source XML. It resolves each listed item by root object ID and the zero-based occurrence in the original build. Each marked face follows all component paths to that item, including repeat references to the same child. Saved XYZ includes every component transform and the root placement, with a single unit conversion. These coordinates span Studio's virtual layout. They are unsuitable for direct printer movement.

The report counts all uses and retains up to eight per sampled face. It accepts up to 16,384 object definitions and 32,768 references for this diagnostic. Traversal stops at depth 32 or 100,000 visits. Broken references, a disabled instance that obscures the order, a cycle or an exceeded limit discard partial counts and preserve the local face evidence. Unresolved geometry can still have a known item with a null center. None of these diagnostics permits paint conversion.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'studio placement'` with the pinned toolchain. The [four tests](studio_face_route_checks.blood) exercise nested external components, repeated children, missing roots, disabled instances, cycles and linked items in two light-mode scenes. The public control marks one face and compares five saved centers over two plates to the averages of the original transformed vertices. The nested control counts 12 uses and retains eight.

For a larger control set `ENGINEERING_SLICER_LOCATOR_3MF` to a clean Studio assembly with one component level and a referenced first mesh in each model entry containing triangles. The test adds a synthetic seam to the first triangle of each such entry in memory. A local 752,432-face assembly across four plates reproduced all four saved centers within 0.0000001 mm. The focused inventory took 731 ms excluding fixture preparation and the full decoder. The five original local archives had no marked faces. All previous listing fields matched across their 12 plates and 1,866,236 triangles.

[Case 38](validation/everyday218/README.md#check-studio-import-diagnostics) verified eight placements of four source faces through matching CLI and MCP listings, including component translation before root rotation. The blocked input produced no output. The entire case took 349 ms in the development build and 321 ms in the signed bundle.

The integrated run passed 1,877 native tests with cached verdicts disabled in 139.73 s, including the four-plate inventory in 769 ms. The development and signed builds passed all 100 headless workflows in 71.86 and 71.61 s. All program and archive hash fields matched Build 350. CLI alone passed 63 with 37 skipped. Missing profiles left all 100 unavailable. A broken rail failed seven cases without archive hashes. The offline validator passed 25 tests and 31 kit checks. Reports from 42 saved projects matched except elapsed time across 153 objects and 2,098,530 deposits, retaining six stock warnings and one hold. Physical window use, genuinely painted user files and printing remain unverified.

## Build 352 inspect marked source meshes

The [import worker](studio_face_locations.blood) reuses the vertex lookup pass over the inflated XML for native Open. It captures [indexed display geometry](studio_mark_mesh.blood) only for meshes with a sampled mark. Standalone CLI and MCP listings still stop after resolving the referenced vertices. The read-only display cache belongs to the chooser and is discarded on Cancel. Conversion eligibility is unchanged.

The [source view](studio_mark_view.blood) has its own camera. It draws the selected triangle last, including when the face is occluded, and uses a cross for tiny projected triangles. Focus face aims along the triangle normal. The context can thin during movement. At rest the chooser limits stored geometry to 1,048,576 vertices and 2,097,152 triangle references across all meshes. The per-mesh triangle allowance starts at 1,048,576 and halves as more meshes need space. The selected triangles retain their three original positions independently of the sample. Too many vertices or invalid geometry can prevent preview. A projected bounding-box budget also limits overdraw on dense or heavily zoomed views.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'studio mark view'`. The [four checks](studio_mark_view_checks.blood) cover a light-mode chooser at 1080 and 1440 pt, pixel-identical return to the previous bed, navigation, focus changes, an occluded face, an unsampled mark on triangle 65,538 under a reduced test budget and a missing vertex. The background import uses a four-triangle public fixture by default. For a larger fixture set `ENGINEERING_SLICER_LOCATOR_3MF` as in Build 351, with one referenced mesh per model entry.

On the local four-mesh control, one synthetic seam per mesh left the original file untouched. An initial implementation retained 92,166 sampled triangles and rendered visible gaps. The indexed version retained all 752,432 triangles. Focused worker time changed from 1,490 to 1,807 ms. The four-frame check changed from 160 to 380 ms. The frame timings include pixel checks and writing one diagnostic PNG. Each comparison used a single run. Interactive frame rates remain unmeasured. The five unchanged, unpainted archives produced identical Studio listings to Build 351.

All 1,881 native tests passed with cached verdicts disabled in 141.25 s. The integrated mesh control took 1,844 ms to open and 302 ms to check all four frames without writing the PNG. The development and signed builds passed 100 headless workflows in 72.43 and 71.78 s. All program and archive hash fields matched Build 351. The CLI-only run passed 63 with 37 skipped. Missing profiles left 100 unavailable. A broken rail failed seven without archive hashes. The offline validator passed 25 tests and 31 kit checks. All 42 saved project reports matched except elapsed time, including one existing hold. Genuinely painted user projects, a physical-window review and printing remain unverified.

## Build 353 reviewed copies without Studio paint

The [native decision](studio_paint_copy.blood) binds one source plate to the chooser’s archive digest. The worker hashes the captured bytes before decoding. The CLI and MCP use the digest of their input and require an explicit opt-in. This path keeps the original inventory for the report. Only the two recognized paint flags change eligibility during indexed decoding. The assembly, layout, linked instances and editable writer use the ordinary whole-plate code.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'studio paint copy'`. The [five checks](studio_paint_copy_checks.blood) cover the light chooser at 1080 and 1440 pt, cancellation, stale input, incompatible assignments, layout errors, command options and an editable comparison. The last check defaults to the public two-plate model. For a larger run set `ENGINEERING_SLICER_LOCATOR_3MF` to a clean Studio project whose plates each pass whole-plate conversion without arrangement. The test adds a synthetic seam mark to the first triangle in each mesh file in memory and compares the editable archives for every plate.

On the four-plate control with 752,432 triangles, all 6,404,909 editable bytes matched. The clean conversions took 8,879 ms in total and the copies took 8,913 ms. These are single runs of native test code including serialization, excluding inventory, fixture creation, disk writes and slicing. Case 38 independently covers both seam and support marks through the release CLI and MCP. Its three-object plate matched the clean editable archive and the checked 30-layer program. The five unmarked local Studio listings were identical to Build 352.

The full uncached suite passed 1,885 tests in 137.62 s. After adding the larger comparison and sharing the fixture builder, the focused five passed, as did 102 tests matching `-k 'studio '` with the optional locator file unset. Development and ad hoc signed builds passed all 100 headless workflows in 74.82 and 72.05 s. Program and archive hash fields matched Build 352. The CLI passed 63 with 37 skipped. Missing profiles left 100 unavailable and a damaged rail failed seven without archive hashes. The offline validator passed 25 tests and 31 kit checks. All 42 saved reports matched apart from timing, including one hold and six warnings.

The import skips paint after review. It does not interpret painted regions. Real painted archives, physical window interactions and printing remain untested.

## Build 354 commanded feed and acceleration in Preview

The [motion trace](motion_trace.blood) now retains a 32-bit modal F value for each deposit in interactive X1C previews. It already stores M204 and travel events. This costs four additional payload bytes per deposit plus vector capacity, headers and per-layer maxima. The 4,364-deposit rail uses 17,456 bytes for the new feed entries. The trace stays out of the editable archive. A layer count mismatch or a missing model acceleration command disables the [command schemes](command_colors.blood). This avoids coloring the path with a planner startup default.

In the [viewport](viewport.blood) the deposit ordinal advances before object, feature and context filters. Dry segments do not consume ordinals. This also matters for a slider that stops halfway through the second object. Cached layer maxima let the renderer set a common scale across the plate without scanning every deposit each frame. Toggling travel changes which maxima participate. Event colors for wipe, prime and retract remain independent.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'command colors'` with X1C profiles. For optional headless PNGs follow the [commanded speed example](validation/everyday218/README.md#inspect-commanded-speeds). At the stock cooling target the first sparse layer tested showed only one feed color. With cooling slowdown off and a 55 mm/s outer wall, layer 24 contained 44 deposits. The focused in-memory run drew two feed colors in 29 ms and three acceleration colors in 28 ms. Each time covers one 1440 × 1080 canvas before compression. The PNGs matched the run before adding the missing-command guard and the adjacent Travel control. The in-memory scenes also clicked both schemes and Travel at window widths of 1120 and 1440 pt.

Cases 61, 68 and 69 read 18,166 print moves directly from the archives. All 70 selected high and low feeds agreed within 0.00003 mm/s. Case 91 checked nine M204 peaks, including initial and later travel. Separate isolated sessions opened local 140-layer and 899-layer plates with 319,832 and 210,733 deposits. After slicing, selecting each scheme and its print peak took 11–20 ms per live CLI call in one run. The speed peaks on the sampled layers were moves 883 and 6. Both acceleration peaks were move 1. These measurements include process launch and socket traffic. They exclude hardware input and display latency.

All 1,890 native tests passed with cached verdicts disabled in 101.46 s. The development and ad hoc signed builds passed the 100 headless workflows in 74.62 and 74.78 s. Program and archive hash fields matched Build 353. CLI-only passed 63 and skipped 37. Removing profiles made all 100 unavailable. The damaged rail failed seven without archive hashes. The offline validator passed 25 tests and all 31 kit checks. Five unmarked Studio listings and 42 saved project reports matched the prior build after excluding elapsed time from the reports. Six stock acceleration warnings and one existing hold remained. No on-screen interaction or physical printer motion was tested.

## Build 355 following motion warnings in a headless scene

The [motion findings](motion_findings.blood) reuse the audited M204 locations and existing command trace. The queue checks nine roles once for eligible stock projects. A focus request validates the trace against layer counts before selecting the recorded peak. The wipe lookup checks at most two layers because a retraction can straddle a layer change. It rounds XY and E to the same precision as the emitted program. An unknown start or a different peak leaves a layer-only destination.

With X1C profiles, run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'motion findings'` and [everyday218](validation/everyday218/README.md) with `--headless`. The tests use an in-memory light window at 1120 × 720 points. They include pre-deposition travel, a boundary wipe, missing measurements, rejected targets and a click through to Speed. The [history test](review_history_checks.blood) initially assumed only two findings on the supported ledge. CLI replay with and without support confirmed that the wall and acceleration readings persist while the support reading becomes unavailable.

In a separate headless session the unbounded coupon selected event 13 after move 6 on layer 32. Its 0.00135 mm retraction and XY feed of 9,547.055 mm/min give 67.928 mm/s using the rounded segment length. The [coupon workflow](validation/everyday218/motion.blood) independently calculates this rate and verifies 30 mm/s after limiting. A private 899-layer job selected part 2, layer 893, move 10 at 10,000 mm/s². One local run took 456 ms to slice, 1,105 ms to check, 21 ms to focus and 17 ms to reveal Speed, including client launch. Both navigation sequences kept zero undo entries.

All 1,893 native tests passed with cached verdicts disabled in 98.47 s. Development and ad hoc signed executables passed all 100 headless workflows in 74.53 and 74.27 s. Program and archive hash fields matched Build 354. Of 42 saved checks covering 153 objects and 2,098,530 deposits, six gained one stock warning each. All other fields except elapsed time matched. The prior hold remained. These tests measure offline command behavior only. On-screen usability, physical motion and print quality still require separate evaluation.

## Build 356 stepping through model motions in order

The [G-code slider](motion_sequence.blood) keeps the existing per-layer extrusion and event storage. An event's one-based position is its event number plus its preceding extrusion count. A binary search maps an unfiltered slider target back to an event or extrusion. The extrusion lookup still scans paths to find the object and stroke. Filtered navigation builds a temporary visibility mask and walks the active layer. There is no second full-program movement list. The tests distinguish coincident positions, multiple events after one extrusion, a leading lift, a trailing retract and a dry segment between two objects.

With the pinned tools and X1C profiles, run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'motion sequence'`, then the [headless suite](validation/everyday218/README.md#follow-the-nozzle-between-extrusions). The in-memory light scenes exercise the slider at 1120 and 1440 points, the wheel, arrow keys and direct entry. The [independent archive reader](validation/everyday218/motion_events.blood) verifies each of 34 positions on layer 100 of a 400-layer mixed plate. On another 899-layer local project a separate headless session accepted five live MCP commands. They switched to G-code order, stepped back from position 31 to 30 on layer 893, returned, selected 31 directly and left the mode with deposit 10 selected and zero undo entries.

The uncached native run passed 1,896 tests in 152.86 s. Development and ad hoc signed builds passed all 100 headless workflows in 75.87 and 75.86 s. The program and archive hash fields matched Build 355. Excluding elapsed time, all fields matched across 42 saved checks with 2,098,530 deposits. These checks cover single-spool model motion order. They do not measure elapsed printer motion, frame rate or physical input latency.

## Build 357 command text beside the selected motion

The [motion trace](motion_trace.blood) records the model command before progress reporting adds M73 lines. Each layer stores the command text in a byte buffer plus one 32-bit end offset per motion. This preserves signed extrusion, arc offsets, original decimal spelling and omission of modal feed words. The [five-row listing](command_window.blood) keeps active feed separate from the literal line. Missing or malformed text, rows over 192 bytes and inconsistent counts disable the listing for that layer. Motion navigation remains available. The saved-file viewer uses the archive's own indexed bytes.

With X1C profiles, run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'command window'`. The mixed plate kept 1,120,539 bytes for 40,782 commands, including 1,056 arcs. Archive readback and comparison of every command and feed took 33.63 ms in one focused run after indexing. The coupon kept 296,227 bytes for 9,918 commands. These payloads exclude container headers and spare capacity. The [independent reader](validation/everyday218/motion_events.blood) also checked five rows at each of the 34 positions on layer 100 and matched the wipe selection across live inspection, CLI and offline MCP.

For a memory comparison, open the same private 899-layer project in fresh `headless-studio` sessions in build order 356, 357, 357, 356, 356, 357. Use the [isolated test home](validation/everyday218/README.md), four Blood threads and the same profiles. Read status, verify headless mode, inspect, then slice with the matching target and revision. Inspect again and sample the child process using `ps -p "$pid" -o rss=` after 250 ms. With other tests running, post-slice RSS in KiB was 219760, 215536, 216384 for Build 356 and 238144, 240368, 242528 for Build 357. The median rose 23.4 MiB. Reported slice times were 419, 414, 460 ms and 447, 426, 418 ms respectively. Three samples per build are too few to isolate a small timing change. This is retained process memory at one point in time, with no peak or multi-plate measurement.

A [comparison privacy assertion](reference_review_checks.blood) caught generated commands in ordinary live inspection. The final build only returns the listing in G-code mode. Raw reference commands, paths and comments remain private. Five live MCP actions and five inspections on layer 893 distinguished a prime at step 30 from the deposition at 31, preserved the overlapping rows and confirmed that switching the mode off removed the listing.

The uncached native suite passed 1,900 tests in 97.56 s. Development and ad hoc signed executables passed 100 headless workflows each in 76.16 and 76.27 s. The program and archive hash fields matched Build 356. All fields except elapsed time matched across 42 saved checks and 2,098,530 deposits. No on-screen or printer behavior was tested.

## Build 358 arranging named groups

[Group packing](grouped_pack.blood) builds one rigid unit per named selection and one per loose object. A lock or pin anchors its entire unit for this operation. The solver tests individual rectangular footprints so that a loose post can fit between members. For each quarter turn, every moving and stationary pair excludes an open rectangle of XY translations. At each candidate X, a sweep of sorted Y intervals retains legal boundary contacts. The search tries two size orders and shares a budget of eight million interval steps. It can miss a feasible arrangement. [Replay](pack_plate.blood) checks the full rebased plate, including internal gaps, before committing one edit.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'grouped arrange'` with four threads. The [64-post case](grouped_pack_checks.blood) used 32 named pairs, a 4 mm gap and quarter turns. Packing and layout replay took 34.45 ms in one focused run. Undo and a second arrangement reproduced the same input identity. This excludes slicing, drawing and any file operation. Isolated light scenes at 1120 and 1440 pt exercised a click and checked selection order. The first run exposed loss of the second selected member after arranging.

A follow-up with the 400-layer mixed plate found a false rejection when subtracting and adding a decimal bed offset. Candidate bounds now use the existing rectangle packer's 0.00000001 mm numerical tolerance. The regression moves the coupon to (145, 185) mm on the plate with an 8 mm outer brim and two skirts. Grouping the rail and post keeps their 67.4 mm center offset. Both rotation policies restore the required 32.4 mm gap and produce byte-identical editable files. The checked result has 22,765 moves, 656 arcs and an isolated-wall warning. Repeating the arrangement without changes adds no history.

[Case 43](validation/everyday218/named_group.blood) independently verifies all three centers on a converted Studio assembly. It rejects an impossible gap, compares CLI and MCP project bytes, reads the archived result back and compares its program with live headless replay before Undo. All previous top-level case program and archive hash fields matched Build 357.

The uncached native suite passed 1,905 tests in 101.97 s. Development and ad hoc signed builds passed 100 headless workflows in 75.47 and 76.88 s under concurrent load. The offline validator passed 25 tests and the signed build passed 31 kit checks. On-screen input and physical printing remain untested.

## Build 359 grouped contour nesting

[Keep named groups](README.md#arrange-without-separating-a-group) tries the fast rectangular solver first. When it finds no layout, [grouped nesting](grouped_nesting.blood) tries translations derived from opposing edges, recesses and plate boundaries. A free assembly can turn in quarter turns, even with square bounds. Any lock or pin holds its group. With no fixed objects, the solver checks whether a common translation can clear the cutter, then centers the cluster. The final rebased plan must independently pass spacing and plate checks.

Each search shares a budget of 8,192 candidate translations, four million face charges and twelve million tree and face visits. Only sampled features propose translations. Acceptance uses every projected triangle of each potentially conflicting pair. Limited searches can miss feasible layouts. [Failure messages](pack_issue.blood) separate a search miss from incompatible fixed pairs, internal spacing conflicts and an unchanged layout. The contour fallback requires a standard single-spool SuperTack job with supports off, no skirt and Auto or no brim. Auto brim still needs a check after slicing.

[Case 64](validation/everyday218/README.md#nest-two-named-mounts) reproduces a Build 358 refusal with two 160 mm elbows and two 16 mm posts. Build 359 kept the first pair fixed and increased the minimum spacing from 2 to 4 mm. The independent validator used the known geometry of the two bars and the square post to check all six object pairs. CLI and MCP editable bytes matched. The fixed and half-turned arrangements produced distinct, independently checked 400-layer programs with 36,320 moves each. Live headless replay reproduced both results and the 63 mm refusal.

The first integration run exposed a three-coupon regression. A 40.01 mm request passed the XY projection with 40 mm horizontal and 1 mm vertical separation. The rear coupons reached Y 249 mm on the plate. The [independent nozzle audit](x1c_audit.blood) rejected a motion at printer Y 247.839 mm. The new group contour pass now reserves an extra 2.5 mm on each bed side and at the cutter for lifts. This covers twice the 1.217 mm helix radius plus rounding. The guard is conservative and can reject feasible layouts. The original 40.01 mm refusal test passes unchanged. Neither G-code generation nor the machine limits changed.

[Move the center coupon forward](validation/everyday218/README.md#check-a-diagonal-gap-at-the-rear-limit) by 4 mm. The closest corners now differ by 40 mm and 2.5 mm, giving about 40.07805 mm. The 40.078 mm project produced a checked archive with 40 layers and 21,282 moves. Its independent readback matched. The 40.079 mm request wrote no file.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'grouped arrange rotates' -k 'contour groups'`. With four threads the [focused test](grouped_nesting_checks.blood) measured 1.08 ms for fixed orientation and 3.34 ms allowing turns, one run each including the live edit and layout replay. This measures a small plate of low-triangle meshes. It excludes slicing and screen rendering. The uncached suite passed 1,910 tests in 98.10 s. Development and ad hoc signed builds passed 100 headless workflows in 77.91 and 78.30 s under concurrent load. All previous top-level program and archive hash fields matched Build 358. Physical display and printer behavior remain unverified.

## Build 360 nozzle lift clearance

[Three public coupons](validation/everyday218/README.md#check-lift-clearance) reproduce a rear-edge failure. The last model face was within bounds at plate Y249. A lift reached printer Y247.839 and failed replay. [Prepare](lift_clearance.blood) now reserves 2.5 mm in a separate estimate for circular lifts with a 1.217 mm radius. This changes neither the model envelope nor the generated motion. It can warn on valid jobs and miss risks from supports and unknown brims.

The Global panel skips the projected pair count. The new check walks each placement once, then solves the nearest translation only for a shortfall on a movable plate. Trying every cutter breakpoint takes quadratic time in the worst case. The board limit is 64 parts. The materialized plan must preserve each requested center and axis before a change enters history.

Moving all three centers by Y −2.5 mm produced a byte-identical editable project to positioning each part individually. Checked replay and archive readback agreed on 40 layers, 21,282 moves and 1,257 arcs. Both CLI and MCP produced the same project. The isolated shared document restored the warning after Undo and reproduced the corrected input after Redo.

Run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'lift clearance'` for four [headless checks](lift_clearance_checks.blood). With four threads the uncached suite passed 1,914 tests in 138.00 s. Development and ad hoc signed builds passed all 100 headless workflows in 78.99 and 78.20 s under concurrent load. The top-level program and archive hash fields matched Build 359 in every case. These are single wall-clock runs. Neither a physical display nor a printer was tested.

## Build 361 support and seam strokes

The [native brush](triangle_brush.blood) rasterizes source IDs at 1440 × 1080 using the viewport depth test. Hidden objects are skipped. Wrong-facing triangles and other instances occlude the selected copy. Each pointer segment sweeps a disk across the visible IDs, and the highlight shows the whole affected triangles. The sorted set becomes one edit at release. Escape and stale gestures discard it. [Case 71](validation/everyday218/README.md#verify-individual-triangle-paint) measures seam starts and tests support endpoints on either side of a diagonal independently of the viewport.

The first implementation rebuilt the ID buffer on mouse down. In a focused run on the 81,620-face housing this took 272.30 ms. The current implementation prepares it when the view settles, retains a 720 × 540 interaction image and checks the revision before reuse. The retained ID and interaction buffers occupy 7,776,000 bytes together. The temporary depth buffer adds 12,441,600 bytes while building the map. A byte per source triangle tracks the active stroke. These figures exclude the main framebuffer, history, renderer and allocator overhead.

```sh
build/everyday-acceptance --history-obj > build/recovery-housing.obj
ENGINEERING_SLICER_HISTORY_OBJ="$PWD/build/recovery-housing.obj" BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output -k 'triangle brush'
```

The [seven checks](triangle_brush_checks.blood) measured 265.12 ms for the housing map and 0.304 ms for 120 segments touching 443 triangles in one run. On the smaller Post a cached press took 0.021 ms and a brush redraw took 1.28 ms. These measurements exclude input delivery and presentation. A cold view can still delay the first stroke. A camera change or committed edit requires a fresh map. Painting stays at source triangle resolution and can miss subpixel faces.

With four threads the uncached suite passed 1,921 tests in 157.80 s. The development and ad hoc signed executables passed 100 headless workflows in 79.66 and 79.19 s under concurrent load. All previous top-level program and archive hash fields matched Build 360. Six additional checked archives matched independent readback. Naming both triangles on the Post or ledge produced identical editable bytes to the corresponding connected fill. Physical display and printer behavior remain unverified.

## Build 362 Prepare rendering

The [headless benchmark](validation/prepare362/README.md) separates drawing from RGBA conversion. On the M4 Max with four workers the 81,620-face housing took a median 32.0 ms to orbit and 75.9 ms to draw with seam picking ready, down from 130.8 and 465.6 ms in Build 361. At one worker those medians fell from 130.1 to 55.5 ms and from 459.8 to 133.4 ms. Avoiding the per-row vertex array, skipping empty spans, handling constant depth directly, writing RGBA by index and recording the winning face during drawing helped even without parallelism. The timings combine these changes.

[Prepare](prepare_models.blood) uses Blood task workers for interleaved rows. Each worker projects all triangles in source order, keeps just its own rows and returns them for serial assembly. This preserves depth ties and the phase of exclusion stripes. For eight workers at 1440 × 1080 the sum of the workers' color, depth and ID payloads is 24,883,200 bytes, with another 24,883,200 for the assembled canvas. Ordinary frames omit the 6,220,800-byte ID buffer in each set. These are buffer sizes only. Peak process memory, repeated projection cost and the effect of other work on the pool need measurement.

At eight workers, housing orbit p95 reached 28.3 ms before upload. Full housing brush p95 was 65.4 ms. The smaller rail still took 33.4 ms for that brush redraw. The test exercises a new view every sample. A stroke can reuse the existing view. A cold press can still build its own map. Preview and special drafts such as cuts and mirrors keep the serial drawing path. We did not measure mouse response or present a window.

The uncached native suite passed 1,926 tests in 213.75 s at four workers under concurrent load. This run took longer than Build 361's 157.80 s. The suite times were not isolated. The opt-in timing test ran separately, including a replay with the regenerated housing and the checked-in control. All 300 candidate frames and 150 maps across the three pool widths matched the reference. The development and ad hoc signed builds passed all 100 headless cases in 78.43 and 78.87 s. All recorded program and archive hash fields matched Build 361. The offline validator passed 25 tests and the bundle passed 31 kit checks. The CLI ran 63 cases and skipped 37. Missing profiles made all 100 cases unavailable and a damaged rail failed the expected seven cases. No printer was contacted.

## Build 363 G-code layer playback

The [playback controller](sequence_playback.blood) keeps one visible motion ahead in the window. It reuses the motion slider's deposit and event indices, filters, focus and exact command listing. A deadline advances one motion on an idle pass through the desktop loop. No list of the layer's merged motions is retained. The timer checks the window revision, layer and current position before advancing. An automatic step updates the window revision without recording another activity or creating an edit. The control is confined to single-spool X1C Preview.

The [focused tests](sequence_playback_checks.blood) supply timestamps directly to check the exact deadline, a late frame, filtered deposits and a layer with no visible motion. Light headless scenes at 1120 and 1440 points exercise Play, Restart, Pause, the rate buttons, Escape, scrubbing, a jump and Pause AI. The 11 tests below took 8.28 s on an M4 Max with Blood 0.0.28 and the local X1C profiles. Include the profiles to exercise the slicing tests.

```sh
BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'motion sequence' -k 'sequence playback' -k 'command window' -k 'feature guide'
```

[Case 57](validation/everyday218/README.md#follow-the-nozzle-between-extrusions) uses the real clock on the mixed plate. Both the development and ad hoc signed executables observed all 34 positions on layer 100. From Play after step 1 to the last step, 32 timed intervals at ten steps per second took 3,399 and 3,382 ms including the initial command and polling. Both stopped on the archived final line and preserved the checked program. Each run also checked 170 lines surrounding manual selections. A separate headless Post session used the CLI to slice and check the plate, MCP to start at one step per second and pause at step 2, then the CLI to restart. After waiting through another interval while paused the position and revision were unchanged.

The review rate limits how quickly the desktop advances. Drawing, polling and the cost of finding the next visible command can slow it down. With filters enabled the slider rebuilds its visibility mask when looking ahead. A whole dense layer at ten steps per second remains unmeasured. These results say nothing about monitor presentation or actual printer timing.

The uncached native suite passed 1,929 tests in 150.50 s. All 100 headless workflows passed in 82.07 s for the development build and 81.41 s for the signed bundle under concurrent load. Program and archive hash fields matched Build 362 for every case. The CLI passed 63 cases and skipped the 37 requiring an isolated scene. Missing profiles made 100 unavailable and a malformed rail failed the expected seven. The offline validator passed 25 tests and the bundle passed 31 kit checks. No visible window or printer was used.

## Build 364 Source coverage and patch clearance

The [first-layer sweep](contact_measure.blood) labels the model intervals and then the source intervals independently. Each pass intersects its runs with the other set in order. The second pass can find a completely missed source foot, even between two deposited piers. It reuses the same row geometry after dropping the first label table. Eight summaries of each kind go into the compact report. Preview keeps up to 4,096 of each kind per part. Coverage uses nominal beads at a pitch of 0.04 mm. The largest missed horizontal span depends on orientation. These observations cannot predict physical adhesion.

[Source region tests](contact_regions_checks.blood) reconcile connectivity, overlap and marker positions against an independent flood fill for all 512 source masks on a 3 × 3 grid with 16 bead masks each. A joined shape checks shifted cutter distance from sampled strips when the enclosing rectangle would report zero. Headless light scenes at 1120 and 1440 points test native buttons, navigation past rank eight, crosshair and clearance marker pixels, checked bytes, revision guards and exit from region focus. Run the 22 focused checks on a Mac with the X1C profiles.

```sh
BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'contact measurement' -k 'contact coverage' -k 'contact patches' -k 'bed footprint' -k 'source regions' -k 'feature guide'
```

### Project check times

On the M4 Max with Blood 0.0.28, release builds and four workers, the CLI reported these times in milliseconds. The median is sample 13 and p95 is sample 24 of 25 sorted observations. Both fixtures retained the same program digest across builds. Within each series all report fields other than elapsed time matched.

| Model | Build 363 median / p95 / max | Build 364 median / p95 / max |
|---|---:|---:|
| Tapered feet | 11.38 / 11.62 / 11.89 | 11.49 / 11.70 / 12.51 |
| ContactComb | 22.43 / 26.21 / 27.25 | 22.50 / 27.89 / 28.04 |

Generate [feet.3mf](validation/everyday218/README.md#inspect-two-missing-contacts) at 0.15 mm compensation. Use the same export command with `examples/ContactComb.obj` and destination `comb.3mf`. Build [363](https://github.com/brentyates/engineering-slicer/tree/ca3aa34a28ced88da32a87c29430ed32e89c0c3c) and 364 separately. With `BLOOD_THREADS=4`, run each executable's `check-project FILE --plate supertack` once per file to warm caches. Then alternate which build runs first in 25 pairs of fresh processes. Record `elapsed_ms` from each report. These are whole internal project checks. A single series on small parts cannot isolate the cost of the new pass or establish a bound on large plates.

On the tapered feet both builds exported byte-identical editable projects at each of 0.15 and 0 mm. Model coverage increased by 8.3638 mm² when compensation was removed, but two 1.60 mm² regions still had no overlap. The focused tests passed in 12.36 s. The uncached suite passed 1,934 tests in 157.98 s. All 100 headless workflows passed on both development and ad hoc signed binaries in 82.46 and 82.67 s under concurrent load. Program and archive hash fields matched Build 363. The CLI passed 63 cases and skipped 37. Missing profiles made 100 unavailable and a corrupt rail failed the expected seven. The offline validator passed 25 tests and the bundle passed 31 kit checks. No on-screen or printer tests ran.

## Build 365 Pause and immediate Resume

The window can handle several actions before it polls a background job. On [Build 364](https://github.com/brentyates/engineering-slicer/tree/66117bee934ebf3875ec68e84e5ddfac538c91a6) two [regressions](pause_jobs_checks.blood) reproduced with both commands delivered between polls. A queued AI Open replaced the active document. An already finished comparison marked the current preview exact. The comparison case exercises the internal worker with the AI flag set. Selecting a reference file stays local.

The window now retires the job when access is suspended. The worker stops cooperatively and a later Resume cannot publish the old result. An explicit cancellation keeps its original state. Absolute stage updates now use the same atomic compare and exchange as progress within an angle check. The test exercises writes after a stop and verifies that transitioning between stages preserves the stop signal. It does not force a thread switch inside the atomic update.

With Blood 0.0.28, four workers and the X1C profiles configured, run `BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'pause barrier'`. Five tests passed in 15.06 s. On a plate of 12 copies of [bolt-rail.obj](examples/bolt-rail.obj), the test observed the first active angle check at 2 ms. Pausing, resuming and finishing a new mesh check took another 23 ms. A local file comparison reached preview packaging at 2 ms. Closing the headless window and draining the worker took another 7 ms. Reopening the saved plate in a fresh session and checking it again reproduced the original program hash. These are individual observations during concurrent validation. The measurements exclude any native window presentation and do not establish latency under sustained memory pressure.

Both the development executable and the ad hoc signed copy passed all 100 [headless workflows](validation/everyday218/README.md) in 81.97 s and 82.24 s respectively. Case names and hash fields matched Build 364 throughout, including 84 populated program hashes and 58 archive hashes. The CLI alone passed 63 cases and skipped 37. With missing profiles all 100 reported unavailable. A damaged rail input failed the seven expected CLI cases without an archive hash. The offline validator passed 25 tests and the kit passed 31 checks.

The full uncached native suite passed 1,939 tests in 156.90 s. All checks ran headlessly without printer access.

## Build 366 Drag to a plate tab

The Move tool used to hide the other tabs while a part was in motion. [Plate drops](plate_drop.blood) now read the last drawn tab rectangles from the Blood scene. A pointer captured by the bed can travel outside it. On release, the window checks the final position, modifiers, source target, revision and destination key before calling the [same transfer code](transfer.blood) used by the live commands. Layout and clearance checks run on release. Hover checks the destination settings, part count and whether the source would become empty.

With the pinned Blood 0.0.28 toolchain and X1C profiles configured, use the following command from the repository root.

```sh
BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'plate tab drop' -k 'plate strip' -k 'plate transfer' -k 'transfer geometry' -k 'plate drag' -k 'selection movement' -k 'box selection' -k 'move handle' -k 'guide' -k 'feature inventory'
```

The 34 focused tests passed in 21.82 s during a concurrent release build. Six [new tests](plate_drop_checks.blood) exercise the gesture. At 1120 × 720 and 1680 × 720 the selected pair moved together from two plates with three rails each to one with one rail and another with five. After a workspace round trip, Undo restored both input identities and Redo reproduced the destination. The compact six-tab case picked the fifth tab from the visible range. The Option case injects a modified viewport event. Physical modifier delivery, gesture comfort and display latency still need a Mac walkthrough.

A 210 × 212 × 1 mm slab left too little room for a rail at 165% scale. Both layouts and the destination review survived the refusal. Prepare clears the source review before a drag starts. Checking the unchanged source again reproduced its prior program hash. The live [transfer workflow](validation/everyday218/transfers.blood) separately rejects an out-of-order selection, replays the 30-layer destination and 20-layer source and verifies paired undo.

The uncached native suite passed 1,945 tests in 162.39 s. Development and ad hoc signed executables passed 100 headless workflows each in 82.50 s and 81.66 s. The transfer case took 747 and 728 ms respectively, including its replay checks. All case names and hash fields matched Build 365, including 84 program hashes and 58 archive hashes. The CLI passed 63 cases and skipped the 37 headless cases. With missing profiles all 100 reported unavailable. Damaging the rail produced the seven expected failures without archive hashes. The offline validator passed 25 tests and the kit passed 31 checks. These runs overlapped and used no visible windows or printer connection.

## Build 367 Selective workspace recovery

[Save plate](recovery_plate_copy.blood) takes the tab visible in the recovery preview and writes a one-tab version 3 workspace. It walks the validated move log and keeps the contiguous history on each side of the cursor until the next edit involving another plate. The copy uses the existing mesh remapping, size limits and verified staging path. Losing a shared move halfway through an Undo would duplicate or remove parts. The full checkpoint keeps those moves intact.

From the checkout, use the pinned Blood 0.0.28 compiler, the [everyday runner](validation/everyday218/README.md), the installed X1C profiles and a private temporary directory. Set `ENGINEERING_SLICER_TEST_EXECUTABLE` to the absolute path of the compiled release. Generate the housing with `build/everyday-acceptance --history-obj` and set `ENGINEERING_SLICER_HISTORY_OBJ` to its absolute path. The interruption tests return early without the executable, the X1C profiles or the required geometry. Check for both interruption messages in the output.

```sh
BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'recovery' -k 'plate transfer' -k 'plate tab drop' -k 'window save' -k 'workspace save' -k 'native exports' -k 'save in place' -k 'desktop close' -k 'verified save'
```

The 84 focused tests passed in 13.14 s. At 1120 and 1440 points, [a three-tab workspace](recovery_plate_copy_checks.blood) retained one independent Undo and one Redo between two shared moves. After restoring the full checkpoint both moves replayed across their original plates. Cancel, stale requests, existing destinations, a competing file created after the panel, failed writes and a pending close were exercised with in-memory dialogs. The save leaves the open document’s original destination and unsaved edits intact. A headless child rejected the live command to save a recovered plate.

Two interruption tests exercised the release executable in private homes. After [stopping an eight-post slice](recovery_interruption_checks.blood), the separately saved plate produced the same checked program as the restored workspace and the independent 3MF control. After [interrupting the recovery writer](recovery_staging_checks.blood), the last verified four-tab checkpoint yielded two linked instances of an 81,620-face housing. The one-tab copy preserved 36 Undo and 12 Redo steps. Jumping to both ends reproduced their input hashes.

The initial synchronous extraction took 1,517 ms before control returned to the window. The background version took 0.24 ms to queue the same copy, including the in-memory panel reply. The test then clicked Previous, opened history and drew the other housing preview with the writer still running. That frame completed 121.95 ms after the save request. The verified file completed at 1,534 ms. These single observations measure when the window could respond. They exclude human interaction, native presentation, slow disks and physical power loss.

The full uncached run passed 1,948 tests in 152.17 s. That run queued the housing in 0.24 ms and drew the second preview at 122.91 ms while the worker was active. Verification finished at 1,553 ms. The development executable and the temporary ad hoc signed copy passed 100 headless workflows apiece in 82.01 s and 82.61 s. All case names and hash fields matched Build 366, including 84 program hashes and 58 archive hashes. CLI alone passed 63 cases and skipped 37. Missing profiles returned 100 unavailable cases. A damaged rail failed the expected seven cases without an archive hash. The offline validator passed 25 tests and the kit passed 31 checks. Runs overlapped. No visible window or printer was used.

## Build 368 G-code playback across layers

[Playback](sequence_playback.blood) keeps one upcoming layer and motion in the window. At the end of a layer it can look for the next visible command using the existing motion trace and path filters. The selection changes only on a timer tick or an explicit command. No merged plate-wide motion list is built. Looking through a long run of fully hidden layers still takes synchronous work. Its worst-case latency remains unmeasured.

Use the same pinned compiler, profiles and fixtures as Build 367. Run the following from the checkout and look for four `Layer playback` messages. The tests with real sliced geometry return early if the profiles are missing.

```sh
BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'playback' -k 'sequence' -k 'motion event' -k 'layer slider' -k 'preview jump' -k 'live inspection' -k 'layer range'
```

All 23 focused tests passed in 6.01 s. Light in-memory scenes at 1120 and 1440 points exercised the new toggle alongside Pause, Play, Restart, Escape and the speed controls. [Deterministic timer tests](playback_layers_checks.blood) checked a hidden support layer, an incomplete trace, a delayed frame, Pause AI and two boundaries on a checked post. The fixed lower handle stayed at 88 on the first crossing. Single followed the second crossing to layer 102. The checked program, content revision and undo depth stayed unchanged.

Both the development executable and an ad hoc signed copy passed all 100 [headless workflows](validation/everyday218/README.md) in 84.15 s and 82.88 s respectively, with other tests running concurrently. In case 57 the client observed all 34 steps of layer 100 on each run. Resuming through the final step took 3,389 and 3,367 ms including polling. After enabling Across layers the timer advanced to layer 101 and the paused command matched the first motion in the archive. The 100 case names and program and archive hash fields matched Build 367 on both runs.

The full uncached suite passed 1,950 tests in 164.43 s. All 25 offline validator tests and 31 kit checks passed. CLI-only execution passed 63 cases and skipped the 37 that use a scene. Missing profiles made all 100 unavailable. A damaged rail failed the seven expected CLI cases without archive hashes. The runs used no visible windows or printer connection. Physical controls, display timing and printed results remain unverified.

## Build 369 Drag objects to any plate

[Object name input](object_drag.blood) waits for five points of movement before treating a press as a drag. It holds the source target, revision and row bounds. The Objects panel keeps its visible controls during capture so a redraw does not move the pressed name. [Plate targets](plate_drop.blood) use measured rectangles including the numbered destinations added during capture. The release rechecks the source and destination before staging a transfer.

Use pinned Blood 0.0.28, local X1C profiles and the Build 367 fixture setup. Look for four `Object row drag` lines and the existing full-destination refusal in the log.

```sh
BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'plate tab drop' -k 'object row' -k 'transfer' -k 'object menu' -k 'print participation' -k 'object visibility' -k 'named selection'
```

All 45 focused tests passed in 8.53 s. [Light in-memory scenes](object_drag_checks.blood) at 1120 and 1680 points showed 11 destinations from the sixth tab. Both runs moved two linked rails to plate 12, reopened the workspace and checked paired Undo and Redo. A short click, the adjacent print, visibility and selection buttons, Control-click, Escape, lost capture, a missed tab, Pause AI and stale releases were checked separately. The Option release test supplied the modifier to the Blood input handler and verified destination-only undo. Physical pointer and keyboard behavior remains untested.

The development executable and ad hoc signed app each passed all 100 headless workflows in 83.88 s and 83.41 s respectively. The 84 program hashes, 58 archive hashes and linked post transfer results matched Build 368. That transfer workflow exercises the shared document operations. The pointer coverage comes from the separate scene tests. CLI alone passed 63 cases and skipped 37. Missing profiles made all 100 unavailable and a damaged rail failed the expected seven cases without producing archive hashes. The offline validator passed 25 tests and the kit passed 31 checks.

The full uncached run passed 1,953 tests in 158.10 s. Timings overlap with other validation runs. No visible window or printer connection was used.

## Build 370 Empty workspace tabs and paired transfers

[Workspace version 4](plates_archive.blood) retains zero-object revisions in the same checked envelope as populated tabs. This includes the starting point of the first import, an empty destination after a paired Undo and meshes used only by Redo. The decoder allows an empty revision only inside version 4 and checks the active index, settings, edit metadata and complete history before adoption. A standalone checkpoint still requires a model. The encoder keeps versions 1–3 for workspaces without empty steps.

Run with the Build 367 fixtures, release executable and X1C profiles. Use pinned Blood 0.0.28 and check for seven `Blank tab` lines. The cross-surface replay test requires the printer profiles.

```sh
BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'blank' -k 'empty plate' -k 'workspace' -k 'plate strip' -k 'plate tab drop' -k 'object row' -k 'slice all' -k 'slice selected' -k 'checkpoint' -k 'recovery' -k 'plate transfer' -k 'live inspection'
```

The 141 focused tests passed in 35.81 s. [Blank tab tests](blank_tabs_checks.blood) used an in-memory Objects drag at 1120 points and a bed drag at 1680. Both created a tab during the drop, reopened a paired move, undid back to an empty bed, reopened again and replayed the exact layout. The tests also checked a workspace started with no models, a first import, selective batch checks, recovery, a one-tab blank workspace, rejection of invalid metadata and a stale request. With the empty tab selected between two populated plates, the window, CLI and MCP agreed on the program hashes for plates 1 and 3.

Both executables passed the 100 [everyday workflows](validation/everyday218/README.md) headlessly. Development took 83.50 s and the ad hoc signed copy took 83.57 s. In the extended [linked-post case](validation/everyday218/transfers.blood), the client reserved tab 3 and requested Slice all. The window reused both existing checks and left tab 3 empty. A linked pair moved there, Undo restored the blank state and Redo reproduced the input digest. The other plate retained its checked program. All 84 program hashes and 58 archive hashes in the corpus matched Build 369. CLI alone passed 63 and skipped 37. Missing profiles made 100 unavailable, and a damaged rail failed the expected seven without archive hashes. The offline validator passed 25 tests and the kit passed 31 checks.

The full uncached run passed 1,959 tests in 163.63 s. Validation jobs overlapped. The native control checks ran in memory. Hardware gestures and physical printing remain unverified. Older readers cannot open version 4.

## Build 371 Reorder objects within a plate

[Object order](object_order.blood) moves the selected instances as one block in the original list order. The first selected row is the anchor. The operation reuses the mesh pool, recalculates offsets against the new layout and verifies XY centers to 0.0000001 mm and unchanged axes before publishing one history step. Checkpoint version 12 distinguishes a full permutation from the earlier increasing lists of surviving rows. The ordinary editable project needs no extra fields.

Use pinned Blood 0.0.28, the Build 367 fixtures, local printer profiles and a release executable. Look for five `Object order` lines in the focused test log. The [tests](object_order_checks.blood) include headless input at 1120 and 1680 points, an unselected name dragged without an intermediate pointer move, a reversed selection, linked and independent instances, cancellation, stale edits and recovery.

```sh
BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'object order' -k 'object row' -k 'history' -k 'plate tab drop' -k 'visibility' -k 'object menu' -k 'selection' -k 'workspace' -k 'assembly edits' -k 'plate transfer' -k 'blank tab'
app=build/development/engineering-slicer
steps='[{"action":"object-order","value":"1:2"}]'
"$app" export examples/bolt-rail.obj --add examples/step.obj --orientation z --plate supertack --machine x1c --limit-flow true --limit-wipes true --plate-actions "$steps" -o reordered.3mf
"$app" plan reordered.3mf
```

The release and ad hoc signed executables wrote identical editable archives, SHA-256 `c281e3fdb444899d3fb476930bb4659d8e066c01cc7d882cf5b2c9ab2d889ebd`. Both reopened the step first at (128, 141) mm and the rail second at (128, 120) mm. The initial plan had the same centers in reverse order.

The 194 focused tests passed in 17.81 s. Development and signed copies passed all 100 [everyday workflows](validation/everyday218/README.md) headlessly in 84.06 s and 83.11 s. The program and archive hash fields and transfer results matched Build 370 for every case. The new order checks run in the Blood suite separately from that unchanged corpus.

The uncached suite passed 1,964 tests in 156.89 s. Validation jobs overlapped. All 25 offline validator tests and 31 kit checks passed. CLI mode passed 63 cases and skipped 37 scene cases. Missing profiles returned 100 unavailable results. Damaging the rail fixture produced the seven expected failures without archive hashes. The tests used in-memory windows and temporary files throughout. Physical gestures, auto-scrolling and printer behavior remain unverified.

## Build 372 Long object lists

[Scrolling](object_scroll.blood) uses the presented sidebar bounds and the Blood scene's precise wheel input. Pointer capture can report the original rectangle after a name leaves the viewport. While visible, the captured name can also move by the measured scroll offset. The handler checks the panel size and position and retains the target and revision guards. Scroll ticks refresh the insertion arrow without scheduling a new bed render. Explicit selection queues one request to reveal the anchor after layout.

Run with pinned Blood 0.0.28, the Build 367 fixtures, local X1C profiles and the current release. Use a fresh directory for the three archives. Look for seven `Object scroll` lines in the test output.

```sh
BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'object order' -k 'object row' -k 'history' -k 'plate tab drop' -k 'visibility' -k 'object menu' -k 'selection' -k 'workspace' -k 'assembly edits' -k 'plate transfer' -k 'blank tab' -k 'object scroll' -k 'box selection' -k 'navigation' -k 'drag' -k 'pause barrier'
app=build/development/engineering-slicer
dir=$(mktemp -d)
steps='[{"action":"rename-object","value":"First step"},{"action":"select","value":"64"},{"action":"rename-object","value":"Last step"}]'
"$app" export examples/step.obj --copies 64 --orientation z --plate supertack --machine x1c --limit-flow true --limit-wipes true --plate-actions "$steps" -o "$dir/original.3mf"
"$app" export "$dir/original.3mf" --plate-actions '[{"action":"object-order","value":"64:1"}]' -o "$dir/reordered.3mf"
"$app" export "$dir/reordered.3mf" --plate-actions '[{"action":"object-order","value":"1:64"}]' -o "$dir/restored.3mf"
cmp "$dir/original.3mf" "$dir/restored.3mf"
```

The [in-memory tests](object_scroll_checks.blood) moved #1 below #64 and back. With a simulated 40 ms clock step, the 1120-point window needed 64 scroll frames down and 50 up. At 1680 points with the Plates strip open, the counts were 65 and 52. These counts describe the input simulation. Actual scrolling speed and trackpad feel on a Mac remain unmeasured. The tests also covered direction changes, capture loss, Escape, Pause AI, stale targets, selection follow and a paired transfer after scrolling.

Both the development executable and an ad hoc signed copy restored the original archive exactly. Reopening each file with `plan` confirmed a single shared source and unchanged centers, translations, angles, axes, sizes, scales and turns across all 64 instances. The initial and restored SHA-256 was `a71cd2dc73955fc3a70834685aa55c5ab7f824f296a1116922eb7b64ba39e30f`. The intermediate file yielded `33d85f1aa92d062a0a8319d7322386d71e3e90ca240768f3375f68bfd9d88345`.

The 225 focused tests passed in 32.87 s. All 100 [everyday workflows](validation/everyday218/README.md) passed with development in 83.92 s and the signed copy in 83.22 s. Program and archive hash fields and transfer results matched Build 371. These jobs overlapped other checks.

The uncached suite passed 1,968 tests in 160.25 s. All 25 offline validator tests and 31 kit checks passed. CLI mode passed 63 cases and skipped 37 scene cases. Missing profiles made all 100 unavailable. Damaging the rail fixture produced seven expected failures without archive hashes. All checks stayed headless and offline. No physical printer was involved.

## Build 373 Add recovered tabs to an edited workspace

[Recovery](recovery_add.blood) follows all retained move links from the previewed tab, including moves that can be redone. It checks the selected desks and open workspace against the save budget before transferring ownership. In file order, each incoming desk gets a new key. Paired moves refer to those keys and keep their step numbers. The list operation remembers the incoming serial and history cursor for each desk. Undoing a new edit leaves a new redo branch, so even a return to the original step cannot silently discard those edits through list Undo.

Use the Build 367 temporary fixtures, release executable, public housing and X1C profiles with pinned Blood 0.0.28. Look for seven `Recovery add` lines. The writer interruption and three-plate replay need their fixtures to run.

```sh
BLOOD_THREADS=4 BLOOD_JOBS=4 BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'recovery' -k 'plate transfer' -k 'plate list' -k 'plate delete' -k 'workspace' -k 'plate copy' -k 'multiply' -k 'append' -k 'blank tab' -k 'live access' -k 'live identity' -k 'plate group' -k 'slice all'
```

[Native scene checks](recovery_add_checks.blood) used in-memory windows at 1120 and 1680 points wide. The initial sidebar placement pushed the detail pager below a 720-point viewport. Moving the actions above the preview restored access to the pager. Tests clicked both the one-plate and all-plate actions and checked the bounds of the buttons and bed. Additional cases joined tabs 1, 3 and 4 around a past move and a future move, preserved an unrelated pair and marked plate, and checked refusal at the tab limit and after a stale click. The original recovery file stayed byte-identical.

A three-plate run preserved two verified results and sliced the recovered plate. The saved workspace replayed with matching program hashes through the CLI and MCP. The recovered plate produced `A120A9849767BD1664CEE69BFD3E66200852D862F676FA02E8398AD3BF22C22A`. This comparison checks agreement between the three interfaces on local output. Physical printing remains untested.

In the [interrupted writer case](recovery_staging_checks.blood), an edited project gained the fourth tab of the last verified workspace. Reopening the combined file retained the original edit plus two instances sharing one 81,620-face housing. The recovered history reached both endpoints with 36 Undo and 12 Redo steps retained. The synchronous addition after the preview loaded took 3.16 ms in the focused run. This excludes checkpoint decoding and the later verified save. Larger groups of distinct meshes still need memory and latency measurements.

The focused run passed 118 tests in 19.60 s and the full uncached run passed 1,973 in 158.92 s. The development and ad hoc signed executables passed all 100 [everyday workflows](validation/everyday218/README.md) in 84.16 s and 83.86 s. The recorded program and archive hashes and transfer results matched Build 372. The new recovery tests run separately from the unchanged everyday corpus. All 25 offline validator tests and 31 kit checks passed. CLI mode passed 63 and skipped 37 scene cases. Missing profiles made 100 cases unavailable. A damaged rail produced seven expected failures without archive hashes. Runs overlapped and stayed headless.

## Build 374 Inspect individual isolated wall spans

The [wall browser](wall_browser.blood) captures nonempty isolated intervals where the existing contact sampler closes them. Only the interactive review paths request this index. The reopened program is split into layers once for the index. On each affected layer, a complete alignment check precedes a forward walk through deposits and sites. This lets multiple intervals share an arc ordinal. Layers without a verified match retain geometric markers with no move or part. Navigation uses the saved data without another replay.

The list retains up to 4,096 entries and 65,536 trace segments. A later record can replace the last entry. Strict greater-than selection preserves the earliest tie. The original longest trace and report remain independent of the browser. The [headless tests](wall_browser_checks.blood) exercise both limits and compare two checked programs byte for byte before and after browsing. The compiler caught a borrowed test site held over a mutable view action. Copying the two expected sites in the test separated them from the changing workspace.

Use pinned Blood 0.0.28, four threads and jobs, the Build 367 fixtures and the X1C machine profiles. Check both `Wall span` lines to verify that the profile-dependent tests exercised the rails.

```sh
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'wall span' -k 'wall contact' -k 'isolated' -k 'wall layer' -k 'opening' -k 'project check' -k 'review queue' -k 'review settings' -k 'live inspection' -k 'flip' -k 'plate review'
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360
build/everyday-acceptance --headless "$PWD/build/engineering-slicer"
build/engineering-slicer live find wall-span
```

Two equal Z-up rails produced 12 spans with 960 trace segments. Span 9 was the longest. In a 1120 × 720 headless light window the test clicked Next and Prev, then walked all 12 numbers through parsed live steps. The lengths summed to the full isolated length within 0.001 mm. With the second copy at 75%, a background check produced 12 sites across layers 16 and 21. The red overlay followed the active part and layer. Pausing refused external navigation and a process edit invalidated the index. CLI discovery and the MCP `slicer_find_commands` response matched.

The 72 focused tests passed in 18.14 s. All 100 everyday workflows passed in 83.90 s on the development executable and 83.80 s on the ad hoc signed copy. Program and archive hash fields and transfer results matched Build 373. All 25 offline validator tests and 31 kit checks passed. CLI mode passed 63 and skipped 37 scene cases. Missing profiles made all 100 unavailable. A corrupt rail produced the seven expected failures and no archive hashes for those cases. Timings include concurrent checks and do not measure per-click latency.

The uncached native suite passed 1,976 tests in 160.83 s. All scene checks were headless. Physical gestures and printed wall quality remain untested.

## Build 375 Explain speed on a selected extrusion

[Speed detail](speed_detail.blood) uses the input, finish and flow values from the same rate calculation as the G-code writer. Path planning records the source of an overhang target through clipping, smoothing and arc fitting. A ramp or a fit that combined multiple sources links to the general control. This avoids inferring a setting by matching a speed. A single-spool estimate retains one byte per deposit for the final feed decision, plus vector overhead. A temporary byte vector and layer endpoints are also live when attaching the data. Only matching layer and deposit counts qualify. The reader supplies the commanded speed independently. Missing evidence leaves the adjustment unknown.

Use pinned Blood 0.0.28, four threads and jobs, the Build 367 fixtures and X1C profiles. Check for all five `Speed detail` messages because some cases require profiles.

```sh
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'speed detail' -k 'command colors' -k 'overhang' -k 'cooling' -k 'speed ' -k 'flow ' -k 'finish circle' -k 'support feed' -k 'wall limit' -k 'motion trace' -k 'live inspection' -k 'acceleration' -k 'preview legend'
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360
build/everyday-acceptance --headless "$PWD/build/engineering-slicer"
```

The [native tests](speed_detail_checks.blood) clicked the setting link in four color schemes at 1120 × 720 and 1440 × 900 using headless light windows. A ramp with Full overhang and Bridge both set to 50 mm/s retained distinct sources. The coupon had 7,096 deposits and two final flow reductions. The post slowed from 159.117 to 27.967 mm/s for cooling. Separate experimental cases identified 3,972 support deposits and 81 local finish deposits capped at 30 mm/s.

An isolated `headless-studio` process opened `examples/SpeedRamp.obj` with Z up, SuperTack and both motion limits enabled in a dedicated test home. The CLI set `overhang-full=9`, sliced, checked the project and selected `speed-low overhang`. Live inspection reported 9 mm/s on layer 52, move 13. MCP `slicer_live` opened the field with `speed-setting` and rejected a repeated request at the old revision. MCP `slicer_inspect` returned the same speed detail, undo depth, content revision and approval. The checked program hash was `AD52BDEBFA2BDE1B5BF3DB2A6DA48463B5A4437D930903CD5A9AFD16C91D52CC`.

The first full run exposed a layout regression. The new breakdown pushed the stock acceleration button below the clickable area in the tapered-tip case. Moving the warning above the detail put **Enforce at defaults** at Y 572 and the detail at Y 605. The [updated test](acceleration_review_checks.blood) checks bounds and clicks the button at both window sizes. The 90 focused tests passed in 18.39 s after the fix.

For a small performance comparison, start fresh headless processes with separate test homes, four Blood threads, and `examples/bolt-rail.obj --copies 12 --orientation z --plate supertack --limit-flow true --limit-wipes true`. Alternate the build order for five pairs beginning with 374. Run live Slice and record `slice_job.elapsed_ms` and `ps -o rss=` for the child 250 ms after the response. Both builds used the same input hash and 40 layers. Build 374 took 106–119 ms with a median of 112 ms. Build 375 took 108–113 ms with a median of 111 ms. Median resident snapshots were 120.28 and 118.13 MiB respectively. These are concurrent-load observations of the entire process. The overlapping ranges do not establish a performance change or peak memory usage.

The corrected development executable passed 100 everyday workflows in 84.43 s and an ad hoc signed copy passed them in 83.81 s. Program and archive hash fields and transfers matched Build 374 for all 100. The CLI alone passed 63 and skipped the 37 scene cases. Missing profiles made all 100 unavailable and a damaged rail caused seven expected failures with no archive hashes. All 25 offline validator tests and 31 kit checks passed. The runs overlapped other checks. They do not isolate the CPU or memory cost of recording feed decisions.

The uncached native suite passed 1,981 tests in 109.18 s after the layout correction. All scenes were headless. Physical mouse interaction and nozzle motion remain unmeasured.

## Build 376 Inspect the X1C nozzle path

[Motion replay](x1c_audit.blood) keeps two [sites](nozzle_paths.blood) while it checks rounded printer XY commands. The linear cutter check also measures where the two signed axis distances are equal. For arcs the card labels the conservative quadrant bound used by replay. A failed motion check retains only diagnostic geometry and counts through the rejection. It supplies no complete trace, timing or export permission.

Use the pinned Blood 0.0.28 toolchain, four threads and jobs, Build 367 fixtures and X1C profiles. Look for the three `Nozzle path` lines to confirm the profile-dependent case ran.

```sh
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'nozzle path' -k 'lift clearance' -k 'X1C arc' -k 'motion audit' -k 'command colors' -k 'motion event' -k 'speed detail' -k 'project check' -k 'replay' -k 'checked export' -k 'layer lift'
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360
build/everyday-acceptance --headless "$PWD/build/engineering-slicer"
```

The [headless tests](nozzle_paths_checks.blood) clicked **Show path** at 1120 × 720 and 1440 × 900, checked red path and gold boundary pixels in both render sizes and exercised all four rectangular limits, a diagonal cutter crossing, a tangent and a conservative arc rejection. Reproduce the [three-coupon setup](validation/everyday218/README.md#check-lift-clearance) in an isolated `headless-studio` home. Slice and send `nozzle-path nearest`, return to Prepare and apply `shift-lifts`. Slice and check again. Send `nozzle-path` with value `lift` through live MCP using the current target and revision.

The isolated session measured −0.839 mm before the correction and +1.661 mm afterward. The CLI reached the rejected circle and MCP selected event 1119 of 1119 on layer 40 after deposit 1422. A stale repeat was rejected. The checked program digest, content revision and Undo count survived the view change.

The first pass added diagnostic data to the embedded motion JSON. That changed 58 archive hashes across 100 workflows and failed five offline kit comparisons and the frozen archive test. Removing the derived field from the sidecar restored the prior bytes. A test now checks field absence and independently replays the archive to recover the same clearance report.

The corrected executable passed 100 headless workflows in 84.05 s. The ad hoc signed copy passed them in 84.01 s. Both matched Build 375 for program hashes, archive hashes and transfers. The CLI alone passed 63 with 37 skipped. A missing profile directory yielded 100 unavailable cases and a corrupt rail yielded seven expected failures without archive hashes. All 25 validator tests and 31 offline kit checks passed.

The signed and development runs agreed on 363 populated SHA-256 fields, including the two versioned workspace hashes. All 361 other fields matched Build 375. A separate three-plate assembly comparison found only the three embedded build numbers and the resulting file checksum differed. The final uncached native run passed 1,983 tests in 105.32 s, including the 76 focused cases. All UI checks were headless. No physical nozzle clearance, print or display was tested.

## Build 377 Allow rotation when multiplying copies

The [active plate search](fit_copies.blood) keeps originals fixed. For each set it first tries the current orientation, then the three other quarter turns if permitted. Each attempt uses the existing rectangle and eligible projected mesh checks. A second pass can try 90° first when earlier placements blocked a later copy. The [new plate planner](multiply_layout.blood) compares a fixed layout with a second packing pass that can turn rectangular bounds by 90°. Each set keeps its internal layout. The planner favors a complete fit and then fewer tabs. A complete fixed layout wins a tie. These are bounded searches and can miss a better packing.

Use the pinned Blood 0.0.28 toolchain, four threads and jobs, Build 367 fixtures and X1C profiles. Run the [everyday suite](validation/everyday218/README.md) from the root with the Build 377 executable.

```sh
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'fit copies' -k 'multiply' -k 'rotating copies' -k 'pack ' -k 'rigid' -k 'nesting' -k 'transfer'
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360
build/everyday-acceptance --headless "$PWD/build/engineering-slicer"
```

The [headless light windows](copy_rotation_checks.blood) at 1120 × 720 and 1440 × 900 exercised the rotation control, preview invalidation, Add and Undo. A locked elbow beside a post initially could not accept another copy. The search fit two at 180° and 270° with at least 2 mm of mesh clearance. The test checks preservation of seam paint, wall and infill overrides and the original lock. An asymmetric named pair kept its relative placement through a 90° turn.

For a batch check, start a private headless session with [PanelStrip.obj](examples/PanelStrip.obj) opened Z up, SuperTack and both motion limits. On the original one-tab workspace, call `live plate-plan` with the same target and revision and the three values below. Each elapsed time is one CLI round trip with the server already running. Includes client launch and JSON. Other tests were running concurrently.

| Request | Objects placed in the preview | Free tabs used | Shortfall | Elapsed |
|---|---:|---:|---:|---:|
| `44:1` | 33 | 11 | 11 | 23 ms |
| `44:1:rotate` | 44 | 11 | 0 | 16 ms |
| `45:1:rotate` | 44 | 11 | 1 | 22 ms |

Neither shortfall exposed an applicable layout. The calls left the target, revision and Undo count unchanged. In another isolated session the CLI and live MCP returned identical plans for `fit-plan 3:1:rotate` around a locked panel at X 90, Y 128 mm and `plate-plan 4:1:rotate` after Undo. MCP applied each change and rejected stale repeats. The four-panel program matched [case 101](validation/everyday218/fit_copies.blood) with six layers and 16,994 moves. The case also verifies that both offline tools refuse infeasible requests without creating files and produce the same editable project bytes for a complete fit.

All 62 focused tests passed in 13.46 s and all 1,989 uncached native tests passed in 167.07 s. The 101 headless workflows took 85.50 s in the development executable and 84.79 s in an ad hoc signed copy. Both returned the same 365 populated digest fields. The previous 100 cases retained all 361 non-workspace digest fields from Build 376. The CLI passed 64 cases and skipped the 37 headless cases. Missing profiles produced 101 unavailable results. A corrupted rail produced seven expected failures without archive hashes. All 25 offline validator tests and 31 kit checks passed. No on-screen gestures, physical prints or material strength were evaluated.

## Build 378 Navigate the Feature guide by keyboard

The [guide](studio_guide.blood) ranks exact names and prefixes ahead of descriptions. It resolves Return against the current results, including key events that arrived before the next frame. The search field binds its own arrow keys so the focused text editor can pass them to the result list. The [shared search](guide_search.blood) checks the native menu for tool availability. The live reply contains feature labels and prerequisites while the user's search text and keyboard focus stay local.

Use Blood 0.0.28, four threads and jobs, the Build 367 fixtures and matching X1C profiles. Look for all six `Feature guide` output lines, including the blocked move on layer 40.

```sh
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'feature guide' -k 'guide search' -k 'recent files' -k 'infill picker' -k 'command discovery' -k 'speed control' -k 'overhang speed' -k 'gyroid' -k 'live action' -k 'device handoff' -k 'live tool' -k 'live commands' -k 'process search' -k 'nozzle path'
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360
build/everyday-acceptance --headless "$PWD/build/engineering-slicer"
```

The [headless tests](guide_search_checks.blood) measured the layout of all 121 results for `examples/Post.obj` in light windows of 1120 × 720 and 1440 × 900. They sent ⌘F, crossed pages with the query field focused, typed Multiply and opened its form with Return. A separate test opened 13 editing tools, settings and views without recording a plate edit. The blocked coupon lift remained unavailable for checked export after the guide selected it. The tests also covered the local Device link back to Preview.

In a temporary home, open `examples/PanelStrip.obj` with `headless-studio`, Z up, SuperTack and both motion limits. Compare [live feature search](LIVE.md#respect-the-feature-guide-and-device) through CLI and MCP for tree support, Multiply, wall loops and Rotate. Set wall loops to 5 and repeat the wall search. Lock the first object and search for Rotate again. Slice and check, then search for nozzle path, closest lift and Rotate. All nine pairs agreed. The stale query was rejected. The final lookups preserved the checked digest, revision and Undo depth. A second session with 64 copies of Post accepted nine lookups and rejected a blank query and a 97-byte query without changing the document.

The 49 focused tests passed in 17.21 s. All 1,996 uncached native tests passed in 147.76 s. The 101 headless workflows took 85.18 s for the development executable and 84.97 s for the ad hoc signed copy. All 365 populated digest fields agreed between builds. All 363 non-workspace fields matched Build 377. The CLI ran 64 cases and skipped 37. Missing profiles resulted in 101 unavailable cases. A broken rail produced seven expected failures with no archive hashes. All 25 validator tests and 31 kit checks passed. The headless scenes cannot establish physical keyboard behavior, VoiceOver output or display contrast. No print was attempted.

## Build 379 Locate a rejected nozzle move from the review list

The [project check](project_check.blood) retains a small diagnostic from a failed model replay. It records the command, edge, signed margin and layer position. Only the current Preview holds the path coordinates. [Review focus](nozzle_review.blood) matches the failed command to that Preview before offering the overlay. This keeps the rejected move out of the verified playback stream.

During development Blood rejected an inline empty progress handle on the failure path because a linear value needed an owner. A scoped handle with deferred cleanup covers success and early returns. The initial focused run also exposed a test dependency on the checkout executable for headless recovery. Build it before running the tests.

Use Blood 0.0.28 with four threads and jobs, the Build 367 fixtures and matching X1C profiles. Set `ENGINEERING_SLICER_TEST_EXECUTABLE` to the absolute path of this build. Repeat the [rear-edge CLI and workspace checks](validation/everyday218/README.md#check-lift-clearance) and run the following from the checkout.

```sh
blood build --release --frozen -o build/engineering-slicer
(cd validation/everyday218 && blood build --release --frozen -o ../../build/everyday-acceptance)
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'nozzle path' -k 'lift clearance' -k 'X1C arc' -k 'motion audit' -k 'command colors' -k 'motion event' -k 'speed detail' -k 'project check' -k 'replay' -k 'checked export' -k 'layer lift' -k 'review focus' -k 'review queue' -k 'workspace check' -k 'project replay'
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360
build/everyday-acceptance --headless "$PWD/build/engineering-slicer"
```

The blocked G3 lift after 1,422 layer 40 deposits had a rear margin of −0.839 mm. Both CLI and MCP returned a blocked finding. A checked package request using the corrected plate's program digest still failed and wrote no file. In a private headless session, focus selected the rejected path with no deposit cursor. After moving the plate forward 2.5 mm, live MCP located event 1,119 with a margin of 1.661 mm and rejected a stale revision. A two-tab workspace held the first plate and returned the same program digest for the corrected second plate when checked together and separately.

The release built in 29.75 s. All 83 focused tests passed in 18.55 s and all 1,997 uncached native tests passed in 164.26 s. The 101 headless v127 workflows took 85.76 s on the development build and 84.67 s on the ad hoc signed copy. These runs overlapped other checks. All 365 digest fields matched across the two copies and 363 non-workspace digest fields matched Build 378. The offline validator passed 25 tests and the local kit passed 31 checks. CLI alone passed 64 cases with 37 skipped. Removing the profile path marked all 101 cases unavailable. A damaged rail fixture failed seven cases as expected. These runs used no visible app, printer connection or physical print.

## Build 380 Adjust infill/wall overlap

The stock 15% was embedded in multiple toolpath generators. [Overlap calculations](infill_overlap.blood) now use a shared percentage. Precise routes keep the truncated half pitches and floor the result on the 10 nm grid. General polygon fill moves its existing clip boundary by the pitch difference from 15%, stopping at the last wall center. The final top surface retains its separate edge rule. A given percentage does not guarantee a measured physical bond width. This work covers standard single-spool X1C 0.4 mm PLA on SuperTack.

New overlap values require editable project version 12 and recovery version 13, including revisions reachable only through history. Recovery version 12 is already in use for reordered objects. A mixed preset shelf needs version 10 when a slot carries an overlap value. Default project and recipe bytes stay compact. Build 379 rejected the custom project. The [native checks](infill_overlap_checks.blood) cover mixed shelves, Studio percentage review, field placement, reset, checkpoint restore and grid and surface spans.

Use Blood 0.0.28, four threads and jobs, the Build 367 fixtures and matching X1C profiles. Reproduce [case 102](validation/everyday218/README.md#measure-infillwall-overlap) and inspect `cases[101].overlap`. The first acceptance attempt assumed a numeric row had the reset flag of a choice. A live inspection showed that percentage changes report the tab, unit and decimal text. The final runner checks all three, including the exact transition from `15.0` to `22.5`, and confirms the original checked program after Undo.

```sh
blood build --release --frozen -o build/engineering-slicer
(cd validation/everyday218 && blood build --release --frozen -o ../../build/everyday-acceptance)
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360 -k 'infill overlap' -k 'overlap setting' -k 'infill direction' -k 'signed sparse' -k 'numeric process' -k 'process preset' -k 'preset shelf' -k 'acceleration preset' -k 'recipe' -k 'studio process' -k 'process search' -k 'feature guide' -k 'project version' -k 'project reload' -k 'shell thickness' -k 'infill picker' -k 'project round' -k 'solid inset' -k 'sparse angle'
BLOOD_NO_VERDICT_CACHE=1 blood test --engine native --frozen --show-output --timeout 360
build/everyday-acceptance --headless "$PWD/build/engineering-slicer"
```

The release built in 28.08 s. All 42 focused tests passed in 15.35 s. All 2,000 uncached native tests passed in 168.37 s. The 102 v128 headless workflows passed in 85.08 s for development and 85.89 s for the ad hoc signed copy. Runs overlapped other checks. All 368 digest fields matched between executables. CLI alone passed 65 cases and skipped 37. Missing profiles marked 102 unavailable. A corrupt rail failed the expected seven cases. The offline validator passed 25 tests and the local kit passed 31 checks.

All 101 earlier cases retained their program and archive digests. Of 363 non-workspace digest fields, 362 matched Build 379. The recovery report hashes the full decoded settings. Repeating the guarded coupon export in both builds produced identical editable bytes. Clearing mesh and output and setting mode to slice in the two expanded Settings records reproduced both reported settings hashes. The only added field was `infill_wall_overlap` with value 15.0.

For a second comparison export the [curved housing](validation/everyday218/README.md#reproduce-the-curved-housing), SlopedShelf.obj and bolt-rail.obj with Z up and both limits enabled. Repeat the rail with Gyroid and Cubic in addition to Grid. For each use 0, 15, 22.5 and 50%. All 20 projects passed exact offline replay with distinct program digests. Each 15% project matched the prior build byte for byte. Separate attempts with −0.5%, 50.1%, custom overlap on Textured PEI and a custom overlap reference comparison wrote no package. No visible window, physical printer or new Studio reference was used.

## Build 381 Nest two elbows with first-layer adhesion

Use Blood 0.0.28, four threads and jobs, the Build 367 fixtures and the matching X1C profiles. Reproduce [case 103](validation/everyday218/README.md#nest-elbows-with-a-skirt-and-brim) on the 0.4 mm SuperTack PLA profile. The two 160 mm elbows need a model gap of 11.4 mm with the chosen brim and skirt. [The first-layer path check](nested_adhesion.blood) uses the same generator as slicing. The broad phase indexes inflated path segments through the existing triangle tree. The narrow phase checks separation from the other mesh and from adjacent extrusion paths. The 2 mm rule includes bead widths. Arc checks include a bound on the chord error. Contour placement adds 0.05 mm at each edge after an early trial placed the bead directly at the machine limit. The final placement check and search use the same 0.0000001 mm tolerance for floating point coordinates.

The [concave outer brim](concave_brim.blood) accepts a single contact outline. Each loop must enclose the previous one with room for the next pass. The geometry check allows 0.015 mm of polygon approximation. Limits include 2,048 input vertices, 128 loops and eight million segment pairs. The nested plate audit allows 65,536 spans per object and 24 million tree and leaf visits. Exhaustion refuses the check. Supports, multiple contact islands on concave bases and physical adhesion remain untested here.

In one run, check-project took 80–97 ms per pair for a bare plate, one skirt at 2 mm, two skirts at 4 mm, a 5 mm outer brim and the combined case. Each project replayed byte for byte. On the combined case a private headless session applied fit-adhesion, refused a stale revision, matched the CLI and MCP program, then restored the bare input and program with one Undo. The development and signed executables passed all 103 headless workflows in 85.97 and 85.84 seconds with concurrent tests. Case 103 took 396 and 385 ms respectively. The 370 digest fields agreed between builds. All 366 prior non-workspace fields agreed with Build 380. These measurements include file and process overhead.

With the verdict cache off, 2,002 of 2,003 native tests passed in 192.89 seconds and Blood refused the new concave ring test before execution. The literal needed an explicit Vec<XY> type. After that test-only fix the 47 focused tests passed in 7.33 seconds. The refused case also passed alone with `blood test --engine native --frozen -k 'concave brim emits nested outermost first loops and declines invalid requests'`. Rebuilding with the same executable name reproduced the tested binary byte for byte. The offline validator passed 25 tests and the signed copy passed all 31 local kit checks. Without the headless scene option, 66 cases passed and 37 were skipped. Missing profiles made all 103 unavailable. A damaged rail failed seven CLI cases and left their archive fields empty. All runs were headless. No printer was used.

## Build 382 Trace settings on the active layer

The [effective process report](effective_process.blood) reads the same per-object process, shell depth, layer center and height overrides used during slicing. It preserves explicit values that happen to match Global. Opened and Applied are comparisons with frozen global snapshots. They cannot recover a setting’s original profile or author. The panel computes only the visible category. The full report is added to live inspection while the panel is open. [Headless tests](effective_process_checks.blood) compare wall starts on two copies, exercise zero infill, check thickness minima and switch categories at 1120 × 720 and 1440 × 720.

Use Blood 0.0.28 with four threads and jobs, matching X1C profiles and the Build 367 fixtures. Run [case 72](validation/everyday218/README.md#reinforce-a-post-by-height) and inspect the post at layers 19, 20, 21, 40 and 41. Both live CLI and MCP returned identical reports for all 64 fields at each layer. The reviewed program stayed identical and a stale revision was rejected. A separate mixed plate used Post.obj, coupon.stl and bolt-rail.obj Z up. Give object 2 three walls and 0% infill, lock it and exclude object 3. The locked and unlocked projects produced the same checked program. Layer 41 was above the coupon, layer 40 selected its overrides and the excluded rail had no active layer. Selecting all three left the checked program intact.

For an end-to-end cost sample before the last locked-row UI change, open the two-range post in an isolated headless session, slice and check it, then leave it on layer 201. Alternate `process-changes show` and `process-changes effective` twice. After each change time 40 serial `live inspect 1` requests using the latest revision and target and redirect each reply to a local file. The two Changed batches took 1.361 and 1.353 seconds. Effective took 1.751 and 1.747 seconds. Each effective report added 17,564 bytes and about 9.8 ms per request in this run. The measurement includes CLI startup, socket polling and JSON output while other tests ran. It gives no display-latency estimate.

An early shortcut above the object list displaced drag targets and a reset button. Four native tests failed even though the workflow corpus passed. Moving the shortcut beside Edit part restored the previous list position. The compact [inheritance test](object_inheritance_checks.blood) now clicks the shortcut with both overrides set and verifies the adjacent reset remains accessible. The 40 focused tests passed in 7.74 seconds. The broader run caught a remaining issue on a locked object. The shortcut still created the edit row even when all edit buttons were hidden. [Locked objects](edit_lock_ui_checks.blood) now have a separate read-only shortcut. The expanded set of 44 tests passed in 6.94 seconds.

With verdict caching disabled, all 2,006 native tests passed in 102.33 seconds. The final development and signed executables passed all 103 headless workflows in 85.98 and 86.51 seconds. Case 72 took 1.135 and 1.154 seconds. The program and archive hashes were identical across the six acceptance runs during the UI fixes. All 370 digest fields matched across executables and all 368 non-workspace fields matched Build 381. The offline validator passed 25 tests and the signed copy passed 31 kit checks. The CLI run passed 66 cases and skipped 37. Missing profiles made all 103 unavailable. A damaged rail produced seven expected failures without archive digests. These runs used no visible windows or physical printer.

## Build 383 Compare deposited paths in a process trial

The [comparison](process_path.blood) reads both priced programs in order with the archive motion reader. A fixed feature table lets the two readers compare roles even if feed changes alter the timing. The first difference ends the scan. Each reader keeps one saved move at a time. Peak memory still includes the baseline program while the candidate is being generated and both byte buffers during comparison. The live result retains only the first pair and estimates. This extra work applies to process comparisons. Ordinary slicing and layer height trials skip the comparison.

With four workers on Blood 0.0.28, repeat the [post example](validation/everyday218/README.md#find-the-first-changed-path) five times per option under `/usr/bin/time -l`, writing each JSON result to its own file. With `infill=30` the reported real times were 0.02–0.03 s and maximum resident sizes were 19,464,192–20,692,992 bytes. With `supports=on` the times were 0.02–0.03 s and maximum resident sizes were 18,644,992–19,628,032 bytes. Every run repeated its path result. The infill trial matched 323 deposits and changed the next one. The support trial scanned all 9,046 deposits without finding a change. Times include CLI startup and both slices during concurrent testing. These short runs do not establish memory use on large plates.

The 20 focused tests covering [trial paths](process_path_checks.blood), comparison and live controls passed in 7.46 s. The controls were exercised with memory windows at 1120 × 720 and 1440 × 900. The drawing test counts both colors at full and reduced resolution. A separate private MCP request showed the two paths, refused a stale revision and kept the checked program intact. Applying the trial and undoing it reproduced both separately packaged programs.

With verdict caching disabled all 2,009 native tests passed in 165.63 s. The development and signed executables passed all 104 headless workflows in 87.26 and 92.55 s. Case 104 took 0.950 and 0.988 s. All 373 digest fields matched between executables. For the 103 prior cases, all 368 non-workspace fields matched Build 382. The offline validator passed 25 tests and the signed copy passed 31 kit checks. The CLI run passed 67 cases and skipped 37. Removing the profile path made all 104 unavailable. A damaged rail produced seven expected failures without archive digests. No screen or physical printer was used.

## Build 384 Compare planned first-layer footprints

A first attempt to measure the completed layer vector returned unavailable on the ledge, post, step and ramp. The machine job can discard layer geometry as each batch is emitted. [The revised collector](bed_footprints.blood) takes the disjoint intervals directly from the existing first-layer measurement before that happens. Only process trials keep these strips. [Plate comparison](trial_footprint.blood) combines all printable objects once per sampled row and subtracts the two sets in both directions. Keeping the two differences separate reveals an equal-area shift. The width comes from planned strokes and the pitch is 0.04 mm. Neither is a measurement of physical adhesion.

The limit is 1,500,000 input intervals per trial side. An incomplete part or exhausted interval budget invalidates the total. The overlay retains up to 32,768 changed strips. Above that limit it drops the entire map and finishes calculating both areas. [Tests](trial_footprint_checks.blood) include duplicate spans, equal-area changes, a 36,000-strip difference, stale revisions and program hashes, moved parts, mismatched Z, two window sizes, two raster resolutions and clearing the trial. The first test invocation refused a UI event passed directly to the document command handler. Supplying the handler's LiveAction fixed the test. All 46 focused tests passed in 7.68 s.

Repeat the forward [ledge command](validation/everyday218/README.md#compare-first-layer-footprints) five times under `/usr/bin/time -l` per release build, directing JSON to separate files. With Blood 0.0.28 and four workers the Build 383 times were 0.07 s then four runs of 0.03 s. Build 384 reported 0.03 s five times. Peak resident size ranges were 21,889,024–21,970,944 and 22,102,016–22,167,552 bytes respectively. The existing comparison fields matched on every run. The sample is too short to resolve small timing changes.

Adding `--add examples/Post.obj` to the ledge command gave 474.020 and 738.497 mm² with or without `--skirts 1 --skirt-distance 2`. The totals matched two independently checked projects in each placement. Two posts with 2 mm outer brims, a 0.1 mm gap and one skirt gave 755.182 mm² at both 15% and 30% infill. The skirt itself is excluded. Its clearance can move the parts relative to the sampling grid. On both builds the ledge and post with `--brim-type outer_only --brim-width 2 --brim-object-gap 0.1 --skirts 0 --skirt-distance 2` refused the support trial because separate outer brim loops could not be formed. The step with raised supports kept the same first-layer footprint.

All 2,012 native tests passed without verdict caching in 185.21 s. The first acceptance run on each executable failed the new case because the test reused the MCP initialization ID. Using the expected second request ID gave 105 passing headless workflows in 88.44 s on the development build and 89.76 s on the signed copy. Case 105 took 1.039 and 1.104 s. All 376 digest fields matched between builds and the 371 non-workspace fields from the prior 104 cases matched Build 383. The offline validator passed 25 tests and the signed copy passed 31 kit checks. The CLI run passed 68 and skipped 37. Missing profiles left all 105 unavailable. The damaged rail produced seven expected failures with no archive digests. No display or printer was used.

## Build 385 Outer brims with standard support

The [mixed plate](validation/everyday218/README.md#check-outer-brims-with-support) reproduced the earlier refusal in Build 384. The old ring generator skipped a requested outer brim whenever the support switch was on. The new [first-layer path code](support_brim.blood) keeps the conventional support generation, expands the printable support perimeter by one bead width, the requested gap and 0.03 mm for fitting and rounding, then clips each outer brim path against that boundary. A break starts a new run. Disconnected runs shorter than one bead width are discarded. A skirt encloses the model and support contours. The full plate check compares the resulting brim and skirt against every support base. It uses the existing spatial tree with conservative arc chords and end caps, a 65,536-segment limit on each side and eight million node and segment visits. Missing paths and unverified separations stop the slice.

The first implementation expanded the raw support mask. A [stepped roof](examples/support-step.obj) lost 21.729 mm of brim even though its first support was on layer 11. The regression test expected four brim runs and found six. Reusing the actual inset sent to the support perimeter removed the false obstruction. The initial test pass also caught a stale history serial assertion after two newly permitted edits, an unsupported point equality and a nested fixed-size array passed in place of a vector. The revised [tests](support_brim_checks.blood) cover line crossings, arcs, near end caps, a conflicting skirt, missing paths, an untouched post, a raised support, and clicking Outer in a light headless scene at two widths. All 65 focused tests passed in 8.29 s.

On Blood 0.0.28 with four workers, repeat the first [case 106 command](validation/everyday218/README.md#check-outer-brims-with-support) five times under `/usr/bin/time -l` with JSON redirected to separate files. The complete process comparison matched on all five runs. Elapsed time was 0.04 s once and 0.05 s four times, including CLI startup during other tests. Maximum resident sizes ranged from 27,394,048 to 29,786,112 bytes. For a separate check, run the second command with a single model, two skirts at 3 mm, brim width 4 mm and gap 0.15 mm. At 0.12, 0.16, 0.20 and 0.24 mm regular layer heights, the ledge lost 199.321 mm of brim each time. The post and stepped roof lost none. The step began support on layers 17, 13, 11 and 9 respectively.

The mixed archives showed 0.13 mm minimum nominal separation from brim to support and 2.03 mm from skirt to support. These measurements use the straight G-code segments and a nominal 0.50 mm bead. They do not establish printed dimensions, adhesion or hardware performance. The 2,016 uncached native tests passed in 169.14 s. Development and signed executables passed all 106 headless workflows in 89.91 s and 91.02 s. Case 106 took 1.298 and 1.321 s. All 380 digest fields matched between builds and the 374 non-workspace fields from the prior 105 cases matched Build 384. The offline validator passed 25 tests and the signed copy passed 31 kit checks. The CLI run passed 69 cases and skipped 37. Missing profiles left all 106 unavailable. A damaged rail produced seven expected failures without archive digests. There was no visible app launch or physical print.

## Build 386 Support starting above a model

The [shelf case](validation/everyday218/README.md#check-support-above-a-shelf) exercises two interfaces sharing one G-code feature and one feed setting. The native Preview keeps separate layer indexes and records the part and first deposited move for each. Blood rejected moving geometry out of a vector by index. Using `std.mem.replace` transfers the patch into the existing layer without copying the polygon.

The first attempt left support on layer 11 under the outer 0.5 mm of the roof even though the dense rows started correctly on layer 13. Extending the shelf cut into the XY clearance band plus one line width removed that floating perimeter. The [geometry tests](support_floor_checks.blood) also cover adjacent bed pillars, interrupted masks and top priority on short columns. The [archive reader](validation/everyday218/bottom_support.blood) independently counts the moves, checks their axes and pitches and rejects early sparse support.

Repeat the first two `set --` commands in the shelf case and run `/usr/bin/time -l "$app" plan "$@" --measure-paths true > plan.json` five times with Blood 0.0.28, four threads and four jobs. All five runs reported 0.01 s elapsed and 15,548,416–15,679,488 bytes maximum resident memory, with identical path statistics. The clock resolution and small input make this a smoke measurement. At 0.16, 0.20 and 0.24 mm the first support moved from layers 13, 11 and 9 to 15, 13 and 11 respectively. The ledge retained its original path statistics at all three heights.

For a compatibility check, use the shelf command with two top layers and no bottom overrides on support-step, PaintBracket, bolt-shelf, SlopedShelf, SupportRamp and ledge from `examples`. Build 385 and 386 saved identical editable bytes and reproduced the same checked programs for each model. Adding the three bottom settings changed the shelf and PaintBracket programs. The bracket had 22 bottom moves on layers 23–24. The four other programs stayed identical. All six passed offline replay.

The 1120 × 720 light-mode scene caught an offscreen field and then a hidden painting control after the first layout change. The revised scene tests type into the bottom spacing field, click Apply and open Support painting. Recovery initially reported a new settings digest for an unchanged project. Omitting the default bottom fields from that digest preserves the earlier value. Version checks distinguish projects and recovery histories containing custom settings from those older readers can use.

The release build took 23.51 s. All 2,022 native tests passed with verdict caching disabled in 146.93 s. The 107 headless workflows passed in 86.04 s on the development executable and 85.21 s on its signed copy, with concurrent validation. All 383 digest fields matched between them. All 378 non-workspace digest fields from the previous 106 workflows matched Build 385. The CLI ran 70 workflows with 37 scene cases skipped. Missing profiles made all 107 unavailable, and corruption of the rail fixture produced exactly seven failures without archive hashes. The offline validator passed 25 tests and 31 Mac kit checks. No visible window, physical print or hardware removal test was involved.

## Build 387 Per-copy speed targets by height

The [two-post case](validation/everyday218/README.md#check-speed-overrides-on-one-post) exercises a placement-specific process setting through path generation, cooling, G-code emission, Preview and undo. Each generated object layer stores three integer targets in thousandths of mm/s. The emitted and displayed rates share the same feature selector. Support can inherit a global sparse speed, so the local sparse target applies only to sparse infill. The [native tests](height_speeds_checks.blood) also verify the first layer, missing roles, invalid targets, checkpoint redo and a compact light-mode editor.

An early validation expression used `try` followed by `.is_none()`. Blood inferred a Result in that context. The range parser now uses an explicit zero fallback for validation and keeps malformed input out of the document. Older ranges omit the empty group. Repeat the [reinforcement example](README.md#reinforce-a-height-range) with Post.obj and bolt-rail.obj on Builds 386 and 387. Both saved identical project bytes and checked program digests. Build 386 rejected a version 14 project with a custom speed.

With minimum layer time disabled, 420 of 18,092 deposit feeds changed on one post. The estimate rose from 2,305.98 to 2,421.07 s with 17.559 g model PLA in either case. With default cooling the change was smaller, from 3,990.93 to 4,019.92 s. On layers 21–40 the other post could run faster. The layer transition includes the previous wipe, which changed the cooling limit on layer 41 from 3,433 to 3,450 mm/min. A test initially assumed that layer 42 repeated the layer 41 baseline. Because object order alternates, the measured control on layer 42 is 3,388 mm/min. Both programs match it. The archive comparison checks all subsequent deposits.

Repeat the two-post exports with default cooling and `--layer` at 0.16, 0.20 and 0.24 mm. Both programs passed offline replay at each height. The estimated extra times were 30.87, 28.98 and 26.80 s respectively. These are software predictions. There is no measured print time or physical surface result.

On Blood 0.0.28 with four threads and four jobs, alternate `/usr/bin/time -l "$app" estimate "$dir/base.3mf" --plate supertack > base.json` and the same command on `band.3mf` for five pairs. All ten calls took 0.01–0.02 s with maximum resident memory between 20,004,864 and 20,709,376 bytes. Each file reproduced its own path statistics. Concurrent validation and coarse timing make these observations unsuitable for claiming a speed difference.

The final incremental release build took 6.75 s. All 2,028 native tests passed without verdict caching in 108.62 s. The 108 isolated headless workflows completed in 92.85 s on the development executable and 92.17 s on the signed copy. All 388 digest fields matched across those two runs. The 381 prior non-workspace fields matched Build 386. The CLI passed 71 cases and skipped 37 scene cases. Missing profiles left all 108 unavailable and a corrupted rail failed seven cases with no archive digests on the failures. The offline validator passed 25 tests and 31 kit checks. Live MCP selected all three feeds, refused stale revisions and reproduced the initial program after Undo. All UI tests ran headlessly.

## Build 388 per-copy speeds

[Case 109](validation/everyday218/README.md#check-speed-overrides-on-one-copy) tests inheritance through the global, part and height range settings. The engine stores explicit speeds as integer thousandths of mm/s. Zero means inherit. Rendering and G-code emission use the resolved fields on each layer. Inspection still needs the original fields to identify the source when two settings are equal. The [native tests](object_speeds_checks.blood) cover an equal value in a range, project and recovery versions, invalid edits and a compact light-mode editor.

The initial test assumed that each of 399 layers above layer 1 contained four inner wall moves. The baseline G-code showed no inner wall on layer 400. The test now requires 1,592 inner wall moves and compares every deposited move by object, layer, feature, XY, E and modal feed. With minimum layer time disabled, the three programs each used 17.559 g of model PLA over 18,092 deposits. The Global, part and combined estimates were 2,305.98, 4,231.50 and 4,240.60 s. The range changed only 80 outer wall feeds. With cooling enabled, the jobs share a layer time budget as measured in Build 387.

Using Blood 0.0.28 with four threads and four jobs, run one warmup for each export and then five rounds of `/usr/bin/time -l "$app" estimate "$dir/$name.3mf" --plate supertack` in Global, part and combined order. Each variant reproduced its own stats in every round. All 15 estimates took 0.01–0.02 s each with peak resident memory between 19,791,872 and 20,791,296 bytes. The timer resolution and concurrent tests preclude a meaningful speed comparison on this small model.

The final incremental release build took 9.80 s. All 2,032 native tests passed with the verdict cache disabled in 117.47 s. All 109 headless workflows passed on the development executable in 94.94 s and the signed copy in 93.14 s. All 392 recorded hashes matched between those runs. The prior 108 cases retained all 386 non-workspace hashes. Build 387 and 388 exports of Post and bolt-rail with height ranges alone were byte-identical. Build 387 rejected the new project version. Testing used private headless scenes and offline files. Physical motion, print quality and on-screen usability remain unverified.

## Build 389 Studio object speed adoption

[Case 110](validation/everyday218/README.md#transfer-studio-object-speeds) compares selected Studio object settings against manual per-copy edits. The importer uses the existing per-field speed parser and integer representation on the destination piece. Rejected values carry fixed explanations. The source mesh carries suggestions for a live review. Only explicitly applied fields survive project export. [Headless tests](studio_object_speeds_checks.blood) exercise the light sidebar, locks, conflicts, volume scope, undo, stale revisions and both plates.

The first validation build refused a mutable argument list inferred as a fixed array. Annotating it as `Vec<str>` resolved the error. The original straight-line reader also refused both new printer archives. The bridge includes a clockwise arc. The reader now preserves the direction and I/J words in the comparison and keeps the earlier straight-line cases strict. Geometry and extrusion matched across all 3,701 deposits. The four instances changed both program hashes while retaining the combined PLA estimate of 4.144 g. On the two tabs together the estimate increased from 1,549.47 to 2,348.77 s.

For a repeat, write `studio_speed_fixture()` from the acceptance case to a temporary file. List it once for its digest. Using Blood 0.0.28 with four threads and four jobs, alternate five pairs of `/usr/bin/time -l "$app" studio-parts "$file" --source-sha256 "$sha" --all-plates true -o "$out"` and the same conversion with `--studio-objects speeds`. Use a fresh .esplates path each time. Follow every conversion with `/usr/bin/time -l "$app" check-workspace "$out"`. Within each mode all five workspaces and all five reports were byte-identical. Each conversion took 0.01 s and each workspace check took 0.03 s. Peak resident memory ranged from 12,795,904 to 13,189,120 bytes for conversion and 27,869,184 to 32,423,936 bytes for checks. This small fixture and timer resolution cannot establish a speed difference.

The release build took 29.49 s. All 2,037 native tests passed without verdict caching in 168.58 s. The 110 isolated headless cases took 94.11 s on the development executable and 94.21 s on the signed copy. Concurrent test work affects these times. All 398 recorded hashes matched between copies. Across the 109 prior cases, all 390 non-workspace hashes matched Build 388. A local sample contained 11 Studio projects with 30 plates and 70 items. None provided explicit object speeds. The new transfer evidence is synthetic. User-authored speed settings, on-screen usability and physical results remain unverified.
