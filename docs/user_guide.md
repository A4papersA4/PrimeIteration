# User guide | 使用指南

Open MATLAB, change to the project directory, run the self-test and then run the experiment.

打开 MATLAB，进入工程目录，先运行自检，再运行实验。

```matlab
cd('C:\Users\Administrator\Desktop\PrimeIteration')
test_project
run_all
```

Edit experiment_config.m to set N, maxSteps, maxDigits and excludePrimes. To resume, keep the configuration and paths identical. For a fresh run, first move the existing working results and figures directories to a safe location, including the checkpoint. Do not alter archived experiments.

编辑 experiment_config.m 设置初始上限、迭代上限、分解位数限制及是否排除质数。续算须保持配置及路径一致。新实验前将工作结果、图片目录及检查点移至安全位置，不要修改历史档案。

```matlab
R = detect_orbit(sym('25'),100,30);
disp(R.history);
disp(R.status);
```

For large initial integers use decimal strings, not double literals. Completed runs are archived by run_all. A slow factorization may take a long time; LIMIT is not a timeout guarantee.

大整数初值应使用十进制字符串，而非双精度字面量。run_all 会归档完成的实验。困难分解可能耗时很久，LIMIT 并非超时保证。