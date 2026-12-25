function C = experiment_config()

    C.N = 1000;
    C.maxSteps = 100;
    C.maxDigits = 30;
    C.excludePrimes = true;

    C.root = fileparts(mfilename('fullpath'));
    C.results = fullfile(C.root, 'results');
    C.figures = fullfile(C.root, 'figures');
    C.logs = fullfile(C.root, 'logs');

    if ~exist(C.results, 'dir')
        mkdir(C.results);
    end

    if ~exist(C.figures, 'dir')
        mkdir(C.figures);
    end

    if ~exist(C.logs, 'dir')
        mkdir(C.logs);
    end

end
