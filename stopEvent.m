% function [value,isterminal,direction] = stopEvent(t,x,x_ref)
% 
% pos_error = norm(x(1:2)-x_ref(1:2));
% theta_error = abs(x(3)-x_ref(3));
% vel = norm(x(4:6));
% 
% tol_pos = 0.01;
% tol_theta = 0.01;
% tol_vel = 0.01;
% 
% value = max([ ...
%     pos_error-tol_pos,...
%     theta_error-tol_theta,...
%     vel-tol_vel]);
% 
% isterminal = 1;
% direction = -1;
% 
% end




function [value,isterminal,direction] = stopEvent(t,x,x_ref,K)

pos_error   = norm(x(1:2) - x_ref(1:2));
theta_error = abs(x(3) - x_ref(3));
vel_error   = norm(x(4:6));

e = x - x_ref;
W = -K*e;
wrench_error = norm(W);

tol_pos    = 1e-2;     % 1 cm
tol_theta  = 1e-2;     % rad
tol_vel    = 1e-2;     % m/s
tol_wrench = 1e-3;     % N or N.m

value = max([ ...
    pos_error   - tol_pos,...
    theta_error - tol_theta,...
    vel_error   - tol_vel,...
    wrench_error - tol_wrench]);

isterminal = 1;      % Stop integration
direction  = -1;     % Detect positive -> negative crossing

end