# Methodology | 实验方法

Enumerate composites from 2 through N. Record the initial state at step zero. Test primality, then repetition, then resource limits before computing another factorization. The first two archives used the older digit-limit-first order.

枚举 2 至 N 的合数，初始状态记为第 0 步。新版依次检查素性、重复状态、资源限制，再进行下一次分解。前两批使用旧版位数优先顺序。

| Field / 字段 | Meaning / 含义 |
|---|---|
| Initial | Initial integer / 初始整数 |
| Status | PRIME: prime / 质数；FIXED: fixed point / 不动点；CYCLE: cycle / 周期；LIMIT: unresolved / 未确定 |
| Reason | Classification reason / 分类原因 |
| Steps | Transformations performed / 已执行变换次数 |
| StopTime | First prime step, otherwise NaN / 首次到达质数的步数，否则 NaN |
| CycleStart, CycleLength | Zero-based cycle entry and period / 从零计的循环入口及周期 |
| MaxDigits | Largest observed decimal length / 最大观测位数 |
| FinalValue | Last observed integer / 末端整数 |
| ElapsedTime | Sample computation time in seconds / 单样本计算耗时（秒） |

Use symbolic integers and retain decimal strings. Spreadsheet software may round long integers; do not use rounded values for verification. MAT archives retain histories.

使用符号整数并保留十进制字符串。电子表格软件可能舍入长整数，不得使用舍入值复核。MAT 档案保留轨道历史。

For a fixed sample, the terminating fraction lies between PRIME/total and (PRIME+LIMIT)/total, conditional on correct classifications. This is not an asymptotic density estimate with a proven error bound.

在分类正确的前提下，固定样本的真实终止比例介于 PRIME/总数和 (PRIME+LIMIT)/总数之间。这不是具有已证明误差界的渐近密度估计。