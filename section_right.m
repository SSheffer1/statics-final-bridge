clear; clc;

% Masses and gravity
mass = 0.500    % kg
g  = 9.81;        % m/s^2

% Known member lengths (cm)
L_TM = 36;
L_UN = 25;
L_MN = 18;
L_NO = L_MN;

% Calculated lengths (cm)
L_UM = sqrt((L_UN)^2+(L_MN)^2);
L_UTY = L_TM - L_UN;
L_UT = sqrt((L_UTY)^2+(L_MN)^2);

% Member direction ratios (x and y parts of each member)
UT_x = L_MN/L_UT;    UT_y = L_UTY/L_UT;
UM_x = L_MN/L_UM;    UM_y = L_UN/L_UM;

% Joint Forces
F_N = 0;
F_O = 0;

% Member forces (N)
F_UT = 0;
F_UM = 0;
F_NM = 0;

% Weight on O and N each loop bool value
%  loop: 1 2 3 4 5
wgt_O = [0 1 1 0 0];
wgt_N = [0 0 1 1 0];

W = mass/2 * g;   % each side truss carries half the weight

for k = 1:5
    F_O = wgt_O(k) * W;
    F_N = wgt_N(k) * W;

    % Sum M about U: 0 = -F_O(L_NO) - F_NM(L_UN)
    F_NM(k) = -F_O*L_NO / L_UN;

    % Sum Fx: 0 = -F_UT(UT_x) - F_UM(UM_x) - F_NM
    % Sum Fy: 0 =  F_UT(UT_y) - F_UM(UM_y) - F_N - F_O
    %      F_UT    F_UM
    A = [ -UT_x,  -UM_x ;      % sum Fx = F_NM
           UT_y,  -UM_y ];     % sum Fy = F_N + F_O
    F = A \ [F_NM(k); F_N + F_O];
    F_UT(k) = F(1);
    F_UM(k) = F(2);
end
