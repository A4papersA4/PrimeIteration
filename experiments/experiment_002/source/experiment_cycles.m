clear;
clc;

C = experiment_config();

load(fullfile(C.results, ...
    'experiment_results.mat'), 'T', 'Histories');

F = T(T.Status == "FIXED", :);

FixedPoints = unique(F.FinalValue);

fprintf('\n=== Composite Fixed Points ===\n');

for i = 1:numel(FixedPoints)

    q = FixedPoints(i);

    fprintf('Fixed point: %s | Basin samples: %d\n', ...
        char(q), sum(F.FinalValue == q));

end

writetable(F, ...
    fullfile(C.results, 'fixed_points.csv'));

idx = find(T.Status == "CYCLE");

fprintf('\n=== Periodic Cycles ===\n');

for i = 1:numel(idx)

    j = idx(i);

    first = T.CycleStart(j) + 1;
    last = first + T.CycleLength(j) - 1;

    orbit = Histories{j};

    fprintf('Initial: %d | Period: %d\n', ...
        T.Initial(j), T.CycleLength(j));

    disp(orbit(first:last));

end

writetable(T(idx, :), ...
    fullfile(C.results, 'periodic_cycles.csv'));
