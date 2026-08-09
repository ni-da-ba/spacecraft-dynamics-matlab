function dx = tangential_thrust_dynamics(~, x, mu, thrust_acceleration)
%TANGENTIAL_THRUST_DYNAMICS Two-body motion with acceleration along velocity.
    r = x(1:3);
    v = x(4:6);
    if norm(v) == 0
        error('tangential_thrust_dynamics:ZeroVelocity', ...
            'Tangential thrust direction is undefined at zero velocity.');
    end
    dx = [v; -mu * r / norm(r)^3 + thrust_acceleration * v / norm(v)];
end
