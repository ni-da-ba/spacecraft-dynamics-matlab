# Recovered 2025 source

This directory preserves selected source material exactly enough to document the
reconstruction lineage. It is not placed on the executable path by the examples
or tests.

`compute_az_el.m` was recovered on 2026-08-09 from a one-page PDF created on
2025-05-03. It closes the only file missing from the Project 2 deliverables list.
Whitespace and PDF line wrapping were normalized; the operations and comments
are otherwise preserved.

The archival function computes a correct spherical-horizon elevation. Its
azimuth uses `atan2(East, South)`, making south the zero direction. The modern
`ecef_to_az_el.m` instead uses conventional clockwise-from-north azimuth and is
covered by cardinal-direction tests.
