# PrimeIteration

Distinct Prime Factor Concatenation with Unity.

## Mathematical rule

For each composite integer, select 1 and all
distinct prime divisors. Sort them in ascending
order and concatenate their decimal representations.

Stop when a prime is reached.

## Requirements

- MATLAB
- Symbolic Math Toolbox

## Quick start

    test_project
    run_all

## Configuration

Edit experiment_config.m to change:

- N: upper bound of initial integers
- maxSteps: iteration limit
- maxDigits: decimal digit limit

## Classification

PRIME: prime reached
FIXED: composite fixed point
CYCLE: periodic orbit
LIMIT: unresolved within computational limits

LIMIT does not imply divergence.

## Output

results/ - CSV and MAT data
figures/ - PNG figures
logs/    - Reserved for experiment logs

## Research limitations

Finite experiments cannot establish infinite divergence.
Large integer factorization may be computationally expensive.
Important primality results require independent verification.
