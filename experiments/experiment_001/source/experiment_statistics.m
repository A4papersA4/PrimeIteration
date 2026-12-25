clear;
clc;

C = experiment_config();

load(fullfile(C.results, ...
    'experiment_results.mat'), 'T');

P = T(T.Status == "PRIME", :);

if isempty(P)
    error('No confirmed terminating samples.');
end

figure('Color', 'w');

scatter(P.Initial, P.StopTime, 15, 'filled');

xlabel('Initial integer');
ylabel('Stopping time');
title('Initial Integer vs. Stopping Time');
grid on;

exportgraphics(gcf, ...
    fullfile(C.figures, 'stopping_time_scatter.png'), ...
    'Resolution', 300);

figure('Color', 'w');

histogram(P.StopTime, 'BinMethod', 'integers');

xlabel('Stopping time');
ylabel('Frequency');
title('Stopping Time Distribution');
grid on;

exportgraphics(gcf, ...
    fullfile(C.figures, 'stopping_time_distribution.png'), ...
    'Resolution', 300);

P = sortrows(P, 'Initial');

M = cummax(P.StopTime);

figure('Color', 'w');

stairs(P.Initial, M, 'LineWidth', 1.5);

xlabel('Upper bound N');
ylabel('Observed maximum stopping time');
title('Maximum Observed Stopping Time');
grid on;

exportgraphics(gcf, ...
    fullfile(C.figures, 'maximum_stopping_time.png'), ...
    'Resolution', 300);

fprintf('Mean: %.4f\n', mean(P.StopTime));
fprintf('Median: %.4f\n', median(P.StopTime));
fprintf('Observed maximum: %d\n', max(P.StopTime));

Records = table(P.Initial, P.StopTime, M, ...
    'VariableNames', ...
    {'Initial', 'StopTime', 'ObservedMaximum'});

writetable(Records, ...
    fullfile(C.results, 'stopping_time_records.csv'));
