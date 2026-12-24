clear; clc;

% Left cantilever arm, mirror image of section_right.m
%   S = top of the left tower (above C), mirror of T
%   R = top of the arm above B,          mirror of U
% Cut through RS, RC and BC; free body is left of the cut (nodes R, B, A).

% Masses and gravity
mass = 0.500;    % kg
g  = 9.81;       % m/s^2

% Known member lengths (cm)
L_SC = 36;
L_RB = 25;
L_BC = 18;
L_AB = L_BC;

% Calculated lengths (cm)
L_RC = sqrt((L_RB)^2+(L_BC)^2);
L_RSY = L_SC - L_RB;
L_RS = sqrt((L_RSY)^2+(L_BC)^2);

% Member direction ratios (x and y parts of each member)
RS_x = L_BC/L_RS;    RS_y = L_RSY/L_RS;
RC_x = L_BC/L_RC;    RC_y = L_RB/L_RC;

% Joint Forces
F_A = 0;
F_B = 0;

% Member forces (N)
F_RS = 0;
F_RC = 0;
F_BC = 0;

% Weight on B and A each loop bool value
% (train moves right to left, so it reaches B first)
%  loop: 1 2 3 4 5
wgt_B = [0 1 1 0 0];
wgt_A = [0 0 1 1 0];

W = mass/2 * g;   % each side truss carries half the weight

for k = 1:5
    F_B = wgt_B(k) * W;
    F_A = wgt_A(k) * W;

    % Sum M about R: 0 = F_A(L_AB) + F_BC(L_RB)
    F_BC(k) = -F_A*L_AB / L_RB;

    % Sum Fx: 0 = F_RS(RS_x) + F_RC(RC_x) + F_BC
    % Sum Fy: 0 = F_RS(RS_y) - F_RC(RC_y) - F_B - F_A
    %      F_RS    F_RC
    A = [  RS_x,   RC_x ;      % sum Fx = -F_BC
           RS_y,  -RC_y ];     % sum Fy = F_B + F_A
    F = A \ [-F_BC(k); F_B + F_A];
    F_RS(k) = F(1);
    F_RC(k) = F(2);
end
