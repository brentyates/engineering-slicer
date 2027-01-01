# Contributing

Start with the [Mac guide](START.md) and [Blood evaluation](BLOOD.md). Use the pinned compiler and dependencies. Keep the application, native UI, CLI, MCP and tests in Blood.

* Reproduce a change with a small synthetic part. Include the command, expected result and actual output. Keep personal projects, printer files, profiles, credentials, toolchain caches and machine-specific paths out of contributions.
* Use the shared document commands for interactive edits. Preserve undo, revision checks and the user's ability to pause live access. Keep save and export confirmation with the user.
* Compare all Studio bytes independently. Report every mismatch and retain differences across repeats. Keep experimental paths opt-in and provide a control. Do not update an expected digest to hide a regression.
* Include tests for successful and rejected changes. Report missing fixtures, unmeasured paths and any untested hardware assumptions. Do not start physical prints as part of automated tests.
* Only contribute work you have permission to share under the [project license](LICENSE). Preserve upstream credits and describe changes to third-party code in [the notices](NOTICE.md).
