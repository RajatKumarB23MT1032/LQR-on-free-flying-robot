function dx = astrobee(x, m, l, G_body, u)

Ig = m * l^2 / 6;
theta = x(3);
R = [cos(theta), -sin(theta);
    sin(theta),  cos(theta)];

w_body  = G_body * u;
F_world = R * w_body(1:2);
tau     = w_body(3);

dx    = zeros(6, 1);
dx(1) = x(4);
dx(2) = x(5);
dx(3) = x(6);
dx(4) = F_world(1) / m;
dx(5) = F_world(2) / m;
dx(6) = tau / Ig;
end