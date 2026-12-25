function test_project()

    fprintf('\n=== PrimeIteration Self-Test ===\n');

    inputs = [4, 9, 14, 25, 30, 60, 77, 135];

    expected = ["12", "13", "127", "15", ...
                "1235", "1235", "1711", "135"];

    for i = 1:numel(inputs)

        actual = string(char(prime_concat(inputs(i))));

        assert(actual == expected(i), ...
            'Transformation test failed.');

        fprintf('PASS: %d -> %s\n', ...
            inputs(i), char(actual));

    end

    R = detect_orbit(14, 10, 20);

    assert(R.status == "PRIME");
    assert(R.stopTime == 1);
    assert(strcmp(R.final, '127'));

    fprintf('PASS: Prime termination\n');

    R = detect_orbit(25, 10, 20);

    assert(R.status == "FIXED");
    assert(R.cycleLength == 1);
    assert(strcmp(R.final, '135'));

    fprintf('PASS: Composite fixed point\n');

    R = detect_orbit(14, 0, 20);

    assert(R.status == "LIMIT");

    fprintf('PASS: Iteration limit\n');

    R = detect_orbit(60, 10, 2);

    assert(R.status == "LIMIT");
    assert(R.reason == "DIGIT_LIMIT");

    fprintf('PASS: Digit limit\n');
    R = detect_orbit(14,10,2);
    assert(R.status == "PRIME" && R.stopTime == 1);
    fprintf('PASS: Prime beyond digit limit\n');

    fprintf('\nAll self-tests passed.\n');

end
