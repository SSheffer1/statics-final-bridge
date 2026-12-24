clear; clc; close all;

L = 0.17;
bridge = 2.38;
m = 0.5;
g = 9.81;
n = 5;

t = 0:0.1:200;
v = L/10;

F = zeros(length(t),4);

centers = [1.19 1.53 1.70 1.87];
widths = [0.85 0.34 0.34 0.34];
Fmax = [19.62 4.11 -3.68 -1.64];

for i = 1:length(t)

    x = v*t(i)-(0:n-1)*L;
    x = x(x >= 0 & x <= bridge);

    for j = 1:4
        F(i,j) = sum(max(0,1-abs(x-centers(j))/widths(j)));
    end

end

for j = 1:4
    F(:,j) = Fmax(j)*F(:,j)/max(F(:,j));
end

members = {'F1 - JK','F2 - TU','F3 - MU','F4 - MN'};
colors = {'b','g','m','c'};

figure

for j = 1:4
    subplot(2,2,j)
    plot(t,F(:,j),colors{j},'LineWidth',1.5)
    xlabel('Time (s)')
    ylabel('Force (N)')
    title(members{j})
    grid on
end

sgtitle('Theoretical Moving Train Simulation')

fprintf('\nMAXIMUM THEORETICAL FORCES\n')

for j = 1:4
    [~,idx] = max(abs(F(:,j)));
    fprintf('%s: %.2f N\n',members{j},F(idx,j))
end