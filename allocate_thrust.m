function [U, alpha] = allocate_thrust(W, pinvG, n, tol)

Up = pinvG * W;

if isempty(n)

    U = max(Up,0);
    alpha = NaN;
    return;

end

lower = -Inf;
upper = Inf;

for j = 1:length(n)

    if abs(n(j)) < tol

        if Up(j) < -tol
            error('No feasible alpha exists.');
        end

    elseif n(j) > 0

        lower = max(lower,-Up(j)/n(j));

    else

        upper = min(upper,-Up(j)/n(j));

    end

end

if isfinite(lower)

    alpha = lower;

elseif isfinite(upper)

    alpha = upper;

else

    alpha = 0;

end

U = Up + alpha*n;

U(abs(U) < tol) = 0;
U(U < 0) = 0;

end

