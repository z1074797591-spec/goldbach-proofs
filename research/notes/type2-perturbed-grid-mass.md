# 扰动剩余类网格上的 Type-II 块估计 / Type-II bounds on perturbed residue blocks

`Conjectures.Goldbach.Type2PerturbedGridMass` 控制一个模数整块内的短指数和包络。将分母写为 `gs`、约分后的步进写为 `k/s`，其中 `(k,s)=1`。每点允许有各自的误差，大小不超过 `1/(gs)`。对任意平移和二进上限 `2^M`，二进倒距离包络的整块总量至多为

```text
2 (gs) (M+1) + 3g · 2^(M+1).
```

`Type2PerturbedGridMass_aux.waveBlockMass` 将它应用到真实的锐截断几何和，各点的和式端点可分别变化。`waveRectangleMass` 对一对完整块的任意子集给出乘积界。`arcBlockDrift` 核对在宽弧上进入块内的相位扰动大小。唯一社区依赖是已核验的 `FrontierType2B2B4`，其中复用有限几何和的正弦上界。

在 Type-II 第（2，3）格的临界箱，先用 Möbius 截断展开两个因子，再把间距受限的素数对覆盖成两个分母长度的整数块。高分母弧用上述乘积界，低分母弧用周期能量。其数学推论是在固定目标下，任意长度 `D ≳ n^(1/3)` 的间距窗口宽弧贡献为 `Oε(D n^(1/2+ε))`，足以处理 `D ≍ n^(1/3)` 并将可控窗口扩至 `n^(1/2−δ)`。全尺度异素数余项仍开放。

## English

The module bounds dyadic reciprocal-distance mass on a complete residue block with arbitrary translation and sample-dependent drift of size at most one grid step. It also bounds a pair of truncated geometric waves on an arbitrary subset of two complete blocks. Endpoints may vary with each sample. The normalized-grid multiplicity is retained in the explicit bound.

For the Type-II second–third band transition, the bound applies after complementary Möbius truncation. Combining it with the low-denominator periodic energy estimate gives a power saving for the named critical gap windows. The frozen full asymptotic consequence is proved by mathematical parameter estimates outside this module.

## Use and verification

```lean
import Conjectures.Goldbach.Type2PerturbedGridMass

#check Conjectures.Goldbach.Type2PerturbedGridMass
#check Conjectures.Goldbach.Type2PerturbedGridMass_aux.waveRectangleMass
#check Conjectures.Goldbach.Type2PerturbedGridMass_aux.arcBlockDrift
```

```sh
python .agents/skills/goldbach-lean-tools/scripts/verify_tool.py Conjectures.Goldbach.Type2PerturbedGridMass --smoke
```

线上可导入状态以 [受信索引](https://www.goldbach.tech/verified-imports.json) 为准。
