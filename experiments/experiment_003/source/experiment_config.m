function C = experiment_config()

    C.N = 2500;
C.maxSteps = 200;
C.maxDigits = 50;
C.version = "0.2.0-alpha";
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
