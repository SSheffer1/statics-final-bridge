
clear; clc; close all

%% Bridge parameters
g = 9.81;
m = 0.5;
P = m*g/2;

a = 0.17; % 4 beam length
L = 14*a;
xC = 2*a;
xM = 12*a;

nodes = (0:14)*a;

%% Sensor geometry
h = 0.17;

M = [12*a,0];
N = [13*a,0];
T = [12*a,0.34];
U = [13*a,0.255];

uTU = (T-U)/norm(T-U);
uMU = (M-U)/norm(M-U);
uMN = (M-N)/norm(M-N);

A = [uTU(1), uMU(1), uMN(1);
     uTU(2), uMU(2), uMN(2);
     0,      0,     -U(2)];

%% Calculate influence lines
IL = zeros(4,length(nodes));

for k = 1:length(nodes)

    x = nodes(k);

    % Reactions under a unit load
    RM = (x-xC)/(xM-xC);

    % Sensor 1: JK
    xMoment = 9*a;

    IL(1,k) = (RM*(xM-xMoment) ...
        - max(x-xMoment,0))/h;

    % Sensors 2, 3 and 4
    if k > 13

        B = [0;
             1;
             x-U(1)];

        IL(2:4,k) = A\B;

    end
end

%% Moving train parameters
nMass = 5;
spacing = a;
trainLength = (nMass-1)*spacing;

Ttotal = 165;
dt = 0.05;
t = 0:dt:Ttotal;

v = (L+trainLength+2*a)/Ttotal;

% Right-to-left movement
positions = L+a-v*t' ...
    +(0:nMass-1)*spacing;

%% Superposition of moving loads
forces = zeros(4,length(t));

xIL = [-a,nodes,L+a];
IL = [zeros(4,1),IL,zeros(4,1)];

for k = 1:length(t)

    for j = 1:nMass

        x = positions(k,j);

        for s = 1:4

            influence = interp1(xIL,IL(s,:), ...
                x,'linear',0);

            forces(s,k) = forces(s,k) ...
                + P*influence;

        end
    end
end

%% Plot theoretical results
names = {'Sensor 1 - JK', ...
         'Sensor 2 - TU', ...
         'Sensor 3 - MU', ...
         'Sensor 4 - MN'};

colors = {'b','g','m','c'};

figure

for k = 1:4

    subplot(2,2,k)

    plot(t,forces(k,:),colors{k}, ...
        'LineWidth',2)

    yline(0,'--')
    xlabel('Time (s)')
    ylabel('Force (N)')
    title(names{k})
    xlim([0 Ttotal])
    grid on

end

sgtitle('Theoretical Moving Train Analysis')

%% Plot influence lines
figure

for k = 1:4

    subplot(2,2,k)

    plot(xIL,IL(k,:),colors{k}, ...
        'LineWidth',2)

    yline(0,'--')
    xlabel('Load Position (m)')
    ylabel('Influence Coefficient')
    title(names{k})
    grid on

end

sgtitle('Influence Lines for Sensor Members')

%% Display results
fprintf('\nTHEORETICAL RESULTS\n')

for k = 1:4

    fprintf('\n%s\n',names{k})
    fprintf('Maximum: %.3f N\n',max(forces(k,:)))
    fprintf('Minimum: %.3f N\n',min(forces(k,:)))

end