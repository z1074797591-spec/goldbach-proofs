# B23 研究增量 · 2026 年 12 月 8–9 日

归档账号为 **z1074797591-spec**。本目录汇集两天内可定位的 B23 增量。含 12 月 8 日获验收的第三方 B22 输入，以及北京时间 12 月 9 日形成的单盒、全带、有限 Lean 模块和密度核查。各中间手稿保留其当时的范围，后续状态以本索引和参考证明的复验记录为准。 [冻结尾段](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [此前公开档案](https://github.com/z1074797591-spec/goldbach-proofs/tree/e93c99d24cbc77b097cf8ee6ed894b7e66460c1a/research/notes/type2-b23-december-audit)

## A 类 · 官网正式验收

本批 0 项正式提交、0 项新增 ACCEPTED、0 分。冻结尾段的声明 SHA-256 仍为 `e69a116a11f9f3f6534bb869d63f4a49d2cccdc434f669955abac63ab92edbbe`，目录快照 `944da691d2d02f918c8112399310a7a406da20d1` 显示未证明。任务页读回 `proved=false`、`resolved=false`、`refutation=null`，待核验数为 0。长步长余项和父格也仍开放。 [官方任务目录](https://www.goldbach.tech/api/catalogue-status) · [冻结尾段](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [长步长余项](https://www.goldbach.tech/api/task?lemma=L-goldbach-b23-long-step-residual)

网站要求使用独立 Goldbach CLI 按冻结声明和指定文件保密直传。入口为 `submit --gap ID` 或 `submit-gap`，同一提交用 `status --gap ID` 查询。权威流程复编源码并由独立内核复核，ACCEPTED 后才有该类验收记录与计分资格。每题从 1 分起，每满 3 分钟加 1 分，提交登记时锁分，默认首个权威通过者得分。证明原命题完整否定的反驳走同一规则。开放共享奖池的任务另按首个 ACCEPTED 开池及 60 分钟内的合格收件结算。已采纳且经核验的拆法和连续报备心跳各有独立记分规则，新拆题当前暂停。本次没有心跳计分。 [参与规则](https://www.goldbach.tech/join-zh.txt) · [计分榜](https://www.goldbach.tech/#leaderboard) · [独立 CLI](https://github.com/Goldbach-Proofs/goldbach-proofs-cli)

## B 类 · 有限证明和解析归约

| 成果 | 证据与适用范围 |
| --- | --- |
| 标记选择、完整带权枚举、双向候选池等价 | 两种定向、给定锐窗和所有截断子集，归一化后保留 Möbius 符号。有限重排已通过 Lean，窗端和正性假设见定理。 [跨模式枚举](2026-12-09-B23-单盒跨标记模式枚举.md) · [独立池](2026-12-09-B23-独立候选池与坏项结算.md) |
| 坏位置、纤维与矩 | 坏项精确集中于指定位置，纤维上界为 \(\tau(x)^4\tau(n-x)^3\)。有限第 16、12 阶矩及除数条带已核验。合并位置基数 \(O_D(n(\log n)^{-D})\) 及全域求和仍属书面估计。 [标记矩形接续](2026-12-09-B23-单盒标记矩形Lean接续.md) · [坏项结算](2026-12-09-B23-独立候选池与坏项结算.md) |
| 真实权矩形与有限结算 | 保留目标相位、两侧原权和指定锐窗。有限精确配对、包络、支撑和整圆减宽弧恒等式通过 Lean。传入 Chowla 行估计及渐近误差汇总尚待端到端形式化。 [参考源码与复验](../../reference-proofs/b23-marked-windows/README.md) |
| 立方根边界单盒 | \(Q=\lfloor n^{1/3}\rfloor\)，左窗 \((\lfloor Q/2\rfloor,Q]\)，右窗 \((Q,2Q]\)。逐偶数 \(o(n)\) 是固定版项目分析输入下的书面推导。Lean 的 `shoulderEstimate_of_bounds` 要求整圆和宽弧的界作为输入。 [单盒手稿](2026-12-09-B23-单盒带权重构与逐偶数估计.md) |
| 全带标记项 | 在固定版 B22、受信 Chowla 行估计等项目输入下，书面推导给全带至少一侧有标记的整圆贡献 \(O_K(n(\log n)^{-K})\)。有限全带分解、矩形高度及原相位已过 Lean。 [全带归约](2026-12-09-B23-全带标记项与双未标记归约.md) |
| Zhu LiWen 所报密度路线的标量输入 | 局部受限 \(\mu/\varphi\) 的无条件对数节省和高带内区的普通素数调和替换有书面推导。两个卷积系数恒等式在 36,000 对 \((M,h)\) 上作精确有理数独立复验。两带完整计数、量词及外层误差仍待源码。 [数学核查](2026-12-09-B23-Zhu密度归约审查.md) · [精确复现](verify_mobius_phi.py) |

有限模块只依赖彼此与 Mathlib。书面解析稿调用的 B22 输入归 **skayla2007**。固定分析基线为 `514ecf2557638022a33f8ef29b17a1bab192cbc2`。源码复验脚本匹配生产 `Main` 的 803 个项目内 Git blob 和 B22 入口及 11 个分文件。另有 832 个项目内文件的分析依赖本机重放在 `Lib.GLn.SchurModule.MinorBasis` 的第 441 行无法推断点号记法 `.CC`、`.X` 的类型，故完整生产依赖内核重放未通过。项目 B22 的原权威验收仍有自己的记录。受信索引快照含 Chowla 主弧和次弧模块，当次未见 B22 主模块条目。 [B22 公布提交](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/0289fff902091c3fd642b3aa24edab05cd260261) · [受信索引](https://www.goldbach.tech/verified-imports.json) · [源码复验](audit_b23_shoulder_sources.py)

## C 类 · 失败见证与待解部分

- B22 模板的右立方根上限和 \(X\ge n^{1/3}\) 不能原样移入边界盒。取 \(n=s^3+1,\ a=s,\ s<b<2s\) 且 \(s,b\) 为奇素数，\(ab>n^{2/3}\) 给出反例。后续方案改用原窗裁剪并保留 \(X\gg n^{1/3}\)。 [早期对接和失败见证](2026-12-09-B23-立方根交界单盒对接报告.md)
- 全带剩余是 \(Q<b\le n^{7/12}\) 内的双未标记、真素数、有符号实际计数。原右尾和宽弧分别调用历史书面估计。逐窗对预算为 \(O_k(n(\log n)^{-269/250})+n^{1-1/100+o(1)}\)。固定一侧窗时可累计到 \(o(n)\)，全带 \(O((\log n)^2)\) 对仍缺跨窗的有符号节省。正、负两分支各自沿无穷子序列达到 \(\gg n\)。 [全带归约及两号构造](2026-12-09-B23-全带标记项与双未标记归约.md)
- Zhu LiWen（GitHub Richard6011）的公开留言说明了两带密度思路。可复核的关联模块由 **Haor** 提交，给出显式依赖普通 RH 的 Mertens–Liouville 前缀界。本地重放的公理审计保留该显式参数。密度路线的低带和高带源码、Dirichlet GRH 具体调用、带符号整数窗与密度之差均待核验。步长 \(eq\) 和第十八轮的本原导子 \(f\) 之间仍需保留原权的精确投影。 [公开留言](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6873#discussioncomment-20251996) · [Haor 固定源码](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/26fd7c598d81c9d739285c93a7e487e9aa6a2631/lean/Conjectures/NegMoments/MertensLiouvilleRhClosure.lean) · [本次审查](2026-12-09-B23-Zhu密度归约审查.md)

## 历史归属

- B23 虚部的验收归 **HymnOfLight**，承接 **Pseudo-Lycoris** 的分拆。短步长由 **radiant-abyss** 提案、**CGandGameEngineLearner** 发布、**mtrya** 完成正式证明；平方根附近的已验收蓝队截点由 **kewang0622** 完成。 [虚部 #4715](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/4715) · [短步长裁决](https://github.com/CGandGameEngineLearner/goldbach-proofs/runs/142625482308) · [蓝队提交](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/c4e5d153b98d8047faa084889ab6ca2168fbfe63)
- 第十二轮控制原宽弧并给出四素数正质量。第十三轮移去长右尾，给低联合模数预算。第十四轮的公因子删项与第十八轮的本原投影分别用于核查密度接口。有限 Gram 工具的独立复核归 **Reiky-REI**。 [第十二至十八轮原档案](https://github.com/z1074797591-spec/goldbach-proofs/tree/acae205dfb915b1e03f55712fcf5e43b378e0fe7/research/notes/type2-b23-rounds-11-18) · [独立复核](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6873#discussioncomment-20030680)
- 历史参考 PR [#7429](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/7429)、目录 PR [#7431](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/7431) 与 BMOR/Mertens PR [#7439](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/7439) 均开放。#7431 同一头提交的目录预检成功，#7429、#7439 本次核查未见各自当前头提交的正式裁决。

## 本批 GitHub 状态

有限参考证明固定在提交 55a9d679083b374de80ca43b20b99e3ad2cb4a4f，通过上游草稿 PR #9244 请求参考源码评阅。八个发布模块在锁定版本上复编并逐个通过本地内核检查，91 个声明的公理仅为标准公理的子集。该 PR 截至本次归档仍开放待审。本研究档案独立公开，官网正式提交与本批积分均为 0。 [参考证明提交](https://github.com/z1074797591-spec/goldbach-proofs/tree/55a9d679083b374de80ca43b20b99e3ad2cb4a4f/research/reference-proofs/b23-marked-windows) · [PR #9244](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/9244)
