function angle = wrap_to_180(angle)
%WRAP_TO_180 Wrap degrees to the half-open interval [-180, 180).
    angle = mod(angle + 180, 360) - 180;
end
