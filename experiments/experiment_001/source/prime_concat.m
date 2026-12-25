function y = prime_concat(n)

    n = sym(n);

    if ~isAlways(n >= 2) || ~isAlways(n == floor(n))
        error('Input must be an integer greater than 1.');
    end

    if isprime(n)
        y = n;
        return;
    end

    p = sort(unique(factor(n)));

    s = '1';

    for k = 1:numel(p)
        s = [s, char(p(k))];
    end

    y = sym(s);

end
