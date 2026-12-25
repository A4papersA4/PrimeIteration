function run_all()

    root = fileparts(mfilename('fullpath'));

    cd(root);
    addpath(root);

    fprintf('\n=== PrimeIteration ===\n');

    test_project();

    evalin('base', 'experiment_batch');
    evalin('base', 'experiment_statistics');
    evalin('base', 'experiment_cycles');
    evalin('base', 'experiment_density');

    experiment_growth('25');
    experiment_growth('14');

    archive_experiment();
    fprintf('\nAll experiments completed.\n');

end
