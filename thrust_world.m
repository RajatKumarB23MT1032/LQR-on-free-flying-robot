function U = thrust_world(x, W, pinvG_body, n_null, tol)
U_MAX = 0.6;
th = x(3);
c  = cos(th);
s  = sin(th);

T = [c, -s, 0;
    s,  c, 0;
    0,  0, 1];

pinvG_world = pinvG_body * T';      % one matrix multiply — no pinv recompute
U = allocate_thrust(W, pinvG_world, n_null, tol);
if ~isempty(U)
    U = min(U, U_MAX);
end
end