# Engineering Slicer notices

Copyright © 2026 Brent Yates and Engineering Slicer contributors.

The original code, documentation and examples in this source distribution are offered under the [GNU Affero General Public License, version 3 only](LICENSE) (SPDX `AGPL-3.0-only`). This software comes without warranty, including any warranty of merchantability or fitness for a particular purpose.

## Slicer lineage

Engineering Slicer is an independent implementation in Blood. It uses and adapts algorithms from [Bambu Studio](https://github.com/bambulab/BambuStudio/tree/7aff212e8ab491fb29065973e65de5e5fe0918b8), a project of Bambu Lab and contributors based on PrusaSlicer by Prusa Research and Slic3r by Alessandro Ranellucci and the RepRap community. The [upstream license and credits](notices/bambustudio/README.md) and [source map](UPSTREAM.md) identify the reference and the affected work.

Changes through 31 December 2026 include Blood implementations of slicing, motion planning, file handling and geometric comparisons, a native shared-document editor, CLI and MCP interfaces, and experimental toolpaths. The comparison tools run separately from Studio. No Studio executable, printer profile installation, network plug-in or printer credentials are supplied. Product names identify compatible inputs and test targets. This project has no affiliation with Bambu Lab.

## Toolchain and dependencies

The compiler and packages come from [Blood](https://github.com/anomalyco/blood) by Anomaly and contributors. Their own terms apply. See the [MIT license](notices/blood/LICENSE), [Unicode license](notices/blood/UNICODE-LICENSE.txt), [third-party notices](notices/blood/THIRD-PARTY-NOTICES.md) and [dependency lock](package.lock). Keep these notices with distributions that include those components.

Keep the copyright and license notices intact when redistributing source. For binary distribution, see section 6 of the [license](LICENSE) on Corresponding Source. For modified versions supporting remote network interaction, see section 13.
