function [C, S] = stumpff_functions(z)
%STUMPFF_FUNCTIONS Numerically stable Stumpff C(z) and S(z).

    if abs(z) < 1e-8
        C = 1/2 - z/24 + z^2/720 - z^3/40320 + z^4/3628800;
        S = 1/6 - z/120 + z^2/5040 - z^3/362880 + z^4/39916800;
    elseif z > 0
        root_z = sqrt(z);
        C = (1 - cos(root_z)) / z;
        S = (root_z - sin(root_z)) / root_z^3;
    else
        root_minus_z = sqrt(-z);
        C = (cosh(root_minus_z) - 1) / (-z);
        S = (sinh(root_minus_z) - root_minus_z) / root_minus_z^3;
    end
end
