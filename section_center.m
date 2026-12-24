clear; clc;

% Center section: everything between the left cut (RS, RC, BC) and the
% right cut (UT, UM, NM), standing on the legs at C and M.
%   S = top of the left tower (above C),  R = top of the left arm (above B)
%   T = top of the right tower (above M), U = top of the right arm (above N)
% The arms load the center section through the cut members, and the legs
% hold it up: C is a pin (R_Cx, R_Cy), M is a roller (R_My).

% Masses and gravity
mass = 0.500;    % kg
g  = 9.81;       % m/s^2

% Known member lengths (cm)
L_TM = 36;       % tower height (same on both sides)
L_UN = 25;       % arm height (same on both sides)
L_MN = 18;       % panel width
L_CM = 10*L_MN;  % center span, C to M (180)

% Calculated lengths (cm)
L_UM = sqrt((L_UN)^2+(L_MN)^2);
L_UTY = L_TM - L_UN;
L_UT = sqrt((L_UTY)^2+(L_MN)^2);

% Member direction ratios (same on both sides, mirrored)
UT_x = L_MN/L_UT;    UT_y = L_UTY/L_UT;
UM_x = L_MN/L_UM;    UM_y = L_UN/L_UM;

W = mass/2 * g;   % each side truss carries half the weight

% Train: 5 weights, one panel apart, entering at O and moving right to left
% one point per loop. Points 1..15 are A..O.
%   loop 1: train not on yet, loop 2: front weight at O, ...
%   loop 21: last weight has left A
x = (0:14)*L_MN - 2*L_MN;    % x of each point from C (A = -36, M = 180, O = 216)

for k = 1:21
    % Which points have a weight on them this loop
    front = 17 - k;
    on = zeros(1,15);
    idx = front:front+4;
    on(idx(idx >= 1 & idx <= 15)) = 1;
    F_pt = on * W;                 % load at each point (N)

    % ---- Right arm (same as section_right.m)
    F_N = F_pt(14);   F_O = F_pt(15);
    F_NM = -F_O*L_MN / L_UN;
    A = [ -UT_x,  -UM_x ;
           UT_y,  -UM_y ];
    F = A \ [F_NM; F_N + F_O];
    F_UT = F(1);   F_UM = F(2);

    % ---- Left arm (same as section_left.m)
    F_B = F_pt(2);    F_A = F_pt(1);
    F_BC = -F_A*L_MN / L_UN;
    A = [  UT_x,   UM_x ;
           UT_y,  -UM_y ];
    F = A \ [-F_BC; F_B + F_A];
    F_RS = F(1);   F_RC = F(2);

    % ---- Cut member forces acting ON the center section
    % (each member pulls the center section toward the arm it was cut from)
    % right cut:  at T toward U,  at M toward U,  at M toward N
    Fx_T =  F_UT*UT_x;   Fy_T = -F_UT*UT_y;
    Fx_M =  F_UM*UM_x + F_NM;   Fy_M = F_UM*UM_y;
    % left cut:   at S toward R,  at C toward R,  at C toward B
    Fx_S = -F_RS*UT_x;   Fy_S = -F_RS*UT_y;
    Fx_C = -F_RC*UM_x - F_BC;   Fy_C = F_RC*UM_y;

    % Train weights sitting on the center deck, C through M (points 3..13)
    F_ctr = F_pt(3:13);
    x_ctr = x(3:13);

    % Sum Fx: 0 = R_Cx + Fx_S + Fx_C + Fx_T + Fx_M
    R_Cx(k) = -(Fx_S + Fx_C + Fx_T + Fx_M);

    % Sum M about C: 0 = R_My(L_CM) - Fx_S(L_TM) - Fx_T(L_TM) + (Fy_T + Fy_M)(L_CM)
    %                    - sum(F_ctr .* x_ctr)
    R_My(k) = ( Fx_S*L_TM + Fx_T*L_TM - (Fy_T + Fy_M)*L_CM ...
                + sum(F_ctr .* x_ctr) ) / L_CM;

    % Sum Fy: 0 = R_Cy + R_My + Fy_S + Fy_C + Fy_T + Fy_M - sum(F_ctr)
    R_Cy(k) = -R_My(k) - (Fy_S + Fy_C + Fy_T + Fy_M) + sum(F_ctr);
end
