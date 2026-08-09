# Reconstruction provenance

## Source lineage

The repository is reconstructed from two solo ASE 366K projects authored and
presented by Nicholas Darwin Babineaux in 2025. The surviving archive consisted
of PDF presentations and PDF renderings of MATLAB source, not the original
folder or version-control history.

### Project 1 - Two-body conic propagation

Recovered deliverables:

- `ASE366K_Project1.pdf`
- `ASE366K_Proj1_Auto.m`
- `ASE366K_Proj1_AnalyticalC.m`
- `ASE366K_Proj1_ode45.m`
- `f.m`
- `f_thrust.m`

The presentation's three final states were independently reproduced before the
modern implementation was written and are retained as regression fixtures.

### Project 2 - Ground track and observer visibility

Recovered deliverables:

- `ASE366K_Project2.pdf`
- `compute_az_el.m`
- `control.m`
- `create_output_table.m`
- `ground_track_tool.m`
- `newton_raphson.m`
- `plot_3d_trajectory.m`

The `compute_az_el.m` listing was initially absent, then recovered as a one-page
PDF whose original creation timestamp is 2025-05-03. This completed the source
manifest.

## Archive checksums

The original PDFs are retained outside the public repository. These SHA-256
checksums provide a stable audit trail without republishing files containing
personal contact information.

| Reconstructed filename | SHA-256 |
| --- | --- |
| `ASE366K_Project1.pdf` | `058ef67fdb086ad27b49ed7a60b398d50e0add0c213fb2d588f7ae771dc9fe4f` |
| `ASE366K_Proj1_Auto.m.pdf` | `5c3fc32f0de09dd062294fc94926516b77b3cbafee7a56ec6a96bf11d2a75c01` |
| `ASE366K_Proj1_AnalyticalC.m.pdf` | `8e8098e438bbe59b966e0a2093d1c211d59517f082d609a1661678d5e2edeb1a` |
| `ASE366K_Proj1_ode45.m.pdf` | `d846bf9de75b20e1256a9c978252ced7026e2e832261cb20f91416f613ef3e52` |
| `f.m.pdf` | `4c0c1cabcd4458c0dbb41e368f4a0ec219abe2c8019b4e661529ff1d2f2ddec8` |
| `f_thrust.m.pdf` | `fd4e4d7f95107688f3abfd5e6a8815b8292f91085f4573067f080439a5e7bbcd` |
| `ASE366K_Project2.pdf` | `798a6906839f9cc1e5f6e93b1e70533827794274f8b3d94be19052cab616fc34` |
| `ground_track_tool.m.pdf` | `f81de445cee79bee63964ec100b6453a4cc51b399ab4b65a54dc7cdbc9102fcb` |
| `control.m.pdf` | `774fe770db23189d8556f2f7987cfe21bd8d3e70592bed75ffc47a6d6bcaf2b8` |
| `newton_raphson.m.pdf` | `97f2592e3af18dd74e2a4001b7f269d7ce73a713f5c73118a271922a14145b8f` |
| `plot_3d_trajectory.m.pdf` | `952cf0a0633625c54dfd317db29edac306234a80fafc94f4f26613c8945e4f87` |
| `create_output_table.m.pdf` | `eea0c2a6d4840b500d40d565ca9473836748ee4d3476af09f97b1022fb251871` |
| `compute_az_el.m.pdf` | `0a50ab338f7344a3358de4108ddd969073a29daad01d68260ef846e79c15232b` |

## Publication choices

The raw presentations are intentionally not committed because they contain a
personal telephone number. The public repository instead records the source
lineage, methods, regression values, and reconstruction boundary without
republishing contact information.

The executable implementation is a modern reconstruction, not a claim of
untouched archival source. Repaired conventions and structural changes are
identified in the README and technical notes. The recovered helper is retained
separately under `archive/` so its behavior can be audited without silently
mixing it into the corrected implementation.

## Scope distinction

Neither recovered project implements three-body dynamics. The separate
three-body simulator mentioned in an older resume remains unrecovered and is not
represented by this repository.
