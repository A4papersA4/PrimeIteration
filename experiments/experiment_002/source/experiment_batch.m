clear;
clc;

C = experiment_config();

Initial = (2:C.N)';

if C.excludePrimes
    Initial = Initial(~isprime(Initial));
end

Count = numel(Initial);

Status = strings(Count, 1);
Reason = strings(Count, 1);
Steps = zeros(Count, 1);
StopTime = nan(Count, 1);
CycleLength = nan(Count, 1);
CycleStart = nan(Count, 1);
MaxDigits = zeros(Count, 1);
FinalValue = strings(Count, 1);
ElapsedTime = zeros(Count, 1);
Histories = cell(Count, 1);

totalTimer = tic;

fprintf('Starting experiment: N = %d\n', C.N);
fprintf('Sample count: %d\n\n', Count);

for i = 1:Count

    singleTimer = tic;

    R = detect_orbit(Initial(i), ...
        C.maxSteps, C.maxDigits);

    Status(i) = R.status;
    Reason(i) = R.reason;
    Steps(i) = R.steps;
    StopTime(i) = R.stopTime;
    CycleLength(i) = R.cycleLength;
    CycleStart(i) = R.cycleStart;
    MaxDigits(i) = R.maxDigits;
    FinalValue(i) = string(R.final);
    Histories{i} = R.history;
    ElapsedTime(i) = toc(singleTimer);

    fprintf('[%d/%d] n=%d | %s | steps=%d\n', ...
        i, Count, Initial(i), ...
        char(Status(i)), Steps(i));

    % Save checkpoint every 100 samples
    if mod(i, 100) == 0

        save(fullfile(C.results, 'checkpoint.mat'), ...
            'C', 'i', 'Initial', 'Status', ...
            'Reason', 'Steps', 'StopTime', ...
            'CycleLength', 'CycleStart', ...
            'MaxDigits', 'FinalValue', ...
            'ElapsedTime', 'Histories');

    end

end

T = table(Initial, Status, Reason, Steps, ...
    StopTime, CycleLength, CycleStart, ...
    MaxDigits, FinalValue, ElapsedTime);

writetable(T, ...
    fullfile(C.results, 'experiment_results.csv'));

save(fullfile(C.results, 'experiment_results.mat'), ...
    'T', 'C', 'Histories');

fprintf('\n=== Experiment Summary ===\n');
fprintf('Total samples: %d\n', Count);
fprintf('Prime: %d\n', sum(Status == "PRIME"));
fprintf('Fixed: %d\n', sum(Status == "FIXED"));
fprintf('Cycle: %d\n', sum(Status == "CYCLE"));
fprintf('Unresolved: %d\n', sum(Status == "LIMIT"));
fprintf('Elapsed: %.2f seconds\n', toc(totalTimer));
