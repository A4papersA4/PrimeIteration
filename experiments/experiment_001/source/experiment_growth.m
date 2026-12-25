function experiment_growth(n)

    if nargin < 1
        n = '60';
    end

    C = experiment_config();

    R = detect_orbit(sym(n), ...
        C.maxSteps, C.maxDigits);

    t = (0:R.steps)';

    figure('Color', 'w');

    plot(t, R.digits, '-o', 'LineWidth', 1.5);

    xlabel('Iteration');
    ylabel('Decimal digits');
    title(['Orbit Growth: ', R.initial]);

    grid on;

    Orbit = table(t, string(R.history), ...
        R.digits, ...
        'VariableNames', ...
        {'Iteration', 'Integer', 'Digits'});

    writetable(Orbit, ...
        fullfile(C.results, ...
        ['orbit_', R.initial, '.csv']));

    exportgraphics(gcf, ...
        fullfile(C.figures, ...
        ['orbit_', R.initial, '.png']), ...
        'Resolution', 300);

    disp(Orbit);
    disp(R.status);

end
