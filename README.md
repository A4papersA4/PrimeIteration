# PrimeIteration

**Iteration of Distinct Prime Factor Concatenation with Unity**

**含 1 的互异质因数拼接迭代研究**

![Version](https://img.shields.io/badge/Version-v0.2.0--alpha-2563EB)
![Field](https://img.shields.io/badge/Field-Number%20Theory-7C3AED)
![Research](https://img.shields.io/badge/Research-Ongoing-D97706)
![MATLAB](https://img.shields.io/badge/MATLAB-Symbolic%20Math-B91C1C)
![Author](https://img.shields.io/badge/Author-A4papersA4-333333)

> An independent investigation into the mathematical structures, iterative behavior, and unresolved properties of prime factor concatenation.
>
> 一项关于质因数拼接的数学结构、迭代行为及未解决性质的独立研究。

---

## Contents | 目录

- [Research Background | 研究背景](#1-research-background--研究背景)
- [Mathematical Definition | 数学定义](#2-mathematical-definition--数学定义)
- [Examples | 迭代示例](#3-examples--迭代示例)
- [Established Results | 已证明性质](#4-established-results--已证明性质)
- [Research Questions | 研究问题](#5-research-questions--研究问题)
- [Computational Experiments | 计算实验](#6-computational-experiments--计算实验)
- [Experimental Observations | 实验发现](#7-experimental-observations--实验发现)
- [Research Framework | 研究框架](#8-research-framework--研究框架)
- [Reproducibility | 实验复现](#9-reproducibility--实验复现)
- [Project Structure | 项目结构](#10-project-structure--项目结构)
- [Research Limitations | 研究局限](#11-research-limitations--研究局限)
- [Research Roadmap | 研究路线](#12-research-roadmap--研究路线)
- [Academic Discussion | 学术交流](#13-academic-discussion--学术交流)
- [Authorship and Citation | 作者与引用](#14-authorship-and-citation--作者与引用)

---

## 1. Research Background | 研究背景

PrimeIteration is an independent experimental number theory project initiated by **A4papersA4**. It investigates a discrete integer dynamical system constructed through decimal concatenation of unity and distinct prime divisors.

PrimeIteration 是由 **A4papersA4** 发起的一项独立实验数论研究项目，主要研究通过数字 1 与互异质因数的十进制拼接所构造的离散整数动力系统。

The original transformation without unity was independently considered by the author in 2024. The present research introduces unity into the concatenation rule and investigates the resulting mathematical behavior.

作者于 2024 年独立思考过不包含数字 1 的质因数拼接变换。本项目在拼接规则中引入数字 1，并进一步研究由此产生的数学行为。

Despite its elementary construction, the transformation raises questions involving prime numbers, arithmetic functions, integer factorization, fixed points, periodic orbits, stopping times, and asymptotic density.

尽管该变换的构造十分初等，但其产生的问题涉及质数、算术函数、整数分解、不动点、周期轨道、停止时间以及渐近密度等多个数学领域。

The objective of PrimeIteration is not merely to generate numerical sequences, but to develop a systematic mathematical investigation combining theoretical reasoning, reproducible computation, and independent verification.

PrimeIteration 的目标并非仅仅生成整数数列，而是通过理论推导、可复现计算和独立验证，建立一套系统性的数学研究体系。

The originality and academic priority of the present transformation remain subject to further literature review.

当前变换的原创性及学术优先权仍有待进一步的数学文献查新。

---

## 2. Mathematical Definition | 数学定义

### 2.1 Prime factorization | 质因数分解

Let $n\geq2$ be an integer. By the fundamental theorem of arithmetic, its prime factorization is uniquely expressed as follows.

设 $n\geq2$ 为整数。根据算术基本定理，其质因数分解可以唯一表示为：

$$
n=\prod_{i=1}^{r}p_i^{a_i}
$$

where / 其中：

$$
p_1<p_2<\cdots<p_r,\qquad a_i\geq1.
$$

### 2.2 Concatenation transformation | 拼接变换

Let $\Vert$ denote decimal concatenation. Define the transformation $F$ on integers greater than or equal to 2.

记 $\Vert$ 为十进制拼接运算，在大于或等于 2 的整数集合上定义变换 $F$：

$$
F(n)=
\begin{cases}
n, & n\text{ is prime},\\
1\Vert p_1\Vert p_2\Vert\cdots\Vert p_r,
& n\text{ is composite}.
\end{cases}
$$

Every distinct prime divisor appears exactly once, regardless of its multiplicity. The prime divisors are arranged in increasing order, preceded by the digit 1.

每个互异质因数仅参与一次拼接，与其在质因数分解中的指数无关。所有质因数按升序排列，并在最前方添加数字 1。

Prime numbers are absorbing states under this transformation.

质数在该变换下为吸收状态。

### 2.3 Iterative orbit | 迭代轨道

For an initial integer $n$, define its orbit recursively.

对于初始整数 $n$，递归定义其迭代轨道：

$$
n_0=n,\qquad n_{k+1}=F(n_k).
$$

Equivalently / 等价地：

$$
n_k=F^k(n).
$$

### 2.4 Stopping time | 停止时间

The stopping time is the first iteration at which the orbit reaches a prime.

停止时间定义为迭代轨道首次到达质数时的迭代次数。

$$
\tau(n)=\inf\{k\geq0:F^k(n)\text{ is prime}\}.
$$

If the orbit never reaches a prime, define $\tau(n)=+\infty$.

若轨道始终无法到达质数，则定义 $\tau(n)=+\infty$。

---

## 3. Examples | 迭代示例

### Example 1: Prime termination | 示例一：质数终止

$$
14=2\times7
$$

$$
14\rightarrow127
$$

Since 127 is prime, the orbit terminates after one iteration.

由于 127 为质数，因此该轨道在一次迭代后终止。

$$
\tau(14)=1.
$$

### Example 2: Multiple iterations | 示例二：多次迭代

$$
4\rightarrow12\rightarrow123\rightarrow1341
$$

The transformation is repeatedly applied until a prime or a repeated integer is detected, or a computational limit is reached.

程序不断应用该变换，直到检测到质数、重复整数，或者达到计算资源限制。

### Example 3: Composite fixed point | 示例三：合数不动点

$$
25\rightarrow15\rightarrow135\rightarrow135\rightarrow\cdots
$$

Since

由于

$$
135=3^3\times5,
$$

we obtain / 可得：

$$
F(135)=135.
$$

Therefore / 因此：

$$
\tau(25)=\tau(135)=+\infty.
$$

---

## 4. Established Results | 已证明性质

The following results follow from the mathematical definition and elementary number theory, independently of computational experiments.

以下性质可以直接通过数学定义与初等数论进行证明，不依赖有限计算实验。

### 4.1 Orbit coalescence | 轨道合并

Define the radical of an integer by

定义整数的根基（radical）为：

$$
\operatorname{rad}(n)=\prod_{p\mid n}p.
$$

For composite integers $m$ and $n$,

对于合数 $m$ 与 $n$：

$$
\operatorname{rad}(m)=\operatorname{rad}(n)
$$

implies / 蕴含：

$$
F^k(m)=F^k(n),\qquad k\geq1.
$$

**Proof | 证明**

Equal radicals imply identical sets of distinct prime divisors. Consequently, the first concatenation results are identical. The remaining equalities follow by induction.

相同的根基意味着两个整数具有完全相同的互异质因数集合，因此第一次拼接结果相同。进一步由数学归纳法可知，其后续轨道始终相同。

### 4.2 Equality of stopping times | 停止时间相等

For composite integers with equal radicals,

对于具有相同根基的合数：

$$
\operatorname{rad}(m)=\operatorname{rad}(n)
\Longrightarrow
\tau(m)=\tau(n).
$$

This follows immediately from orbit coalescence and includes the case of infinite stopping times.

该性质可直接由轨道合并命题推出，并且包含停止时间为无穷的情形。

### 4.3 Existence of a composite fixed point | 合数不动点的存在性

The integer 135 is a composite fixed point.

整数 135 是一个合数不动点。

$$
135=3^3\times5
$$

$$
F(135)=1\Vert3\Vert5=135.
$$

The uniqueness of this composite fixed point has not been established.

该合数不动点的唯一性尚未得到证明。

### 4.4 Infinite families of nonterminating integers | 无穷非终止整数族

The following infinite families eventually enter the fixed point 135.

以下无穷整数族最终均进入不动点 135。

$$
5^a,\qquad a\geq2,
$$

$$
2^a5^b,\qquad a,b\geq1,
$$

$$
3^a5^b,\qquad a,b\geq1.
$$

Their corresponding trajectories are

其对应轨道分别为：

$$
5^a\rightarrow15\rightarrow135,
$$

$$
2^a5^b\rightarrow125\rightarrow15\rightarrow135,
$$

$$
3^a5^b\rightarrow135.
$$

Consequently, infinitely many composite integers have infinite stopping times.

因此，存在无穷多个停止时间为无穷的合数。

### 4.5 Growth of squarefree composites | 无平方因子合数的增长性质

For every squarefree composite integer $n$,

对于任意无平方因子的合数 $n$：

$$
F(n)>n.
$$

Let $d(p)$ denote the number of decimal digits of a prime $p$.

设 $d(p)$ 表示质数 $p$ 的十进制位数。

Since $n$ is squarefree,

由于 $n$ 不含平方因子：

$$
n=\prod_{i=1}^{r}p_i.
$$

By the definition of decimal concatenation,

根据十进制拼接的定义：

$$
F(n)>10^{\sum_{i=1}^{r}d(p_i)}
>\prod_{i=1}^{r}p_i=n.
$$

It follows that no squarefree composite integer can be a fixed point, and every composite periodic orbit must contain at least one nonsquarefree integer.

由此可知，无平方因子的合数不可能成为不动点，任何合数周期轨道至少包含一个具有平方因子的整数。

### 4.6 Nonperiodic infinite orbits | 非周期无限轨道

If an infinite orbit contains no repeated integer, then

若一条无限轨道不包含任何重复整数，则：

$$
\lim_{k\to\infty}F^k(n)=+\infty.
$$

Every bounded set of positive integers is finite. An infinite nonrepeating orbit can therefore visit any bounded interval only finitely many times.

任何有界的正整数集合都是有限集合，因此无限且不重复的轨道只能有限次地进入任意有界区间。

This does not imply monotonic growth, nor does it establish the existence of such an orbit.

该性质并不意味着轨道单调增长，也不能证明此类轨道一定存在。

For additional mathematical details, see / 更多数学细节参见：

[Mathematical Foundations | 数学基础与证明](docs/mathematics.md)

---

## 5. Research Questions | 研究问题

The following questions constitute the principal theoretical objectives of PrimeIteration.

以下问题构成 PrimeIteration 的主要理论研究目标。

| ID | Research Question / 研究问题 | Status / 状态 |
|---|---|---|
| Q1 | Existence of nonperiodic infinite orbits / 非周期无限轨道是否存在 | Unresolved / 未解决 |
| Q2 | Uniqueness of the composite fixed point 135 / 合数不动点 135 是否唯一 | Unresolved / 未解决 |
| Q3 | Existence of composite cycles of period greater than one / 是否存在周期大于 1 的合数循环 | Unresolved / 未解决 |
| Q4 | Explicit upper bounds for finite stopping times / 有限停止时间是否具有显式上界 | Unresolved / 未解决 |
| Q5 | Relative natural density of prime-terminating integers among composites / 质数终止集合在合数中的相对自然密度 | Unresolved / 未解决 |
| Q6 | Complete characterization of the basin of attraction of 135 / 不动点 135 的完整吸引域刻画 | Unresolved / 未解决 |

These questions remain unresolved within the project. Their status in the wider mathematical literature requires further investigation.

上述问题目前尚未在本项目中解决，其在更广泛数学文献中的研究状态仍需进一步调查。

[Detailed Research Questions | 详细研究问题](docs/open_problems.md)

---

## 6. Computational Experiments | 计算实验

PrimeIteration uses reproducible computational experiments to investigate the behavior of the transformation over finite integer ranges.

PrimeIteration 通过可复现的计算实验，研究该变换在有限整数范围内的迭代行为。

### 6.1 Experimental overview | 实验总览

| Experiment / 实验 | Initial Bound / 初始上限 | Samples / 样本 | Prime / 质数终止 | Fixed / 不动点 | Cycle / 周期 | Unresolved / 未确定 |
|---|---:|---:|---:|---:|---:|---:|
| 001 | 1,000 | 831 | 675 | 26 | 0 | 130 |
| 002 | 1,000 | 831 | 693 | 26 | 0 | 112 |
| 003 | 2,500 | 2,132 | 1,791 | 35 | 0 | 306 |

### 6.2 Stopping-time statistics | 停止时间统计

| Experiment / 实验 | Mean / 平均值 | Median / 中位数 | Maximum Observed / 已观测最大值 |
|---|---:|---:|---:|
| 001 | 3.1911 | 2 | 17 |
| 002 | 3.6248 | 2 | 25 |
| 003 | 4.0754 | 2 | 27 |

Statistics are calculated from trajectories classified as prime-terminating in their respective original experiments.

统计值根据各批原始实验中被分类为质数终止的轨道计算。

The experimental ranges overlap. Sample counts must not be added or interpreted as independent observations.

各批实验的初始整数范围存在重叠，因此样本数量不能直接相加，也不能将其视为相互独立的观测样本。

### 6.3 Historical classification correction | 历史分类修正

Experiments 001 and 002 preserve their original results. Experiment 003 corrects a classification-order defect in which primality testing was performed after applying the factorization digit limit.

实验 001 和 002 保留原始结果。实验 003 修复了此前的分类顺序缺陷，即程序在执行素性检测之前错误地应用了质因数分解位数限制。

Historical results remain unchanged to preserve the transparency and reproducibility of the research process.

历史实验结果保持不变，以保证研究过程的透明性与可复现性。

---

## 7. Experimental Observations | 实验发现

### 7.1 Stopping-time distribution | 停止时间分布

![Stopping time distribution / 停止时间分布](experiments/experiment_003/figures/stopping_time_distribution.png)

The observed distribution indicates that many tested composite integers reach a prime within relatively few iterations, while some trajectories require substantially more steps.

已观测的分布表明，大量被检测的合数能够在较少的迭代次数内到达质数，但部分轨道需要明显更多的迭代次数。

### 7.2 Maximum observed stopping time | 已观测最大停止时间

![Maximum observed stopping time / 已观测最大停止时间](experiments/experiment_003/figures/maximum_stopping_time.png)

The current observed finite stopping-time record is

当前已观测的有限停止时间纪录为：

$$
\tau_{\mathrm{observed,max}}=27.
$$

This establishes a lower bound of 27 for the supremum of finite stopping times. It does not establish the existence of a global maximum or a theoretical upper bound.

该结果说明所有有限停止时间的上确界至少为 27，但不能证明全局最大值存在，也不能作为理论上界。

### 7.3 Orbit classification | 轨道分类

![Orbit classification / 轨道分类](experiments/experiment_003/figures/orbit_density.png)

The latest experiment examined all 2,132 composite integers not exceeding 2,500.

最新一批实验检测了不超过 2,500 的全部 2,132 个合数。

| Classification / 分类 | Count / 数量 | Proportion / 比例 |
|---|---:|---:|
| Prime termination / 质数终止 | 1,791 | 84.01% |
| Composite fixed point / 合数不动点 | 35 | 1.64% |
| Higher-period cycle / 高阶周期 | 0 | 0.00% |
| Unresolved / 未确定 | 306 | 14.35% |

All 35 observed fixed-point trajectories enter 135.

已观测的 35 条不动点轨道均进入整数 135。

No composite cycle of period greater than one was detected within the computational limits.

在本次实验的计算限制内，尚未检测到周期大于 1 的合数循环。

### 7.4 Finite-range termination bounds | 有限范围终止比例界限

Let $D(N)$ denote the proportion of composite integers not exceeding $N$ that eventually reach a prime.

记 $D(N)$ 为不超过 $N$ 的合数中最终能够到达质数的整数比例。

Based on Experiment 003, and conditional on the correctness of the recorded orbit classifications,

根据实验 003，在已记录轨道分类正确的前提下：

$$
\frac{1791}{2132}
\leq D(2500)
\leq\frac{2097}{2132}.
$$

Equivalently / 等价地：

$$
84.01\%\lesssim D(2500)\lesssim98.36\%.
$$

These are finite-range computational bounds, not an estimate or proof of the asymptotic natural density.

这是有限整数范围内的计算界限，而非对渐近自然密度的估计或证明。

---

## 8. Research Framework | 研究框架

The computational framework is implemented in MATLAB with Symbolic Math Toolbox support.

本项目采用 MATLAB 构建计算研究框架，并使用 Symbolic Math Toolbox 进行符号整数运算。

### Core capabilities | 核心功能

- Arbitrary-precision integer representation / 任意精度整数表示
- Distinct prime factor extraction / 互异质因数提取
- Decimal concatenation / 十进制拼接
- Iterative orbit generation / 迭代轨道生成
- Prime termination detection / 质数终止检测
- Fixed-point and cycle detection / 不动点与周期检测
- In-memory transformation caching / 内存变换缓存
- Checkpoint-based recovery / 基于检查点的断点续算
- Stopping-time statistics / 停止时间统计
- Orbit growth analysis / 轨道增长分析
- Automatic experiment archiving / 自动实验归档
- CSV and MAT data export / CSV 与 MAT 数据导出

### Orbit classifications | 轨道分类标准

| Status / 状态 | Meaning / 含义 |
|---|---|
| `PRIME` | A prime has been reached / 已到达质数 |
| `FIXED` | A composite fixed point has been detected / 已检测到合数不动点 |
| `CYCLE` | A composite cycle of period greater than one has been detected / 已检测到周期大于 1 的合数循环 |
| `LIMIT` | A computational limit has been reached without determining the eventual behavior / 达到计算限制，最终行为尚未确定 |

The `LIMIT` classification is not a mathematical conclusion about the eventual behavior of an orbit.

`LIMIT` 分类不构成关于轨道最终行为的数学结论。

[Experimental Methodology | 实验方法](docs/methodology.md)

---

## 9. Reproducibility | 实验复现

### Requirements | 环境要求

- MATLAB
- Symbolic Math Toolbox
- Git (optional / 可选)

### Obtain the project | 获取项目

```bash
git clone https://github.com/A4papersA4/PrimeIteration.git
```

Open the downloaded project directory in MATLAB.

在 MATLAB 中打开下载后的项目目录。

### Run self-tests | 运行自检

```matlab
test_project
```

### Run computational experiments | 运行计算实验

```matlab
run_all
```

### Investigate an individual orbit | 研究单条轨道

```matlab
R = detect_orbit(sym(25), 100, 30);
disp(R.history);
disp(R.status);
```

### Experimental configuration | 实验配置

The initial integer bound, maximum iteration count, and factorization digit limit can be configured in `experiment_config.m`.

初始整数上限、最大迭代次数以及质因数分解位数限制均可在 `experiment_config.m` 中配置。

When resuming an experiment, retain the original configuration. Before starting an experiment with different parameters, preserve the existing working results and checkpoints.

恢复实验时应保持原有配置。在使用不同参数开始新实验之前，应妥善保存现有工作结果及检查点。

[Complete User Guide | 完整使用指南](docs/user_guide.md)

<<<<<<< HEAD
Author / 作者: **A4papersA4**. AI tools including ChatGPT assisted with formalization, programming, analysis and documentation. Cite the release and experiment archive when using these results.
=======
---
>>>>>>> 5c1edddfa3b4c8c19bf7e5753c0cbf993d7deb43

## 10. Project Structure | 项目结构

```text
PrimeIteration/
├── README.md
├── CHANGELOG.md
├── CONTRIBUTING.md
├── RELEASE_NOTES.md
├── CITATION.cff
│
├── docs/
│   ├── mathematics.md
│   ├── open_problems.md
│   ├── methodology.md
│   ├── limitations.md
│   └── user_guide.md
│
├── experiments/
│   ├── experiment_001/
│   ├── experiment_002/
│   └── experiment_003/
│
├── prime_concat.m
├── cached_concat.m
├── detect_orbit.m
├── experiment_config.m
├── experiment_batch.m
├── experiment_statistics.m
├── experiment_cycles.m
├── experiment_density.m
├── experiment_growth.m
├── archive_experiment.m
├── test_project.m
└── run_all.m
```

### Experimental archives | 实验档案

| Archive / 档案 | Description / 说明 |
|---|---|
| [Experiment 001](experiments/experiment_001/README.md) | Initial computational investigation / 初始计算研究 |
| [Experiment 002](experiments/experiment_002/README.md) | Extended factorization digit limit / 扩展质因数分解位数限制 |
| [Experiment 003](experiments/experiment_003/README.md) | Corrected classification and expanded integer range / 修正分类算法并扩大整数范围 |

Each archived experiment preserves its corresponding source code, configuration, datasets, and statistical figures.

每批实验档案均保留对应的源代码、实验配置、数据集及统计图。

---

## 11. Research Limitations | 研究局限

The distinction between mathematical proof and computational observation is fundamental to this project.

严格区分数学证明与计算观测，是本项目的基本研究原则。

- Finite computation cannot establish the existence of an infinite nonperiodic orbit.

  有限计算不能证明非周期无限轨道的存在性。

- Unresolved trajectories must not be classified as divergent.

  尚未确定的轨道不能被直接判定为发散轨道。

- The absence of observed higher-period cycles does not prove their nonexistence.

  未观测到高阶周期并不意味着高阶周期不存在。

- Observed stopping-time records are not theoretical upper bounds.

  已观测的停止时间纪录不是理论上界。

- Formal primality certificates and complete independent verification of intermediate factorizations remain pending.

  严格素性证书及全部中间质因数分解的独立验证仍有待完成。

- Computational performance is constrained by integer factorization complexity.

  计算性能受到整数分解复杂度的限制。

- Comprehensive literature review and academic priority verification remain incomplete.

  全面的数学文献查新及学术优先权核验尚未完成。

[Detailed Research Limitations | 详细研究局限](docs/limitations.md)

---

## 12. Research Roadmap | 研究路线

### Phase I — Mathematical foundations | 第一阶段：数学基础

- [x] Formal definition of the transformation / 建立形式化数学定义
- [x] Orbit coalescence theorem / 证明轨道合并性质
- [x] Composite fixed point 135 / 证明合数不动点 135 的存在性
- [x] Infinite families of nonterminating integers / 建立无穷非终止整数族
- [x] Formulation of principal research questions / 提出主要研究问题

### Phase II — Computational framework | 第二阶段：计算研究框架

- [x] MATLAB implementation / MATLAB 程序实现
- [x] Automated regression tests / 自动回归测试
- [x] Three archived experiments / 三批计算实验归档
- [x] Classification-order correction / 分类顺序修正
- [x] In-memory caching / 内存缓存
- [x] Checkpoint implementation / 检查点机制
- [x] Automatic experimental archiving / 自动实验归档
- [ ] Independent verification framework / 独立验证框架
- [ ] Persistent computational caching / 持久化计算缓存
- [ ] Factorization timeout controls / 质因数分解超时控制

### Phase III — Theoretical investigation | 第三阶段：理论研究

- [ ] Complete literature review / 完成数学文献查新
- [ ] Characterization of composite fixed points / 刻画合数不动点
- [ ] Investigation of higher-period cycles / 研究高阶周期
- [ ] Stopping-time bounds / 停止时间界限研究
- [ ] Nonperiodic infinite orbit investigation / 非周期无限轨道研究
- [ ] Asymptotic density analysis / 渐近密度分析
- [ ] Complete basin characterization of 135 / 完整刻画 135 的吸引域

### Phase IV — Academic development | 第四阶段：学术建设

- [ ] Formal mathematical research manuscript / 正式数学研究论文
- [ ] Relevant integer sequence investigation / 相关整数数列研究
- [ ] External mathematical review / 外部数学审阅
- [ ] Independent experimental replication / 独立实验复现
- [ ] Long-term research archiving / 长期研究成果存档

---

## 13. Academic Discussion | 学术交流

PrimeIteration welcomes mathematical discussion, independent verification, alternative proofs, counterexamples, related literature, and improvements to computational methodology.

PrimeIteration 欢迎数学讨论、独立验证、不同证明方法、反例、相关文献以及计算研究方法的改进。

In particular, contributions concerning the existence of composite periodic orbits, the uniqueness of the fixed point 135, and the theoretical behavior of stopping times are encouraged.

尤其欢迎围绕合数周期轨道的存在性、不动点 135 的唯一性以及停止时间的理论性质开展研究与交流。

Contributors should clearly distinguish between proven results, conjectures, numerical observations, and unresolved questions.

参与者应明确区分已证明结果、数学猜想、数值观测与尚未解决的问题。

- [GitHub Issues](https://github.com/A4papersA4/PrimeIteration/issues)
- [Contribution Guidelines | 贡献指南](CONTRIBUTING.md)
- [Changelog | 更新日志](CHANGELOG.md)
- [Releases | 版本发布](https://github.com/A4papersA4/PrimeIteration/releases)

---

## 14. Authorship and Citation | 作者与引用

**Project Founder and Author | 项目发起人与作者**

**A4papersA4**

GitHub: [@A4papersA4](https://github.com/A4papersA4)

Research origin / 研究起源：2024

Current framework version / 当前研究框架版本：`v0.2.0-alpha`

### Research assistance | 研究辅助

Artificial intelligence tools, including ChatGPT, have assisted with mathematical formalization, computational implementation, preliminary analysis, and documentation.

包括 ChatGPT 在内的人工智能工具参与了数学形式化、计算程序实现、初步分析及研究文档整理。

### Citation | 引用

When referencing this project, please identify the author, repository, corresponding release version, and relevant experimental archive.

引用本项目时，请注明作者、项目仓库、对应发布版本及相关实验档案。

Suggested citation / 建议引用格式：

```text
A4papersA4. (2026).
PrimeIteration: Iteration of Distinct Prime Factor
Concatenation with Unity.
Version 0.2.0-alpha.
https://github.com/A4papersA4/PrimeIteration
```

[Citation Metadata | 学术引用元数据](CITATION.cff)

### License | 许可证

A formal license has not yet been selected.

本项目暂未选定正式许可证。

---

**PrimeIteration**

**From elementary arithmetic to unresolved integer dynamics.**

**从初等算术出发，探索尚未解决的整数动力学问题。**

An independent mathematical research project by **A4papersA4**.
