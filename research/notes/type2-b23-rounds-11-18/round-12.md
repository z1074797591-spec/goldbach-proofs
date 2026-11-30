# 第十二轮 · 闭合原宽弧并定位全圆有符号系数

记 \(L=\log n\)、\(B=\lfloor n^{1/3}\rfloor\)、\(U=\lfloor n^{1/16}\rfloor\)。以下证明对冻结宽弧 \(\mathfrak M_n\) 上的完整第（2，3）格，有
\[
 \int_{\mathfrak M_n\cap[0,1]} S_2(t)S_3(t)e(-nt)\,dt
       \ll_K n L^{-K}\quad(K>0).
\]
这里 \(S_i\) 是原锐频带、原截断 Möbius 权和原乘积约束下的真素数指数和。加回原 von Mangoldt 权时，使用第一轮任意掩膜上的素数幂误差 \(O(n^{15/16})\)。剩余的原次弧问题等价于证明完整全圆 **有符号** 固定系数为 \(o(n)\)。本轮同时证明，完整全圆的逐项绝对权和沿无穷多个偶数至少为 \(c n\)，所以已有逐盒绝对权节省在全带上存在真实障碍。

## 1. 研究台回读

2026-11-30 16:26–16:27（北京时间），官方 API 中冻结题和父格仍均为未证、未解决。父格实虚分拆的虚部子题已经核验，实部子题开放。受信索引有 6,227 个模块，含该虚部模块、乘法大筛与 Ramanujan 和等工具。官方题册状态使用目录修订 \(\texttt{bb71bad7}\)。截至检查时，历轮十个既有工具审核没有评论或采纳答复，官方 \(\texttt{reviews}\) 查询对本题和抽查的既有工具亦无已发布核验提交。主分支只读刷新至 \(\texttt{7c8c923a}\)，并核对了新迁移的筛法及圆法库、B22 外部归约和相邻研究讨论。虚部结果可用于最终形式化组装，现有邻题结果未提供下述固定目标的全圆有符号界。[冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [父格](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3) · [受信索引](https://www.goldbach.tech/verified-imports.json) · [实虚分拆](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/4708) · [B22 外部归约](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/6726) · [迁移库](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/6782) · [素数平方分母讨论 #5830](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/5830) · [历轮审核](README.md#有限和形式化)

## 2. 取盒与留下的弧层

取 \(a\asymp A=n^\alpha,\ c\asymp C=n^\gamma,\ p\asymp P,\ q\asymp Q\)。\(A,C\) 的指数端点理解到固定倍数。先处置 \(AP\) 或 \(CQ<n L^{-D}\) 的盒。每个 \(m\le n\) 有至多 \(16\) 个大于 \(U\) 的真素数因子，且 \(\sum_{a\asymp A}|w_U(a)|^2\ll A L^{O(1)}\)，所以 Parseval 给单侧平方能量 \(\ll AP L^{O(1)}\) 或 \(\ll CQ L^{O(1)}\)。对任何弧掩膜用 Cauchy–Schwarz，选 \(D\) 足够大后可累计至任意对数节省。以下 \(AP,CQ\in[nL^{-D},O(n)]\)。

采用第九轮的分离平滑权和锐端点恢复，写 \(E_r(p)=\theta_p-(r/\varphi(r))1_{(p,r)=1}\)，\(\theta_p=(\log p)1_{p\ {\rm prime}}\)。对于 \(\gamma\ge2/5\)，第九轮直接完成 \(c\) 变量，有固定尺度余量。对于 \(\gamma<2/5\)，两项模型和误差的混合项及纯模型按第九轮第 5 节处理。因此只需控制双误差。原圆周弧在充分大 n 时两两不交，因为异中心间距至少 \(1/(rr')\)，而冻结半径的和乘 \(rr'\) 为 \(O(B^2L^2/n)=o(1)\)。圆周上的 \(0/1,1/1\) 合为同一中心。按 \(r\asymp R\) 和 \(n|\beta|\asymp T=n^\tau\) 分层，\(T=1\) 包括零点。总有 \(RT\ll B L^2\)，且在本节剩余区 \(P,Q\gg R\) 及 \(P,Q\gg RT\) 都有固定幂次余量。[第九轮平滑、模型项和直接完成](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6748)

取 \(\rho=1/2000\)。只需检查
\[
 \tfrac32\alpha+2\gamma\le 101/96+\rho,\qquad
 \max(0,\gamma-1/3)\le\tau\le 1/12+\rho .
\tag{1}
\]
余下弧层由第十、十一轮的任意模数阈值覆盖。具体地，在 \(\tau\le\gamma-1/3\) 时，两侧较优阈值之和的中央余量至少 \(5/672\)，且和在这一区间单调不减。在 \(\tau\ge\gamma-1/3\) 时，左三阶 Burgess 配右 Poisson 给 \(3\alpha/2+2\gamma-101/96\) 的余量；用两侧 Poisson 给 \(\tau-1/12\) 的最小余量。因此 (1) 的外侧选择固定的半余量即可结算。无需对高次素幂部分 \(F_3(r)\) 分类。[第十轮第 4 和第 6 节](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6762) · [第十一轮第 1 和第 2 节](round-11.md)

下文保守取名义分母上限 \(R\ll n^{1/3}L^2/T\)。在 (1) 中 \(R^2T\ll\min(P,Q)L^{O(1)}\)。设
\[
\lambda_1=\tfrac32\alpha-\tfrac{25}{96}-\tau,\qquad
\lambda_2=2\gamma-\tfrac{11}{24}.
\]
令 \(g_1=(a,r),g_2=(c,r)\)。低公因子集合 \(g_i\le n^{\lambda_i-\rho}\) 的单侧平方能量有固定幂次节省的非主项与 \(O_K(n L^{-K})\) 的主项。分别以左低公因子配右完整侧、右低公因子配左完整侧，扣一次双低交集。这里完整侧才使用普通 Parseval，不对依赖 \(r\) 的公因子截断使用 Parseval。余下按 \(G_i\le g_i<2G_i\) 分箱，允许端点交截。\(G_1G_2>R n^\rho\) 交给第十一轮的有符号积分大公因子界。剩余每个矩形满足
\[
 G_1G_2\ll R n^\rho,\qquad
 G_i\gg n^{\lambda_i-\rho},\qquad
 \frac{R}{G_1G_2}\ll L^{O(1)}n^{1/96+2\rho}.
\tag{2}
\]
最后一个式子用 \(\lambda_1+\lambda_2-(1/3-\tau)\ge-1/96\)，允许分母窗实际更小。

## 3. 左侧小导子的平方能量

只在左侧按诱导本原导子分拆 \(E_r\) 的字符展开，切点取 \(F=Tn^{1/12}\)。左侧主特征仍由第九轮第 4 节处理。这里对右侧 \(G_2\le g_2<2G_2\) 的误差使用该矩形自己的平方能量。由右侧 Poisson 阈值，该能量为
\[
 \ll_\varepsilon n^{1+\varepsilon}G_2 n^{-\lambda_2}+O_K(nL^{-K}).
\tag{3}
\]
右侧能量未必低于线性量级，下面在同一矩形中相乘。

设左侧有效模数 \(r/g_1=f k\)，\(f>1\) 为本原导子，取 \(V=n^\eta T\)，其中 \(\eta>0\) 充分小。按第九轮第 2、3 节，Poisson 给左短因子和 \(\ll U\tau(r)L^{O(1)}\sqrt{f V}\)，诱导 Gauss 和和分子正交合计权 \(\ll n^\varepsilon g_1/k\)。Mellin 分离后的非主要预算保留 \(g_1 f k\asymp R\)。对于固定 \(g_1,f\)，允许的 \(k\) 落在单个二分比例区间，故 \(\sum 1/k=O(1)\)，包含接近 1 的端点。先对 \(k\)，再对 \(G_1\le g_1<2G_1\) 求和，得到
\[
 {\cal L}_{\le F}(G_1)
 \ll_\varepsilon n^\varepsilon
       \frac{U^2 V G_1^2 F}{n}(P+F^2V)P .
\tag{4}
\]
这里素数的大筛列只需 \(f\le F\)，且不随 \(g_1,k\) 改变。模型的非主字符项由低于首个非零频率的 Poisson 界剔除。式 (4) 是把一般能量界中的 \(R G_1\) 改为 \(F G_1^2\)，对小导子兑现了原模数与本原导子的差额。

在 (1) 中 \(F^2V\ll P\) 有固定余量。写 \(x=\log G_1/\log n,\ y=\log G_2/\log n\)。将 (3)、(4) 相乘，除以 \(n^2\)，非主对非主项的指数至多
\[
 \tfrac18+\tfrac1{12}+2\tau+2x-2\alpha+y-\lambda_2+\varepsilon
 \ \le\ -\tfrac1{24}+3\rho+2\varepsilon .
\]
此处 \(x+y\le1/3-\tau+\rho+O(\log L/\log n)\)、\(y\ge\lambda_2-\rho+O(1/\log n)\)、\(\lambda_2\ge5/24\)。另外 (2) 给 \(x\le1/3-\tau-\lambda_2+2\rho+O(\log L/\log n)\)，所以 (4) 本身也是次线性平方能量，可与右侧主项直接配对。左主项与右侧矩形的配对单独处理：左主项的平方能量在任意左公因子筛选下有任意对数节省，右侧**完整**误差用 Parseval。在逐矩形分割之前从双误差中去掉左主特征，先配右完整侧即可。执行顺序可取先去左主项，再按第 2 节删低公因子和大乘积，其原双误差大乘积界仍可用于包含左主项的矩形；详细的主项受限核算见第 5 节。

## 4. 大导子的剩余类投影与 Vaughan 均值

固定 \(a,c,q,r\)，令 \(m=r/g_1\)。对 \((p,r)=1\)，把 \(p\bmod m\) 的点质量在单位群上投影到本原导子 \(>F\) 的字符。这里投影 \(P_{m,>F}\) 是对群 Haar 内积正交投影。其系数可取
\[
 (P_{m,>F}\delta_p)(u)
     =\frac{1}{\varphi(m)}\sum_{\substack{\chi\bmod m\\f(\chi)>F}}
           \overline{\chi(p)}\chi(u)\qquad (u\in(\mathbb Z/m\mathbb Z)^*).
\]
用 \(u\) 替换有理中心的分子相位里的 p，实变量相位中仍用 p。对圆周上的约分 b 求和得到 \(c_r(a u+cq-n)\)。再对 \(\beta\) 做积分，乘核
\[
 K_r(ap+cq-n)=\int_{I_r}e\bigl(\beta(ap+cq-n)\bigr)\,d\beta .
\]
\(I_r\) 是该频带与原半径相交所得的至多两个区间，端点 \(\ll T/n\)。在 \(|z|\ll n\) 上，
\[
 \|K_r\|_\infty + \int_{|z|\ll n}|K'_r(z)|\,dz
   \ll (T/n)(1+\log(2T)).
\tag{5}
\]
在 \(|z|\le n/T\) 对积分直接求导。其余用端点公式，导数界 \(\ll T/(n|z|)+1/|z|^2\)。乘以 p 的盒权与乘积权，p 上的变差界仍为 \((T/n)L^{O(1)}\)，因为 \(p\mapsto ap+cq-n\) 单调，且光滑权至多花固定次对数。

在 \(c_r=\sum_{t\mid r}t\mu(r/t)1_{t\mid a u+cq-n}\) 中，令 \(\ell=(a,t)=(g_1,t)\)、\(s=t/\ell\mid m\)。若同余可解，u 在模 s 的唯一一类，非约分类无权。在约分类上，按 \(u\bmod s\) 推前投影等于 \(P_{s,>F}\delta_p\)。因为核 \(\ker((\mathbb Z/m\mathbb Z)^*\to(\mathbb Z/s\mathbb Z)^*)\) 上的字符和，精确消去不从 s 提升的字符，其余字符的本原导子不变。对 p 用一次 Abel 求和，剩下模 s 上的最大前缀误差。

具体令 \(M_P(\chi^*)=\max_{y\le c_0P}|\sum_{k\le y}\Lambda(k)\chi^*(k)|\)，\(c_0\) 覆盖 p 支撑。可用下列统一 \(\Delta(s)\) 控制投影后的前缀，常数与 r 无关：
\[
 \Delta(s)=\frac{1}{\varphi(s)}
       \sum_{\substack{f\mid s\\f>F}}
       \sum_{\chi^*\bmod f}^{*} M_P(\chi^*)
       +O_\varepsilon(n^\varepsilon\sqrt P).
\]
这里取 O 项为非负上界。素数的 \(p>r\) 保证提升不改其角色值，真素数与 Λ 的差为 \(O(\sqrt P L^{O(1)})\)。整数模型有局部因子 \(1_{(p,r)=1}r/\varphi(r)\)，容斥后对每个非主本原字符用 Pólya–Vinogradov，把最大前缀估为 \(O(n^\varepsilon\sqrt f)\)，因 \(f\le s\le 2R\ll P\) 包含在误差项中。对落在具体盒内的前缀可用两个前缀之差。

由于 \(\sum_{s\le 2R,\,f\mid s}1/\varphi(s)\ll L^{O(1)}/f\)，按 \(f\) 二分并用 Vaughan 的本原字符前缀均值
\[
 \sum_{f\le D}\frac{f}{\varphi(f)}
      \sum_{\chi^*\bmod f}^{*}M_P(\chi^*)
 \ll (P+DP^{5/6}+D^2\sqrt P)L^{O(1)},
\]
得
\[
 \sum_{s\le 2R}\Delta(s)
   \ll_\varepsilon n^\varepsilon(P/F+P^{5/6}+R\sqrt P).
\tag{6}
\]
这里使用的是普通长区间前缀均值。\(T\) 的变差代价显式保留在 (5)，由 (6) 的三个幂次余量承担。[Vaughan 原讲义第 6 节](https://personal.science.psu.edu/rcv4/Bombieri.pdf) · [Akbary–Hambrook 的显式版本](https://www.cs.uleth.ca/~akbary/Akbary-Hambrook.pdf)

需要在 (6) 前控制同一个 s 的算术重数。令 \(v=(c,\ell)=(g_2,\ell)\)。有项必有 \(v\mid n\)，此时 q 在模 \(\ell/v\) 的唯一一类。由于 \(Q\gg R\)，用整数计数乘 \(\log^{O(1)}n\) 的权上界，得 \(O(Q v/\ell\cdot L^{O(1)})\)。a、c 的个数分别为 \(O(A/g_1),O(C/g_2)\)。乘 \(t=s\ell\) 和 (5) 后，一个 \((r,t,g_1,g_2)\) 的预算至多
\[
 n L^{O(1)}\frac{T}{P}\,\Delta(s)\frac{s v}{g_1g_2}.
\]
固定 s，枚举 \(t=s\ell\) 及 \(r=tk\asymp R\)。\(k\) 的个数 \(\ll R/(s\ell)\)。对于每对 \(r,t\)，gcd 的选择数至多 \(\tau(r)^2\)。保留 \(v\mid(\ell,n)\) 后
\[
 \sum_{\substack{r,t,g_1,g_2\\t/(g_1,t)=s}}\frac{s v}{g_1g_2}
 \ll_\varepsilon \frac{n^\varepsilon R}{G_1G_2}
     \sum_{\ell\le 2R/s}\frac1\ell\sum_{v\mid(\ell,n)}v
 \ll_\varepsilon \frac{n^{2\varepsilon}R}{G_1G_2}.
\]
最后把 \(\ell=v j\) 代入，得到 \(\tau(n)(1+\log(2R))\)。因此高导子贡献至多
\[
 n^{1+\varepsilon}\frac{R}{G_1G_2}
   \left(\frac{T}{F}+\frac{T}{P^{1/6}}+\frac{RT}{\sqrt P}\right).
\tag{7}
\]
适当缩小前面各处的 \(\varepsilon\) 后可用式中的单一 \(\varepsilon\)。由 (1)，\(\alpha\le37/144+2\rho/3\)，\(\tau\le1/12+\rho\)。括号中第一项为 \(n^{-1/12}\)，另两项均为 \(O(n^{-1/30})\)（已留出固定次对数余量）。(2) 中损失最多 \(n^{1/96+2\rho}L^{O(1)}\)。式 (7) 在任意名义分母上均有固定幂次节省。

## 5. 左主特征与完整覆盖

为了使第 2 节的大乘积删项和第 3 节的主特征均严格适用，顺序取为：先从完整双误差中去左主特征，用其完整平方能量配右完整侧。低公因子删项沿用第 2 节。若右低公因子配左非主完整侧，左非主完整能量由左完整误差能量及左主能量的三角不等式控制。左低公因子配右完整侧，双低交集用各自受限能量。

对于高乘积矩形，在原双误差上使用第十一轮核。为把同矩形内的左主特征扣回，可以用同一个投影证明和第十一轮分壳计数。单位群主投影用 \(\delta_p\) 的均匀平均，在 mod s 推前仍是均匀平均。固定 \(a,c,q,t\)，若约分 u 同余可解，其权恰为 \(1/\varphi(s)\)，q 仍落入模 \(\ell/v\) 的一类。给 m 壳上端 \(M\ge n/T\)，先数 q 至多 \(O(Qv/\ell)\) 个，再按 \(|ap+cq-n|\le M\) 数 p 至多 \(O(P M/n)\) 个。乘 \(t/\varphi(s)\ll \ell L^{O(1)}\) 与核 \(O(1/M)\)，得每个 \((r,g_1,g_2)\) 预算 \(O_\varepsilon(n^{1+\varepsilon}(h,n)/(g_1g_2))\)，其中 \(h=(g_1,g_2)\)。这与第十一轮的真实双误差预算一致。因此对高乘积区的左主项也有 \(O_\varepsilon(n^{1+\varepsilon}R/Y)\) 界。

最后在中间矩形使用 (4) 对 (3)、以及 (7)。名义分母、\(\beta\) 尺度、公因子与原盒都是对数多个。所有新增幂次余量均固定，所有旧模型、主特征和锐化误差可选任意对数预算。合并得到原宽弧全带的 \(O_K(nL^{-K})\) 界。符号估计全过程保留 \(n\)，不需要对目标平均。该推导沿用第九至十一轮的 Mellin 转移、纯模型与混合项、锐边界估计以及外侧弧的覆盖。

## 6. 全圆最后缺口与绝对权下界

定义完整有符号系数
\[
 {\cal C}_{23}(n)=
 \sum_{\substack{ap+cq=n;\ p,q>U\ {\rm prime}\\
      \lfloor n^{1/4}\rfloor<a\le\lfloor n^{1/3}\rfloor\\
      \lfloor n^{1/3}\rfloor<c\le\lfloor n^{2/3}\rfloor}}
     w_U(a)w_U(c)\log p\log q .
\]
由正交性、上述宽弧界及素数幂删项，冻结次弧复积分为
\[
 {\cal C}_{23}(n)+O_K(n L^{-K}+n^{15/16}).
\]
这在原 \(n\) 范围内把解析目标等价地归约到 \({\cal C}_{23}(n)=o(n)\)。已有各盒绝对权上界以及可累计的上端窄带继续有效。

**绝对权全带下界。** 令 \(X\to\infty\)，选四个奇素数，且
\[
  X^{13/48}\le a\le X^{5/16},\quad
  X^{3/8}\le c\le X^{5/12},\qquad X/2\le ap,cq\le 3X/4 .
\]
则 \(n=ap+cq\) 为 \([X,3X/2]\) 上的偶数。两带的四个端点都有固定幂次余量。\(a,c\) 为大于 U 的素数，所以 \(w_U(a)=w_U(c)=-1\)，且 \(p,q>U\)。这些区间还使 \(p\ne q,\ q\nmid a,\ p\nmid c\) 对充分大的 X 自动成立。由素数定理，一致地对给定 a 有
\(\sum_{X/(2a)\le p\le 3X/(4a)}\log p\gg X/a\)，c 侧相同。用素数 Mertens 和，在 a、c 各自的固定指数区间 \(\sum 1/a,\sum 1/c\) 都有正的常数下界。因此这些项在偶数 \(X\le n\le3X/2\) 上的绝对权和之和为 \(\gg X^2\)，从而有一列偶数使绝对权和为 \(\gg n\)。这个证据位于 \(AC\le n^{35/48+o(1)}\) 的低乘积范围，也位于两个乘积均为 n 的固定正比例的范围。它解释了为何即使全圆逐盒界一致，也必须在累加前保持 \(w_U(a)w_U(c)\) 的符号。

## 7. 公开研究与接续

Pouly 的预印本在固定移位、规定除数与一个真素数权下，求出截断 Vaughan 剩余的若干有符号补偿项。其按单格计算局部主项的做法可供比较，此处仍需逐偶数、双真素数权的全圆估计。社区的 B22 外部归约及虚部证明分别保留为相邻格工具与最终对称性接口。本轮仅归档书面证明，未提交冻结题或复制以往工具审核。关于全圆长第三带和精确高模数余项，见第十三轮。[Pouly 的原文](https://hexagonmath.org/2611.01195v1) · [第十三轮档案](round-13.md)

用有理数按有限单位群的条件平均和 Möbius 反演复核了 182,557 个导子投影项，用整数复核了 6,209,280 个同余纤维，另逐个核对 (1)、(2) 下的指数端点。核验范围为有限代数和参数检查，解析估计的证明见上。
