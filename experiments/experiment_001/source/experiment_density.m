clear;
clc;

C = experiment_config();

load(fullfile(C.results, ...
    'experiment_results.mat'), 'T');

T = sortrows(T, 'Initial');

Count = (1:height(T))';

isPrime = T.Status == "PRIME";
isFixed = T.Status == "FIXED";
isCycle = T.Status == "CYCLE";
isUnknown = T.Status == "LIMIT";

LowerBound = cumsum(isPrime) ./ Count;

UpperBound = ...
    cumsum(isPrime | isUnknown) ./ Count;

FixedRatio = cumsum(isFixed) ./ Count;
CycleRatio = cumsum(isCycle) ./ Count;
UnknownRatio = cumsum(isUnknown) ./ Count;

figure('Color', 'w');
hold on;

plot(T.Initial, LowerBound, 'LineWidth', 1.5);
plot(T.Initial, UpperBound, '--', 'LineWidth', 1.5);
plot(T.Initial, FixedRatio, 'LineWidth', 1.2);
plot(T.Initial, CycleRatio, 'LineWidth', 1.2);
plot(T.Initial, UnknownRatio, 'LineWidth', 1.2);

xlabel('Upper bound N');
ylabel('Proportion');
title('Empirical Orbit Classification');

legend('Termination lower bound', ...
       'Termination upper bound', ...
       'Fixed point ratio', ...
       'Periodic cycle ratio', ...
       'Unresolved ratio', ...
       'Location', 'best');

ylim([0, 1]);
grid on;
hold off;

exportgraphics(gcf, ...
    fullfile(C.figures, 'orbit_density.png'), ...
    'Resolution', 300);

D = table(T.Initial, LowerBound, UpperBound, ...
    FixedRatio, CycleRatio, UnknownRatio, ...
    'VariableNames', ...
    {'Initial', 'LowerBound', 'UpperBound', ...
     'FixedRatio', 'CycleRatio', 'UnknownRatio'});

writetable(D, ...
    fullfile(C.results, 'density_results.csv'));
