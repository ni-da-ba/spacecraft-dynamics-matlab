function [az, el] = compute_az_el(r_rel, obs_lon_west, obs_lat)
    % Recovered 2025 helper. Preserved for provenance; not used by modern code.
    % Convert observer's WEST longitude (0-360 deg W) to EAST radians (0-2*pi)
    obs_lon_east_rad = deg2rad(mod(-obs_lon_west, 360));

    % Convert observer's latitude to radians
    obs_lat_rad = deg2rad(obs_lat);

    % SEZ matrix
    SEZ_matrix = [
        -sin(obs_lat_rad)*cos(obs_lon_east_rad), ...
        -sin(obs_lat_rad)*sin(obs_lon_east_rad), cos(obs_lat_rad);
        -sin(obs_lon_east_rad), cos(obs_lon_east_rad), 0;
        cos(obs_lat_rad)*cos(obs_lon_east_rad), ...
        cos(obs_lat_rad)*sin(obs_lon_east_rad), sin(obs_lat_rad)
    ];

    % Transform ECEF to SEZ
    SEZ = SEZ_matrix * r_rel;

    % Calculate elevation/azimuth. Note: this archival azimuth is south-zero.
    range = norm(SEZ);
    el = asind(SEZ(3) / range);
    az = atan2d(SEZ(2), SEZ(1));
end
