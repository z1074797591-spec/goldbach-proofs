# 第 2、3 带的大素数对角 / The large-prime Type-II diagonal

模块 `Conjectures.Goldbach.Type2PeriodicArcDiagonal` 直接依赖一个已核验社区模块 `FrontierType2B2B4`。它沿用该模块的宽弧定义、傅里叶相位和 Parseval 公式。此前的素数幂消除工具说明了为什么可以研究仅保留素数余因子的交叉项。

主定理控制 |∫次弧 F(pt)e(−nt) dt|，其中 `F` 是连续的 `1` 周期函数，`p` 是大于宽弧分母上限 `B` 的素数。上界是 `[1_{p∣n} + B(2H/n + 1/p)] ∫₀¹ |F|`。宽弧半径为 `H/(qn)`。对于固定分母 `q`，用整数 `qj − pa` 编码平移点与分子，互素性使每个平移点对应不同的整数。再用全圆积分平移 `1/p` 的相位关系处理 `p ∤ n`。

`Type2PeriodicArcDiagonal_aux` 中的公开接口包括 `denominatorLiftCount`、`arcMass`、`fullCircleZero`、`dyadicDiagonal` 和 `polynomialDiagonal`。最后一个接口允许每个素数独立选择两个带的系数，并对 `P ≤ p < 2P` 的积分范数求和。若系数模至多为 `W`，其显式上界为

```text
2 n W² [τ(n)/P + B(2H/n + 1/P)].
```

对第 2、3 带取两个实际多项式，系数由 `τ(a) log p` 控制。代入冻结的 `B`、`H` 和临界尺度 `P ≍ n^(2/3)`，该上界给出相等素数项的 `Oε(n^(2/3+ε))` 贡献。异素数项仍需要一个固定目标的带权估计。

## English

For a prime `p > B`, a fixed Fourier coefficient of `F(p·)` on the complement of the wide arcs is bounded by its total absolute mass times `1_{p∣n} + B(2H/n + 1/p)`. The proof counts lifts landing on the denominator grid via `qj − pa` and uses translation by `1/p` to compute when the full-circle contribution vanishes. No disjointness of arcs is required.

The auxiliary theorem `polynomialDiagonal` applies the bound to products of two Fourier polynomials with independently chosen coefficients for every prime. It sums the absolute values over `P ≤ p < 2P` and gives the explicit bound above. For the Type-II transition between the second and third bands, the displayed bound and the divisor bound give an `Oε(n^(2/3+ε))` coincident-prime contribution at the critical scale. The terms with distinct primes remain open.

## 用法与核验 / Use and verification

```lean
import Conjectures.Goldbach.Type2PeriodicArcDiagonal

#check Conjectures.Goldbach.Type2PeriodicArcDiagonal
#check Conjectures.Goldbach.Type2PeriodicArcDiagonal_aux.polynomialDiagonal
```

```sh
python .agents/skills/goldbach-lean-tools/scripts/verify_tool.py Conjectures.Goldbach.Type2PeriodicArcDiagonal --smoke
```

提交维护者审核后，以官方受信索引为线上可导入状态的依据。 [受信索引](https://www.goldbach.tech/verified-imports.json)
