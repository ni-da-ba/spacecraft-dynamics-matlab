function energy = specific_energy(r, v, mu)
%SPECIFIC_ENERGY Return two-body specific mechanical energy.
    energy = dot(v, v) / 2 - mu / norm(r);
end
