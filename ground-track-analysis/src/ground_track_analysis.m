function result = ground_track_analysis(elements, observer, sample_count)
%GROUND_TRACK_ANALYSIS Propagate an elliptic orbit and compute observer geometry.
%
% Required ELEMENTS fields:
%   a_km, e, inclination_deg, arg_periapsis_deg, raan_deg,
%   true_anomaly0_deg, orbit_count, greenwich_angle0_deg
%
% Required OBSERVER fields:
%   longitude_east_deg, latitude_deg

    narginchk(2, 3);
    if nargin < 3
        sample_count = 2000;
    end
    required_elements = {'a_km', 'e', 'inclination_deg', ...
        'arg_periapsis_deg', 'raan_deg', 'true_anomaly0_deg', ...
        'orbit_count', 'greenwich_angle0_deg'};
    required_observer = {'longitude_east_deg', 'latitude_deg'};
    require_fields(elements, required_elements, 'elements');
    require_fields(observer, required_observer, 'observer');

    validateattributes(elements.a_km, {'numeric'}, {'real', 'finite', 'positive', 'scalar'});
    validateattributes(elements.e, {'numeric'}, {'real', 'finite', 'scalar', '>=', 0, '<', 1});
    validateattributes(elements.orbit_count, {'numeric'}, {'real', 'finite', 'positive', 'scalar'});
    validateattributes(sample_count, {'numeric'}, {'real', 'finite', 'integer', '>=', 2, 'scalar'});

    mu = 3.986004418e5;
    earth_radius_km = 6378.137;
    earth_rotation_rad_s = 7.2921150e-5;

    inclination = deg2rad_local(elements.inclination_deg);
    arg_periapsis = deg2rad_local(elements.arg_periapsis_deg);
    raan = deg2rad_local(elements.raan_deg);
    true_anomaly0 = deg2rad_local(elements.true_anomaly0_deg);
    greenwich_angle0 = deg2rad_local(elements.greenwich_angle0_deg);

    period_s = 2*pi*sqrt(elements.a_km^3 / mu);
    time_s = linspace(0, elements.orbit_count * period_s, sample_count);
    eccentric_anomaly0 = 2 * atan2( ...
        sqrt(1 - elements.e) * sin(true_anomaly0 / 2), ...
        sqrt(1 + elements.e) * cos(true_anomaly0 / 2));
    mean_anomaly0 = eccentric_anomaly0 - elements.e * sin(eccentric_anomaly0);
    mean_anomaly = mean_anomaly0 + sqrt(mu / elements.a_km^3) * time_s;
    eccentric_anomaly = solve_kepler_elliptic(elements.e, mean_anomaly);
    true_anomaly = 2 * atan2( ...
        sqrt(1 + elements.e) .* sin(eccentric_anomaly / 2), ...
        sqrt(1 - elements.e) .* cos(eccentric_anomaly / 2));

    rotation_pqw_to_eci = rotation_z(raan) * rotation_x(inclination) ...
        * rotation_z(arg_periapsis);
    semilatus_rectum = elements.a_km * (1 - elements.e^2);
    radius_km = semilatus_rectum ./ (1 + elements.e * cos(true_anomaly));
    r_pqw = [radius_km .* cos(true_anomaly); ...
             radius_km .* sin(true_anomaly); ...
             zeros(1, sample_count)];
    v_pqw = sqrt(mu / semilatus_rectum) * [ ...
        -sin(true_anomaly); ...
        elements.e + cos(true_anomaly); ...
        zeros(1, sample_count)];
    r_eci_km = rotation_pqw_to_eci * r_pqw;
    v_eci_km_s = rotation_pqw_to_eci * v_pqw;

    r_ecef_km = zeros(3, sample_count);
    v_ecef_km_s = zeros(3, sample_count);
    for k = 1:sample_count
        theta = greenwich_angle0 + earth_rotation_rad_s * time_s(k);
        eci_to_ecef = rotation_z(-theta);
        r_ecef_km(:, k) = eci_to_ecef * r_eci_km(:, k);
        v_ecef_km_s(:, k) = eci_to_ecef * v_eci_km_s(:, k) ...
            - cross([0; 0; earth_rotation_rad_s], r_ecef_km(:, k));
    end

    longitude_east_deg = wrap_to_180(atan2(r_ecef_km(2, :), ...
        r_ecef_km(1, :)) * 180 / pi);
    latitude_geocentric_deg = atan2(r_ecef_km(3, :), ...
        hypot(r_ecef_km(1, :), r_ecef_km(2, :))) * 180 / pi;

    observer_lon = deg2rad_local(observer.longitude_east_deg);
    observer_lat = deg2rad_local(observer.latitude_deg);
    observer_ecef_km = earth_radius_km * [ ...
        cos(observer_lat) * cos(observer_lon); ...
        cos(observer_lat) * sin(observer_lon); ...
        sin(observer_lat)];
    relative_ecef_km = r_ecef_km - observer_ecef_km;
    [azimuth_deg, elevation_deg, range_km] = ecef_to_az_el( ...
        relative_ecef_km, observer.longitude_east_deg, observer.latitude_deg);

    result = struct( ...
        'time_s', time_s, ...
        'period_s', period_s, ...
        'r_eci_km', r_eci_km, ...
        'v_eci_km_s', v_eci_km_s, ...
        'r_ecef_km', r_ecef_km, ...
        'v_ecef_km_s', v_ecef_km_s, ...
        'longitude_east_deg', longitude_east_deg, ...
        'latitude_geocentric_deg', latitude_geocentric_deg, ...
        'azimuth_deg', azimuth_deg, ...
        'elevation_deg', elevation_deg, ...
        'range_km', range_km, ...
        'visible', elevation_deg > 0);
end

function require_fields(value, fields, name)
    for k = 1:numel(fields)
        if ~isfield(value, fields{k})
            error('ground_track_analysis:MissingField', ...
                '%s.%s is required.', name, fields{k});
        end
    end
end

function radians = deg2rad_local(degrees)
    radians = degrees * pi / 180;
end

function matrix = rotation_x(angle)
    matrix = [1, 0, 0; 0, cos(angle), -sin(angle); 0, sin(angle), cos(angle)];
end

function matrix = rotation_z(angle)
    matrix = [cos(angle), -sin(angle), 0; sin(angle), cos(angle), 0; 0, 0, 1];
end
