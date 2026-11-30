# Type-II 第（2，3）格第十九至二十五轮审核补充

冻结题 `L-goldbach-cut-0b24030c66e5ac8d8507eca1` 要求对每个充分大的偶数，在原宽弧补集上证明第 2、3 带的交叉积分为 $o(n)$。第十二轮已有原宽弧书面估计。以下归约和估计针对原带全圆的带符号固定系数，完整冻结题仍待证明。[冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [集中审核 #6873](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6873) · [第十一至十八轮](../type2-b23-rounds-11-18/README.md)

| 原轮次 | 数学进展与适用范围 |
| --- | --- |
| 19 | 用本原秩三核的约分加性频率，直接对不同导子应用大筛。在 $F\asymp n^{2/3}$ 时，共享给定 $a\asymp n^{1/3}$ 的导子族贡献为 $O_\varepsilon(n^{83/96+\varepsilon})$。低三频乘积有单独的幂次节省。双秩二频谱式 (7)、(8) 保留不同最长导子间的相关。[证明](round-19.md) |
| 20 | 反向 Poisson 恢复截断权二频式。同导子项的线性预算为 $n^{5/6+\varepsilon}$，共享给定中等因子可累计至 $n^{1/6-\delta}$ 个指定因子。近导子和大公因子配对可在平方能量内吸收。式 (8) 至 (11) 给出跨导子倒数相关。另在原始变量中删去中心窄区。[证明](round-20.md) |
| 21 | 在开权前统一删掉原中心区、第三带 $c\ge n^{9/16}(\log n)^J$ 及低乘积盒。原右截断除数与 $a$ 的公因子 $e$ 可截至 $\exp(C_K(\log\log n)^2)$，误差为 $O_K(n(\log n)^{-K})$。[证明](rounds-21-25.md#第二十一轮--原始参数与统一截断) |
| 22 | 将大筛截断从名义模数 $qv$ 移到本原导子。式 (4) 仅留下 $f=qd$、$d\mid v$ 且 $f>\sqrt{AP/e}(\log n)^{-B}$ 的谱项，保留诱导互素约束和原短 Möbius 权。[证明](rounds-21-25.md#第二十二轮--把截断移到真正的本原导子) |
| 23 | 在两光滑列完成后，式 (6) 至 (9) 允许短系数长度 $T$ 超过 $F$，并在同一能量中结算共享 $q$、共享 $d$ 或有较大共同小因子的配对。按相应光滑体积条件量化覆盖。[证明](rounds-21-25.md#第二十三轮--在原高模数上一并处理共享因子的能量) |
| 24 | 跨全部导子删去大素因子 $q$ 的本原投影修正。对 $q\ne q'$，式 (11) 至 (13) 给出完整相关、小模退化判据及双倒数换模。[证明](rounds-21-25.md#第二十四轮--不同大素因子的显式相关) |
| 25 | 核对代表性原盒、文献输入和有限公式。$C\asymp n^{11/20}$ 的示例中，直接加性大筛能量仍缺约 $n^{1/40}$ 的节省。余下问题包括不同 $q$ 的稠密有符号平均和低光滑体积盒。[证明及评估](rounds-21-25.md#第二十五轮--阶段评估) |

建议在同一审核中复核第 22 轮的诱导容斥与本原截止、第 23 轮共享因子在平方能量中的归一，以及第 24 轮 CRT 相关的两处符号与共享素数的退化条件。渐近推导为书面解析材料。原档案中的整数及分圆环检查覆盖相应有限公式。社区短步长提案 #6931 的深次弧帽与这里的真素数全圆投影使用不同的积分域。[短步长提案 #6931](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/6931)

## English review summary

Rounds 19–20 develop multi-conductor additive large-sieve bounds, same-conductor long-frequency estimates and reciprocal correlations. They also remove the central strip at the level of the original signed full-circle coefficient. Rounds 21–22 remove the upper third band and pass from the nominal modulus $qv$ to primitive conductors $f=qd$ above the joint square-root cutoff. Rounds 23–25 control shared-factor pairs in a single quadratic energy under explicit volume conditions, remove the large-prime projection correction, and derive the exact cross-prime correlation with its small-modulus degeneracy criterion.

The remaining estimates concern the signed average over distinct large primes and the low smooth-volume boxes. Review of equations (4), (6)–(9), and (11)–(13) of the stage notes would help verify the reduction. The notes give written analytic arguments with finite arithmetic checks. The frozen claim remains open.
