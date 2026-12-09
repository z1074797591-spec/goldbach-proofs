# B23 研究接续 · 2026 年 12 月 10 日

研究和整理账号为 **z1074797591-spec**。本批有一条单矩形渐近界、一个短步长有限接口及一份双未标记项的书面归约。原 B23 冻结尾段仍开放，本批官网正式提交、ACCEPTED 及实得积分均为 0。 [冻结任务](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1)

## 真实权的单矩形已通过 Lean

`B23ShoulderVerifiedRectangle.retained_rectangle_uniform` 对每个事先给定的 \(G>0\) 选定共同的标记数 \(k\)、常数和阈值，在每个充分大的偶数上控制任一保留的整数标签及两种定向的真实权矩形，界为 \(O(n(\log n)^{-G})\)。左键平方和为 \(O((n/Y)(\log n)^J)\)。将 \(A\ge J+2G\) 的主、次弧行估计相加后，Cauchy–Schwarz 消去 \(Y\)。实际归一化、Möbius 符号和目标方程留在左右系数中。

三份新源码均用 Lean 4.36.0 和锁定版 Mathlib 编译，并分别通过 `leanchecker`。主弧的两个固定源码模块在官方依赖发行包恢复的生产 `Main` 上重编通过。主弧定理及新矩形声明的公理审计均为 `propext`、`Classical.choice`、`Quot.sound`。早先冷编译中 `MinorBasis` 的点号推断错误在补齐项目编译选项后消失。此次完整矩形复验使用官方已编译缓存和内核复核。 [固定源码与核验](https://github.com/z1074797591-spec/goldbach-proofs/tree/46c16929abbcdd4f168b5f4d943d9eabafc0cf93/research/reference-proofs/b23-marked-windows/dec10) · [参考草稿 PR #9244](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/9244)

## 双未标记的自动短步长范围

对实际右长素数 \(q\le\lfloor n^{7/16}(\log n)^{-E}\rfloor\)，保留普通截断 \(d\le U\) 的所有项。用第十三轮低联合模数预算结算原权切片，再按定向裁剪真实矩形系数，减去有标记切片，得到双未标记的同一切片有任意预定对数节省。剩余右短因子由 \(bq\le n\) 收窄到 \(b\ll n^{9/16}(\log n)^E\)。固定 \(H\) 时，\(H/U<q\le H\) 的除数阈值随 \(q\) 移动，原筛掩膜在第一轮联合模数估计中也会变成非区间掩膜。 [书面证明与适用范围](2026-12-10-B23-双未标记自动短步长.md)

单矩形后的 Lean 工作是累计所有标签与窗对，并接入坏位置、素数幂与宽弧预算。双未标记的正、负线性质量构造仍落在新余项，完整跨窗有符号节省待证。 [12 月 8–9 日原档案](../type2-b23-dec08-09/README.md)
