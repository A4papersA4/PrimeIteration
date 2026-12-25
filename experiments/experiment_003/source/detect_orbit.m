function R = detect_orbit(n, maxSteps, maxDigits)

    if nargin < 2
        maxSteps = 100;
    end

    if nargin < 3
        maxDigits = 30;
    end

    n = sym(n);

    visited = containers.Map( ...
        'KeyType', 'char', ...
        'ValueType', 'double');

    history = cell(maxSteps + 1, 1);
    digitsHistory = zeros(maxSteps + 1, 1);

    status = "LIMIT";
    reason = "STEP_LIMIT";
    cycleLength = NaN;
    cycleStart = NaN;
    stopTime = NaN;

    for t = 0:maxSteps

        key = char(n);

        history{t + 1} = key;
        digitsHistory(t + 1) = length(key);

        if isprime(n)
            status = "PRIME";
            reason = "PRIME_REACHED";
            stopTime = t;
            break;
        end

        if isKey(visited, key)

            cycleStart = visited(key);
            cycleLength = t - cycleStart;

            if cycleLength == 1
                status = "FIXED";
            else
                status = "CYCLE";
            end

            reason = "REPEATED_INTEGER";
            break;
        end

        if length(key) > maxDigits
            reason = "DIGIT_LIMIT";
            break;
        end

        visited(key) = t;

        if t == maxSteps
            break;
        end

        n = cached_concat(n);

    end

    R.initial = history{1};
    R.status = status;
    R.reason = reason;
    R.steps = t;
    R.stopTime = stopTime;
    R.cycleLength = cycleLength;
    R.cycleStart = cycleStart;
    R.final = char(n);
    R.history = history(1:t + 1);
    R.digits = digitsHistory(1:t + 1);
    R.maxDigits = max(R.digits);

end
