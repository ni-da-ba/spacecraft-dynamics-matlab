function dx = two_body_dynamics(~, x, mu)
%TWO_BODY_DYNAMICS Cartesian unforced two-body equations of motion.
    r = x(1:3);
    v = x(4:6);
    dx = [v; -mu * r / norm(r)^3];
end
