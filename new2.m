% ENR 251 - Cantilever Truss Bridge
% Moving train over the cantilever arm: forces in the three in-line
% sensor members TU, MU and MN, found from the equilibrium equations
% at every time step. Works in both MATLAB and Octave.
%
% Sign convention: positive = tension, negative = compression.
clear; clc; close all;

%% Bridge geometry (one side truss, paper Table 1)
a  = 0.18;              % panel width (m)
xM = 12*a;              % support under the tower
xN = 13*a;
xO = 14*a;              % free end of the cantilever arm

T = [xM, 0.36];         % top of tower
U = [xN, 0.25];         % top of arm above N
M = [xM, 0];
N = [xN, 0];

% Unit vectors along each member, pointing away from the cut free body
eUT = (T - U)/norm(T - U);
eUM = (M - U)/norm(M - U);
eNM = (M - N)/norm(M - N);

% Equilibrium of the free body right of the cut (nodes U, N, O):
%   sum Fx = 0, sum Fy = 0, sum M about U = 0
% TU and MU pass through U, so only MN has a moment about U: r x e,
% with r from U to N, where the MN force acts.
rUN = N - U;
mNM = rUN(1)*eNM(2) - rUN(2)*eNM(1);

A = [eUT(1), eUM(1), eNM(1);
     eUT(2), eUM(2), eNM(2);
     0,      0,      mNM];

%% Train
g = 9.81;
mCar  = 0.500;          % kg per mass
nCars = 5;
P = mCar*g/2;           % each side truss carries half of each mass (N)

stepTime = 5;           % train moves one node left every 5 s (as in the lab)
dt   = 0.05;            % 20 Hz, same as the force sensors
tEnd = 45;              % long enough for the whole train to clear the arm
t = 0:dt:tEnd;

%% Set up the plots
names  = {'TU', 'MU', 'MN'};
colors = {'g', 'm', 'c'};
F = nan(length(t), 3);  % NaN so unfinished parts of the curves don't draw

figure
for j = 1:3
    subplot(2,2,j)
    hLine(j) = plot(t, F(:,j), colors{j}, 'LineWidth', 1.5);
    hold on
    plot([0 tEnd], [0 0], 'k--')
    xlim([0 tEnd])
    ylim([-4 5])
    xlabel('Time (s)')
    ylabel('Force (N)')
    title(['Member ' names{j}])
    grid on
end

% Fourth panel: the cantilever arm with the train on it
subplot(2,2,4)
plot([xM-2*a, xO], [0 0], 'k-', 'LineWidth', 2)       % deck
hold on
plot([M(1) T(1) U(1) N(1)], [M(2) T(2) U(2) N(2)], 'k-')  % TM, TU, UN
plot([U(1) M(1)], [U(2) M(2)], 'k-')                  % UM
plot([U(1) xO], [U(2) 0.18], 'k-')                    % arm top chord
plot([xO xO], [0 0.18], 'k-')                         % end post
plot(xM, -0.02, 'k^', 'MarkerSize', 10, 'MarkerFaceColor', 'k')  % support
hCars = plot(nan, nan, 'rs', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
axis equal
xlim([xM-2*a, xO+a])
ylim([-0.1 0.45])
xlabel('Position (m)')
hTitle = title('t = 0.0 s');

% sgtitle is missing in Octave (and in MATLAB before R2018b)
if exist('sgtitle')
    sgtitle('Moving Train: Cantilever Arm Members')
else
    annotation('textbox', [0 0.95 1 0.05], 'String', ...
        'Moving Train: Cantilever Arm Members', 'EdgeColor', 'none', ...
        'HorizontalAlignment', 'center', 'FontWeight', 'bold', ...
        'FitBoxToText', 'off')
end

%% Time loop
for k = 1:length(t)

    % Front car starts at O and steps one node left every stepTime seconds.
    % The other cars follow one panel behind it.
    xFront = xO - floor(t(k)/stepTime)*a;
    xCars  = xFront + (0:nCars-1)*a;
    xCars  = xCars(xCars <= xO);              % cars not yet on the bridge

    % Only cars on the arm (right of support M) load the cut free body.
    % A car sitting on M goes straight into the support.
    xLoads = xCars(xCars > xM);

    % Right-hand side of A*F = b: the member terms must cancel the loads.
    % A downward load P at x has moment -P*(x - xU) about U.
    sumFy = P*length(xLoads);                 % total downward load
    sumMU = sum(P*(xLoads - U(1)));           % minus the loads' moment
    b = [0; sumFy; sumMU];

    F(k,:) = (A\b)';

    % Update the plots
    for j = 1:3
        set(hLine(j), 'YData', F(:,j));
    end
    set(hCars, 'XData', xCars, 'YData', 0.03 + 0*xCars);
    set(hTitle, 'String', sprintf('t = %.1f s', t(k)));
    drawnow
    pause(dt)

end

%% Results
fprintf('\nTHEORETICAL MEMBER FORCES  (P = %.2f N per car)\n', P)
for j = 1:3
    fprintf('%-3s max tension: %6.2f N   max compression: %6.2f N\n', ...
        names{j}, max(F(:,j)), min(F(:,j)))
end
