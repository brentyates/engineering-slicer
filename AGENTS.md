# Engineering Slicer development

Use [ROADMAP.md](ROADMAP.md) for the current priorities, acceptance cases and open work. Read [README.md](README.md), [CONTRIBUTING.md](CONTRIBUTING.md) and [LIVE.md](LIVE.md). Keep the native app, engine, tests and validation tools in Blood. Use the compiler and packages pinned in this checkout. Record repeatable timings and limitations in [BLOOD.md](BLOOD.md).

For everyday UI work use Bambu Studio on macOS as the layout and interaction reference, with OrcaSlicer and PrusaSlicer as secondary references. Preserve familiar placement, naming, gestures and shortcuts until the user is comfortable with the workflow. Default to light mode. Give Engineering Slicer its own visual style. Keep engineering tools accessible without displacing everyday controls. Maintain [the everyday coverage table](FAMILIARITY.md) as controls arrive. Once the user confirms the core workflow is familiar and complete, evaluate deliberate departures against the same tasks.

Use headless tests by default. Run the everyday acceptance suite with `--headless` for isolated Blood scenes, plus headless UI and in-memory file dialog tests. Reserve `--native` and visible app launches for explicit requests to test on screen. Never take focus from an active session during automated checks.

Run development builds directly from the checkout. Batch independent changes, use focused tests during iteration and run integrated checks at merge points. Keep packaging and installation out of the edit cycle. Install a Mac app on request or for a selected milestone. Match `DESKTOP_BUILD` to `CFBundleVersion` and preserve running sessions.

Inspect the running document before editing it. Pass its current target and revision with each change. If either changes unexpectedly, inspect again before editing. Honor Pause, leave saving and export approval with the user and preserve undo history. Never initiate a physical print without explicit authorization. Never commit private models, access credentials or generated printer jobs.
