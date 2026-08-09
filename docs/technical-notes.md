# Technical notes

## Two-body propagator

The modern propagator solves the universal Kepler equation and forms the final
state with Lagrange coefficients. Stumpff functions make the formulation valid
for negative, zero, and positive reciprocal semimajor axis, avoiding separate
elliptic, parabolic, and hyperbolic production paths.

The preserved Project 1 cases use nondimensional units:

- `mu = 1 LU^3/TU^2`
- `r0 = [5, 6, -1] LU`
- `delta_t = 50 TU`

`ode45` remains an independent adaptive explicit Runge-Kutta comparison. It is
not described as an implicit method.

## Ground-track model

The ground-track tool propagates classical elements under two-body dynamics and
uses a constant-rate Earth rotation to transform ECI states into ECEF. Observer
coordinates and subpoints use a spherical Earth. These assumptions are useful
for teaching, first-order mission analysis, and software verification, but not
for precision orbit determination.

## Recovered azimuth convention

The 2025 helper constructs local south-east-zenith components, then evaluates
`atan2(East, South)`. That makes south the zero direction. Elevation and the
original `elevation > 0` visibility test remain correct.

The modern function forms east-north-up coordinates and evaluates
`atan2(East, North)`, returning the conventional bearing:

| Direction | Azimuth |
| --- | ---: |
| North | 0 deg |
| East | 90 deg |
| South | 180 deg |
| West | 270 deg |

## Known limitations

- Central-body gravity only; no J2 or third-body perturbations.
- Elliptic ground-track orbits only (`0 <= e < 1`).
- Spherical Earth latitude and observer location.
- Constant Earth rotation with a user-supplied initial Greenwich angle.
- No atmospheric refraction or terrain masking in visibility.
- No covariance, uncertainty propagation, or estimator.
