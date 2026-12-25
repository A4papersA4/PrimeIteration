# Mathematical foundations | 数学基础

## Definition | 定义

Let $d(y)$ be the number of decimal digits of a positive integer $y$. Define $x\Vert y=x10^{d(y)}+y$. For composite $n=\prod_{i=1}^r p_i^{a_i}$ with increasing distinct primes, set $F(n)=1\Vert p_1\Vert\cdots\Vert p_r$. For primes set $F(n)=n$. Define $n_k=F^k(n)$ and $\tau(n)=\inf\{k\ge0:n_k\text{ is prime}\}$, with infinity for an empty set.

设 $d(y)$ 为正整数 $y$ 的十进制位数，定义拼接 $x\Vert y=x10^{d(y)}+y$。合数按上述升序质因数拼接，质数保持不变。$n_k$ 为第 $k$ 次迭代值，$\tau(n)$ 为首次到达质数的次数；若永不到达则取无穷。

## Proposition 1: Orbit coalescence | 命题 1：轨道合并

If composites $m,n$ have equal radicals $\operatorname{rad}(n)=\prod_{p\mid n}p$, then $F^k(m)=F^k(n)$ for every $k\ge1$.

若两个合数根基相同，则从第一次迭代起轨道完全一致。

Proof: Unique factorization gives identical distinct prime sets, hence identical concatenations. Induction gives the remaining equalities. QED.

证明：由算术基本定理，两者互异质因数集合相同，故拼接结果相同。归纳即得后续等式。证毕。

## Proposition 2: Infinite nonterminating families | 命题 2：无限非终止族

Since $135=3^3\cdot5$, $F(135)=135$. For positive integers $a,b$ the following paths hold (with $a\ge2$ in the first line):

由于 135 的互异质因数为 3 和 5，它是不动点。对于正整数 $a,b$（第一行要求 $a\ge2$），有：

$$5^a\to15\to135$$
$$2^a5^b\to125\to15\to135$$
$$3^a5^b\to135$$

These paths follow directly from factorization and prove infinitely many nonterminating initial composites. They need not exhaust the basin.

这些路径直接由质因数分解得到，证明存在无穷多个非终止合数，但未必穷尽吸引域。

## Proposition 3: Nonrepeating orbits | 命题 3：非重复轨道

If an infinite orbit has no repeated state, then it tends to infinity: for every finite bound B, at most B distinct positive integers can lie below or at B. Thus only finitely many orbit terms lie there. This does not prove existence or monotone growth.

若无限轨道无重复状态，则其趋于无穷：对任意正整数界 B，不超过 B 的正整数只有 B 个，轨道至多有限次落入其中。因此最终超过任意给定界。这不证明此类轨道存在，也不意味着单调增长。

## Proposition 4: Equal stopping times | 命题 4：停止时间相等

For composite integers with equal radicals,

$$
\operatorname{rad}(m)=\operatorname{rad}(n)
\Longrightarrow \tau(m)=\tau(n).
$$

Proof: Proposition 1 gives identical orbits from step one onward. Since neither initial integer is prime, their first prime steps coincide, including infinite stopping times.

证明：由命题 1，两者从第一次迭代起轨道完全相同。由于初始整数均为合数，首次到达质数的步数相同，包括停止时间为无穷的情形。

## Proposition 5: Squarefree growth | 命题 5：无平方因子合数的增长

For every squarefree composite integer n,

$$F(n)>n.$$

Proof: Write

$$n=\prod_{i=1}^{r}p_i.$$

Let d(p) denote the decimal digit count of p. Then

$$
F(n)>10^{\sum_i d(p_i)}
>\prod_i p_i=n.
$$

证明：设 n 为互异质数的乘积。由于每个质因数均小于 10 的相应位数次幂，且拼接结果具有前导数字 1，故上述严格不等式成立。

Consequently, no squarefree composite can be a fixed point, and every composite cycle must contain at least one nonsquarefree integer.

因此，无平方因子的合数不可能成为不动点，任意合数周期至少包含一个具有平方因子的整数。
