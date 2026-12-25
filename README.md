# PrimeIteration

**Iteration of Distinct Prime Factor Concatenation with Unity | 含 1 的互异质因数拼接迭代研究**

Version / 版本: `v0.2.0-alpha` · Experimental number theory / 实验数论

## Introduction | 项目简介

This independent research project studies an integer dynamical system defined by concatenating 1 and distinct prime divisors in increasing order. The author independently considered the variant without 1 in 2024; priority for the present variant has not been established.

本独立研究项目考察将 1 与互异质因数按升序拼接形成的整数动力系统。作者于 2024 年独立思考过不含 1 的变体；当前变体的学术优先权尚未确定。

## Definition | 数学定义

For integers $n\ge2$, primes are absorbing states. For composite $n$ with distinct prime divisors $p_1<\cdots<p_r$, define decimal concatenation by

对于整数 $n\ge2$，质数为吸收状态；若合数 $n$ 的互异质因数为 $p_1<\cdots<p_r$，定义十进制拼接变换：

$$F(n)=\begin{cases}n,&n\text{ prime},\\1\Vert p_1\Vert\cdots\Vert p_r,&n\text{ composite}.\end{cases}$$

Examples / 示例：$14\to127$；$25\to15\to135\to135$。

## Established results | 已证明性质

Composite integers with equal radicals have identical subsequent orbits. The integer 135 is a composite fixed point, and infinitely many integers enter it. Every infinite nonrepeating orbit tends to infinity, although existence is not established.

根基相同的合数具有相同的后续轨道；135 是合数不动点，且存在无穷多个进入该点的整数。任何无限且不重复的轨道均趋于无穷，但其存在性尚未证明。

[Definitions and proofs / 定义与证明](docs/mathematics.md)

## Experiments | 计算实验

The following table reports the original archived classifications. Experiments overlap; sample counts must not be added. The third experiment fixes the earlier classification-order defect.

下表保留各批原始分类。实验范围重叠，不应累加样本数。第三批修复了此前的分类顺序缺陷。

| Experiment / 实验 | N | Samples / 样本 | Prime / 质数 | Fixed / 不动点 | Cycle / 周期 | Limit / 未确定 | Max stop / 最大停止时间 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 001 | 1000 | 831 | 675 | 26 | 0 | 130 | 17 |
| 002 | 1000 | 831 | 693 | 26 | 0 | 112 | 25 |
| 003 | 2500 | 2132 | 1791 | 35 | 0 | 306 | 27 |

![Stopping time distribution / 停止时间分布](experiments/experiment_003/figures/stopping_time_distribution.png)

![Observed maximum / 已观测最大停止时间](experiments/experiment_003/figures/maximum_stopping_time.png)

![Orbit classification / 轨道分类比例](experiments/experiment_003/figures/orbit_density.png)

The observed maximum is a lower bound on the maximum finite stopping time, not a proven upper bound. Unresolved trajectories are not evidence of divergence.

已观测最大值是最大有限停止时间的下界，而非已证明的上界。未确定轨道不能视为发散证据。

## Reproduction | 实验复现

Requires MATLAB and Symbolic Math Toolbox. Run the self-tests before starting an experiment.

需要 MATLAB 与 Symbolic Math Toolbox。实验前先运行自检。

```matlab
test_project
run_all
```

[User guide / 使用指南](docs/user_guide.md) · [Methodology / 实验方法](docs/methodology.md)

## Research roadmap | 研究路线

Investigate nonperiodic infinite orbits, uniqueness of 135, higher-period cycles, stopping-time bounds, relative natural density and basins of attraction. Complete literature review and independent verification before making stronger claims.

研究非周期无限轨道、135 的唯一性、高阶周期、停止时间上界、相对自然密度和吸引域。在提出更强结论前完成文献查新和独立验证。

[Research questions / 研究问题](docs/open_problems.md) · [Limitations / 局限](docs/limitations.md)

## Archives | 实验档案

[001](experiments/experiment_001/README.md) · [002](experiments/experiment_002/README.md) · [003](experiments/experiment_003/README.md)

## Authorship and citation | 作者与引用

Author / 作者: **A4papersA4**. AI tools including ChatGPT assisted with formalization, programming, analysis and documentation. Cite the release and experiment archive when using these results.

包括 ChatGPT 在内的 AI 工具参与数学形式化、编程、分析和文档整理。引用时请注明发布版本与实验档案。

[Citation / 引用](CITATION.cff) · [Contributing / 贡献指南](CONTRIBUTING.md) · [Changelog / 更新日志](CHANGELOG.md)

No license has been selected. / 尚未选择许可证。