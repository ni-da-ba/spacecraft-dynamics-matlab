# Spacecraft Dynamics in MATLAB

Two compact astrodynamics tools reconstructed from Nicholas Babineaux's 2025
ASE 366K coursework and hardened as a reproducible engineering portfolio
project:

- **Two-body propagation:** universal-variable Lagrange coefficients for
  elliptic, parabolic, and hyperbolic trajectories, cross-checked against
  adaptive numerical integration.
- **Ground-track analysis:** Keplerian propagation, PQW/ECI/ECEF coordinate
  transformations, spherical-Earth subpoints, observer azimuth/elevation, and
  line-of-sight visibility.

This repository is deliberately described as a **two-body** spacecraft-dynamics
project. It is not the separate three-body simulator referenced in an older
resume.

## Validation

The reconstructed propagator reproduces all three final states preserved in the
2025 Project 1 presentation.

| Conic | Position tolerance | Velocity tolerance |
| --- | ---: | ---: |
| Elliptic | `1e-9` LU | `1e-10` LU/TU |
| Parabolic | `1e-9` LU | `1e-10` LU/TU |
| Hyperbolic | `1e-9` LU | `1e-10` LU/TU |

The automated suite also checks:

- specific-energy and angular-momentum conservation;
- agreement with `ode45` for all three conics;
- Newton-Raphson residuals for Kepler's equation;
- cardinal observer bearings and zenith elevation;
- geostationary longitude invariance; and
- array dimensions, finite values, and visibility consistency.

## Quick start

MATLAB:

```matlab
addpath(genpath(pwd));
run_conic_cases
run_ground_track_example
run_all_tests
```

GNU Octave:

```bash
octave --no-gui --quiet --eval "addpath(genpath(pwd)); run_all_tests"
```

Continuous integration runs the same suite in GNU Octave. The core algorithms
avoid Mapping Toolbox and Aerospace Toolbox dependencies.

## Coordinate conventions

- Inertial and Earth-fixed vectors are right-handed Cartesian coordinates.
- Longitudes are east-positive in degrees and wrapped to `[-180, 180)`.
- Ground-track latitude is **geocentric spherical latitude**, not WGS-84
  geodetic latitude.
- Azimuth is clockwise from local north in `[0, 360)`; elevation is positive
  above the local horizon.
- The Earth model uses constant rotation and two-body Keplerian motion. It does
  not include oblateness, drag, precession, nutation, polar motion, or light-time
  effects.

## Repository layout

```text
two-body-propagation/  Universal-variable propagator and examples
ground-track-analysis/  Earth-fixed and observer-geometry analysis
tests/  Deterministic regression and convention tests
docs/  Reconstruction provenance and technical notes
archive/  Selected recovered 2025 source, clearly separated from modern code
```

## Reconstruction boundary

The original projects survived as PDF source listings and presentations rather
than a version-controlled source tree. The modern implementation preserves the
documented methods, input cases, and numerical results while separating
computation from plotting and interactive output. It should not be interpreted
as a byte-for-byte restoration of every 2025 script.

The recovered `compute_az_el.m` helper is preserved under `archive/`. Its
elevation calculation is sound, but its azimuth is referenced to local south.
The modern implementation uses the conventional north-zero definition and has
explicit cardinal-direction tests.

See [docs/provenance.md](docs/provenance.md) and
[docs/technical-notes.md](docs/technical-notes.md) for the evidence map,
reconstruction decisions, and model limitations.
