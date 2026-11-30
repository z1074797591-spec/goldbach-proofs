# Type-II 第（2，3）格第十一至十八轮成果与审核总览

冻结任务 `L-goldbach-cut-0b24030c66e5ac8d8507eca1` 要求对每个充分大的偶数 \(n\)，在指定宽弧的补集上证明第二带与第三带交叉积分为 \(o(n)\)。原宽弧已有逐偶数的完整书面估计。加回素数幂的已核验误差后，原题归约为全圆有符号固定系数
\[
\mathcal C_{23}(n)
 = \sum_{ap+cq=n} w_U(a)w_U(c)\theta_p\theta_q=o(n),
 \qquad U=\lfloor n^{1/16}\rfloor .
\]
这里 \(a,c\) 走原锐带，\(\theta_p,\theta_q\) 是真素数权。第十三轮已除去第三带上端。第十八轮推进了中心盒的导子截断，完整有符号系数仍待证明。[冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [父格](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3)

## English review summary

This packet records the written analytical proofs from rounds 11–18 for Type-II cell (2,3). The frozen minor-arc claim remains open. The original wide arcs are treated in round 12. Round 18 extends removal of the primitive conductor to $f\le n^{61/120-\delta}$ in the central three-smooth-factor expansion, for any fixed $0<\delta<1/120$. The longest two-factor conductors and the signed fixed-target full-circle sum remain open.

Lean formalizes the finite Gram expansion and Cauchy–Schwarz bound used in round 18. The analytic Kloosterman correlation and asymptotic estimates are in the written notes. The ten earlier review discussions are linked below for context. [Round 18 proof](round-18.md) · [Lean source](../../../lean/Conjectures/Goldbach/Type2FiniteCorrelationDispersion.lean)

## 八轮书面解析证明

| 轮次 | 已证明的结论和适用范围 | 证明机制与本轮增量 |
| --- | --- | --- |
| 11 | 对低尺度近饱和盒，统算宽弧中的大公因子部分。缩小任意模数上的盒缺口至 \(3\alpha/2+2\gamma\le 101/96-1/20400\)。余盒中可删除高次素幂部分 \(F_3(r)\le n^{1/816}\) 的名义分母。 [书面证明](round-11.md) | 在估计前先积分 \(e(\beta(ap+cq-n))\)，把大公因子预算从 \(RT/Y\) 降至 \(R/Y\)。六阶 Burgess、立方因子与平方因子计数分别支付不同分母层。 |
| 12 | 对冻结定义下的全部原宽弧有 \(O_K(n(\log n)^{-K})\)。完整全圆逐项绝对权沿无穷多个偶数至少线性。 [书面证明](round-12.md) | 在中频用 \(F=Tn^{1/12}\) 分本原导子。小导子保留 \(F G_1^2\) 预算，大导子用带相位的余类投影和 Vaughan 本原特征前缀均值。其余频带和锐端点接既有估计。 |
| 13 | \(c\ge n^{9/16+\delta}\) 的完整上部长第三带，其全圆有符号系数和冻结次弧均有任意对数节省。整个第三带的约分平均项可删，\(e>n^{1/24}\) 有幂次节省。 [书面证明](round-13.md) | 只展开右侧截断 Möbius，保留 \(jp\equiv n/e\bmod qv\)。将联合大筛直接施于乘积，删除 \(qv\le\sqrt{AP/e}(\log n)^{-D}\) 的模数并保留原端点。 |
| 14 | 原高模数余项中可删除模大素数 \(q\) 的主投影。两侧 Vaughan Type-I 及交叉项可删，等价余项的两个有效真素数均 \(\ll\sqrt n(\log n)^{O(1)}\)，对应合数因子均 \(\gg\sqrt n(\log n)^{-O(1)}\)。两侧固定幂次切点时另控制极小有效素数对。新余项正、负绝对质量各自沿一列偶数至少线性。 [书面证明](round-14.md) | 用 CRT 分离模 \(q\) 主特征，再对另一侧乘积双向切换除数。大筛在精确非互素层使用，保留四列算术权和原截断。 |
| 15 | 在 \(s x+t y=n\) 的双长光滑盒，若 \(17(\log_nX+\log_nY)+5\min(\log_nX,\log_nY)>19\) 有固定余量，可删除双线性余项。在 \(s x+t u v=n\) 的盒，若 \(S^{3/2}T<n\) 有固定幂次余量，同样可删。右侧保留任意固定列数光滑因子的完全零频统一消去。 [书面证明](round-15.md) | 前两界使用 Bettin–Chandee Kloosterman fractions 或二维 Poisson 与 Weil。以原 \(w_U\) 的整除前缀处理零频，避免将带截断卷积当作光滑列。 |
| 16 | 在 \(s x+t\prod u_i=n\) 中消去主特征，以及本原导子 \(1<f\le\sqrt{Z/g} L^{-D}\) 的全部贡献，\(Z=T\prod M_i,\ g=(s,n)\)。双平滑列的大导子还可删 \(\lvert k_1k_2\rvert\le n^{-\delta}\max(\sqrt F,T/d_0)\)，其中 \(f\asymp F,\ d_0=(t,s)\)。另给单素数模下任意权模型的算子限制。 [书面证明](round-16.md) | 逐变量精确提取公因子，主投影恢复到完全零频。小导子用乘法大筛，双频积用点态 Weil 和合并频率乘积的大筛。剩余核可写成中心化本原 Kloosterman 和。 |
| 17 | 中心短系数盒的新增次弧在窄偏移上逐偶数有幂次节省。任意分母至 \(n^{3/8-\delta}\)，平方自由分母至 \(n^{5/12-\delta}\)。另证明中央长导子可拆为两个中等互素平方自由因子和小坏因子。 [书面证明](round-17.md) | 两侧各三列联合 Poisson。素数局部的秩三变换、素数幂驻相、坏层整除与反向 Poisson 分别支付六频和含零坐标的部分。每个分母完整保留约分分子。 |
| 18 | 将中心三光滑列展开可删的本原导子推进至 \(n^{61/120-\delta}\)，\(0<\delta<1/120\)。核对两篇指定论文，并将二线性紧区间估计传到本原二频核。 [书面证明](round-18.md) | 展开右 \(w_U\)，以三次 Gauss 和形成秩三本原核。素数相关经 CRT 拼接，乘积频率的 Gram 估计结合模数倍数预算。非对角项只付右短系数长度的平方根。 |

第十一至十七轮各项渐近结论为书面解析证明。历史有限核验的范围、样本、精确算式和阈值记录在各轮正文。第十八轮对 1,546 个二次及三次本原 CRT 核、5,000 个诱导掩膜整除实例和两个端点的指数作了精确复核。指定文献的定理仍作为引用输入。

## 有限和形式化

`Conjectures.Goldbach.Type2FiniteCorrelationDispersion` 对有限指标、复权和任意逐项 Gram 上界给出平方范数估计。公开的 `gram_identity` 给精确能量展开，`energy_le_of_correlation` 将其转移为逐项相关上界之和。第十八轮式 (4) 使用这一步。迹函数界、Mellin/Poisson 变换、整除预算和渐近结论的核验范围是书面解析证明。社区依赖为零。本地核验全部通过。Lean 4.36.0，Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842。通过静态守卫、构建、公理审计和独立导入。公理为 Classical.choice、Quot.sound、propext。 [Lean 源文件](../../../lean/Conjectures/Goldbach/Type2FiniteCorrelationDispersion.lean)


```sh
python .agents/skills/goldbach-lean-tools/scripts/verify_tool.py Conjectures.Goldbach.Type2FiniteCorrelationDispersion --smoke
```

The pinned build, static guard, axiom audit, and standalone import smoke test passed locally. The module has no community dependencies. Maintainer review and admission to the verified-imports index are separate.

既有十项是各自独立的有限或形式化工具及其解析应用。其本地核验、官方受信索引与冻结题验收为三个不同状态。本轮集中申请沿用这些入口，各项独立审核仍在原帖。 [第一至十轮累计总览](README.md#有限和形式化)

| 轮次 | 工具 | 原审核入口 |
| --- | --- | --- |
| 1 | `Type2PrimePowerRemoval` | [#6618](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6618) |
| 2 | `Type2PeriodicArcDiagonal` | [#6635](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6635) |
| 3 | `Type2SignedPrimeArcs` | [#6644](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6644) |
| 4 | `Type2PerturbedGridMass` | [#6650](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6650) |
| 5 | `Type2IntegratedResidueBlock` | [#6653](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6653) |
| 6 | `Type2FourierWindowBound` | [#6658](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6658) |
| 7 | `Type2EffectiveModulusTransfer` | [#6661](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6661) |
| 8 | `Type2ConductorBudget` | [#6741](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6741) |
| 9 | `Type2NonzeroLatticeMass` | [#6748](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6748) |
| 10 | `Type2BlockSieve` | [#6762](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6762) |

## 原引理留下的估计

1. 中心三列展开的 \(f>n^{61/120-\delta}\) 部分仍需保留原符号的跨模数抵消，指向 \(f\asymp n^{2/3}\) 的最长双因子导子。第十七轮的导子分解在该尺度给两个约 \(n^{1/3}\) 的互素因子。第十八轮把两个对偶频率合为一个后逐导子取绝对值，在最大尺度仍超出线性预算。
2. 第十四轮的实素数路线留下四列真实算术权。有效真素数处在平方根的对数邻域时，利用截断 Möbius 权的对数长补因子仍需要一个逐偶数的有符号相关估计。
3. 冻结题需要在原锐带、完整补弧上对每个充分大的偶数结算。已有逐盒结果、额外窄弧覆盖和相邻项目的平均结论各有作用，尚缺能统一累加的有符号估计。 [接续检查点](README.md#原引理留下的估计)
