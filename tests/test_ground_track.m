function test_ground_track()
%TEST_GROUND_TRACK Convention, solver, and propagation checks.
    [az, el] = ecef_to_az_el([0, 0, 0, 0; 0, 1, 0, -1; 1, 0, -1, 0], 0, 0);
    assert(max(abs(az - [0, 90, 180, 270])) < 1e-12);
    assert(max(abs(el)) < 1e-12);

    [~, zenith_el] = ecef_to_az_el([1; 0; 0], 0, 0);
    assert(abs(zenith_el - 90) < 1e-12);

    eccentricities = [0, 0.2, 0.8];
    anomalies = [-8*pi, -1, 0, 2, 9*pi];
    for e = eccentricities
        E = solve_kepler_elliptic(e, anomalies);
        wrapped_M = mod(anomalies + pi, 2*pi) - pi;
        assert(max(abs(E - e*sin(E) - wrapped_M)) < 1e-11);
    end

    mu = 3.986004418e5;
    omega_earth = 7.2921150e-5;
    geostationary_radius = (mu / omega_earth^2)^(1/3);
    elements = struct( ...
        'a_km', geostationary_radius, ...
        'e', 0, ...
        'inclination_deg', 0, ...
        'arg_periapsis_deg', 0, ...
        'raan_deg', -97.75, ...
        'true_anomaly0_deg', 0, ...
        'orbit_count', 1, ...
        'greenwich_angle0_deg', 0);
    observer = struct('longitude_east_deg', -97.75, 'latitude_deg', 0);
    result = ground_track_analysis(elements, observer, 181);
    assert(max(abs(wrap_to_180(result.longitude_east_deg + 97.75))) < 1e-8);
    assert(max(abs(result.latitude_geocentric_deg)) < 1e-12);
    assert(min(result.elevation_deg) > 89.999999);
    assert(all(result.visible));
    assert(isequal(size(result.r_eci_km), [3, 181]));
    assert(all(isfinite(result.range_km)));
end
