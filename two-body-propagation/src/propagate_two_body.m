function [r, v, diagnostics] = propagate_two_body(r0, v0, delta_t, mu)
%PROPAGATE_TWO_BODY Propagate an unforced two-body state with universal variables.
%   [R, V, DIAGNOSTICS] = PROPAGATE_TWO_BODY(R0, V0, DELTA_T, MU) uses
%   universal-variable Lagrange coefficients, so one implementation handles
%   elliptic, parabolic, and hyperbolic trajectories.

    narginchk(4, 4);
    validateattributes(r0, {'numeric'}, {'real', 'finite', 'vector', 'numel', 3});
    validateattributes(v0, {'numeric'}, {'real', 'finite', 'vector', 'numel', 3});
    validateattributes(delta_t, {'numeric'}, {'real', 'finite', 'scalar'});
    validateattributes(mu, {'numeric'}, {'real', 'finite', 'positive', 'scalar'});

    r0 = r0(:);
    v0 = v0(:);
    r0_mag = norm(r0);
    v0_sq = dot(v0, v0);
    radial_velocity0 = dot(r0, v0) / r0_mag;
    alpha = 2 / r0_mag - v0_sq / mu;

    if delta_t == 0
        r = r0;
        v = v0;
        diagnostics = build_diagnostics(r0, v0, r, v, mu, alpha, 0, 1, 0, 0, 1, 0);
        return;
    end

    chi = initial_universal_anomaly(r0_mag, radial_velocity0, alpha, delta_t, mu);
    tolerance = 1e-12;
    max_iterations = 100;
    converged = false;

    for iteration = 1:max_iterations
        z = alpha * chi^2;
        [C, S] = stumpff_functions(z);
        F = (r0_mag * radial_velocity0 / sqrt(mu)) * chi^2 * C ...
            + (1 - alpha * r0_mag) * chi^3 * S ...
            + r0_mag * chi - sqrt(mu) * delta_t;
        dF = (r0_mag * radial_velocity0 / sqrt(mu)) * chi * (1 - z * S) ...
            + (1 - alpha * r0_mag) * chi^2 * C + r0_mag;

        step = F / dF;
        chi = chi - step;
        if abs(step) <= tolerance * max(1, abs(chi))
            converged = true;
            break;
        end
    end

    if ~converged
        error('propagate_two_body:NoConvergence', ...
            'Universal Kepler iteration did not converge in %d steps.', max_iterations);
    end

    z = alpha * chi^2;
    [C, S] = stumpff_functions(z);
    f = 1 - (chi^2 / r0_mag) * C;
    g = delta_t - (chi^3 / sqrt(mu)) * S;
    r = f * r0 + g * v0;
    r_mag = norm(r);
    fdot = sqrt(mu) / (r_mag * r0_mag) * (alpha * chi^3 * S - chi);
    gdot = 1 - (chi^2 / r_mag) * C;
    v = fdot * r0 + gdot * v0;

    diagnostics = build_diagnostics(r0, v0, r, v, mu, alpha, chi, ...
        f, g, fdot, gdot, iteration);
end

function chi = initial_universal_anomaly(r0_mag, radial_velocity0, alpha, delta_t, mu)
    if abs(alpha) < 1e-8
        chi = sqrt(mu) * delta_t / r0_mag;
    elseif alpha > 0
        chi = sqrt(mu) * alpha * delta_t;
    else
        denominator = radial_velocity0 + sign(delta_t) * sqrt(-mu / alpha) ...
            * (1 - r0_mag * alpha);
        argument = (-2 * mu * alpha * delta_t) / denominator;
        if argument > 0 && isfinite(argument)
            chi = sign(delta_t) * sqrt(-1 / alpha) * log(argument);
        else
            chi = sign(delta_t) * sqrt(-1 / alpha);
        end
    end
end

function diagnostics = build_diagnostics(r0, v0, r, v, mu, alpha, chi, ...
        f, g, fdot, gdot, iterations)
    energy0 = specific_energy(r0, v0, mu);
    if abs(energy0) <= 1e-10
        orbit_type = 'parabolic';
    elseif energy0 < 0
        orbit_type = 'elliptic';
    else
        orbit_type = 'hyperbolic';
    end

    diagnostics = struct( ...
        'orbit_type', orbit_type, ...
        'alpha', alpha, ...
        'universal_anomaly', chi, ...
        'f', f, ...
        'g', g, ...
        'fdot', fdot, ...
        'gdot', gdot, ...
        'iterations', iterations, ...
        'initial_energy', energy0, ...
        'final_energy', specific_energy(r, v, mu), ...
        'initial_angular_momentum', cross(r0, v0), ...
        'final_angular_momentum', cross(r, v));
end
