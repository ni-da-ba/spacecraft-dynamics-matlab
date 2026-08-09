function E = solve_kepler_elliptic(e, M, tolerance)
%SOLVE_KEPLER_ELLIPTIC Solve M = E - e sin(E) by Newton iteration.
    narginchk(2, 3);
    if nargin < 3
        tolerance = 1e-12;
    end
    validateattributes(e, {'numeric'}, {'real', 'finite', 'scalar', '>=', 0, '<', 1});
    validateattributes(M, {'numeric'}, {'real', 'finite'});

    M_wrapped = mod(M + pi, 2*pi) - pi;
    E = M_wrapped;
    if e >= 0.8
        E = pi * sign(M_wrapped + eps);
    end

    for iteration = 1:100
        residual = E - e .* sin(E) - M_wrapped;
        step = residual ./ (1 - e .* cos(E));
        E = E - step;
        if max(abs(step(:))) <= tolerance
            return;
        end
    end
    error('solve_kepler_elliptic:NoConvergence', ...
        'Kepler iteration did not converge in 100 steps.');
end
