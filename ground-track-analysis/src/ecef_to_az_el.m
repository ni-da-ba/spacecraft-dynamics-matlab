function [azimuth_deg, elevation_deg, range] = ecef_to_az_el( ...
        relative_ecef, observer_lon_east_deg, observer_lat_deg)
%ECEF_TO_AZ_EL Convert an ECEF line-of-sight vector to local ENU angles.
%   Azimuth is clockwise from north in [0, 360). Elevation is positive above
%   the local spherical horizon.

    validateattributes(relative_ecef, {'numeric'}, {'real', 'finite', '2d'});
    if size(relative_ecef, 1) ~= 3
        error('ecef_to_az_el:InvalidShape', ...
            'The relative ECEF input must have three rows.');
    end
    validateattributes(observer_lon_east_deg, {'numeric'}, ...
        {'real', 'finite', 'scalar'});
    validateattributes(observer_lat_deg, {'numeric'}, ...
        {'real', 'finite', 'scalar', '>=', -90, '<=', 90});

    lon = observer_lon_east_deg * pi / 180;
    lat = observer_lat_deg * pi / 180;
    ecef_to_enu = [ ...
        -sin(lon),             cos(lon),            0; ...
        -sin(lat)*cos(lon),   -sin(lat)*sin(lon),  cos(lat); ...
         cos(lat)*cos(lon),    cos(lat)*sin(lon),  sin(lat)];
    enu = ecef_to_enu * relative_ecef;
    range = sqrt(sum(enu.^2, 1));
    if any(range == 0)
        error('ecef_to_az_el:ZeroRange', ...
            'Azimuth and elevation are undefined at zero range.');
    end

    azimuth_deg = mod(atan2(enu(1, :), enu(2, :)) * 180 / pi, 360);
    elevation_deg = asin(enu(3, :) ./ range) * 180 / pi;
end
