# Type-II wide arcs and the fixed-target critical box

For Type-II cell (2,3), this note gives a proof of the full wide-arc estimate in the critical box and in two stated regions of other boxes. It also bounds the full-circle coefficient when $AC\le n^{1-\delta}$ for fixed $\delta>0$. Together these estimates prove that the original minor-arc integral is $o(n)$ in the critical box. The target $n$ stays fixed throughout.

- Mellin inversion of the product variable followed by Fourier Plancherel transfers each range $n|\beta|\asymp T$ to hybrid frequency $|t|\le n^\eta T$. If $r$ is an allowed arc denominator, the joint cap $rT\ll B(\log n)^2$ pays for the $T$-dependent twisted character bound. The principal character uses the unconditional Saffari–Vaughan short-interval mean square.
- In the long third band $C\ge n^{19/48+\zeta}$, completing $c=d\ell$ directly leaves resonance exactly when $r/(r,q)\mid d$. The resonant term outside $q\mid r$ is supported on $r\le U$, where effective-modulus transfer applies.
- In the full-circle coefficient, fix $a,c$, and parametrize the solutions by two integer linear forms. A two-form Selberg upper bound, together with Ford’s divisor-interval estimate for the support of the truncated Möbius weights on both sides, saves a fixed power of $\log n$ when $AC\le n^{1-\delta}$.
- The reusable Lean module [Type2NonzeroLatticeMass.lean](../../lean/Conjectures/Goldbach/Type2NonzeroLatticeMass.lean) verifies the nonzero lattice mass used in the stationary part of Poisson completion. It bounds a weighted sum over nonzero integer modes inside an arbitrary scaled window. It is independent of the repository’s analytic modules and uses Mathlib alone. Sections 2–9 below provide mathematical proofs of the analytic estimates.

The tool is designed for the repository’s pinned Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

~~~sh
python .agents/skills/goldbach-lean-tools/scripts/verify_tool.py Conjectures.Goldbach.Type2NonzeroLatticeMass --smoke
~~~

# 第九轮 · 混合大筛闭合临界盒全宽弧

对固定目标 $n$，取 $B=\lfloor n^{1/3}\rfloor$、$U=\lfloor n^{1/16}\rfloor$。宽弧为约分中心 $b/r$、$1\le r\le B$ 两侧的 $|\beta|\le w/r$，其中 $w\ll B(\log n)^2/n$。在第（2，3）格临界盒 $A,C\asymp n^{1/3},\ P,Q\asymp n^{2/3}$，**全宽弧的真实素数乘积积分，包括外翼**，对任意固定 $K,\varepsilon>0$ 满足
$$
 O_{K,\varepsilon}\bigl(n(\log n)^{-K}+n^{35/36+\varepsilon}\bigr).
$$
积分保留目标相位 $e(-n(b/r+\beta))$。原来的锐乘积边界和盒端点可恢复。证明不需要对目标 $n$ 平均或使用 GRH。

**临界盒的原次弧积分也得到 $o(n)$**。第 9 节用双线性素数上界筛和短 Möbius 权的条件支撑稀疏性，对 $AC\le n^{1-\delta}$（固定 $\delta>0$）的盒证明全圆固定系数的绝对权和为 $O_\delta(n(\log n)^{-\xi_0})$，其中 $\xi_0>0$ 可取绝对常数。合并上述全宽弧界即可。这个结论覆盖该临界盒以及满足两条覆盖条件的非临界盒。

同一方法覆盖一片非临界尺度。若 $A\asymp n^\alpha,\ C\asymp n^\gamma,\ AP,CQ\asymp n$，其中 $1/4\le\alpha\le1/3,\ 1/3\le\gamma\le1/2$ 且 $2\alpha+\gamma>11/12$，可将 $35/36$ 换成 $1-\sigma$，其中
$$
                  \sigma=(2\alpha+\gamma-11/12)/3.
$$
界对这些指数的固定紧子区间及距直线 $2\alpha+\gamma=11/12$ 的固定正余量一致。若仍需原次弧积分，必须另估计全圆固定系数。本轮闭合的是所列盒子的宽弧一侧。

对长第三带 $19/48<\gamma\le2/3$，还有一条直接完成 c 变量的路线，给 $O_K(n(\log n)^{-K})$ 的全宽弧界，覆盖全部 $1/4\le\alpha\le1/3$。边界 $\gamma=2/3$ 处允许余因子素数整除弧分母。该范围的统一性需在 $19/48$ 上方保留固定正余量。

## 1. 继承、公开核对与权重

第八轮给出中央双误差的两阈值结算、共同因子上的 Ramanujan 降模、全宽弧的大公因子乘积界，以及临界盒的纯模型和混合项界。本轮把第八轮的导子能量法移到所有弧内频率。冻结任务和父格在 2026-11-30 再次核对时仍显示未证、未解决。第八轮工具审核 #6741 无评论、未关闭。所核对的有符号余项与深弧讨论涉及其它相关量，未见采用下述乘积 Mellin 分离和混合大筛得到的全宽弧盒界。[第八轮档案](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6741) · [冻结任务](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [父格](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3) · [工具审核 #6741](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6741) · [有符号余项讨论 #6517](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6517)

以下 $e(x)=\exp(2\pi i x)$。对 a 侧写 $W(a,p)=W_A(a/A)W_P(p/P)H(ap/n)$，各函数具有固定正尺度的紧支撑、各阶导数只损失固定次对数。$W_A$ 允许原盒端点的对数尺度平滑，$H$ 可包含第七轮的乘积阶跃。另一侧对称。真素数对 $p\ne q$ 可用既有对角界从完整乘积再划出。素数权 $\theta_p={\bf1}_{p\ {\rm prime}}\log p$，模型和误差定义为
$$
 L_r(p)=\frac r{\varphi(r)}{\bf1}_{(p,r)=1},\qquad E_r(p)=\theta_p-L_r(p).
$$
盒内真素数 $p\gg P\gg B$，故 $E_r$ 在单位类外为零。$w_U(a)=-\sum_{d\mid a,\,d\le U}\mu(d)$。

对原锐 a 端点，平滑宽度取 $\xi A$，其中 $\xi=(\log n)^{-J}$。由 $|w_U(a)|\le\tau(a)$、Cauchy–Schwarz 和 $\sum_{a\ll A}\tau(a)^4\ll A(\log n)^{O(1)}$，边界带的平方权和为 $O(A\sqrt{\xi}(\log n)^{O(1)})$。每个 $ap\ll n$ 的盒内素数余因子数为 $O(1)$，故全圆 Parseval 给单侧差的平方能量 $O(n\sqrt{\xi}(\log n)^{O(1)})$。另一侧总平方能量为 $O(n(\log n)^{O(1)})$。对任何弧集的双线性改变为 $O(n\xi^{1/4}(\log n)^{O(1)})$。锐乘积端点可同样处理：对每个 a，有 $O(\xi P+1)$ 个 p 受影响，用 $(\log p)^2$ 的平凡上界后得 $O(n\xi(\log n)^{O(1)})$ 的单侧平方能量。取足够大的 $J$ 即可恢复全部所列锐端点。

## 2. 从弧内频率转到 Mellin 频率

将 $\beta$ 以 $T$ 分层。$T=1$ 包含 $|n\beta|\le1$，其它层为 $T<|n\beta|\le2T$。每层有 $r\le R=\min(B,O(B(\log n)^2/T))$，$T\ll B(\log n)^2$。令 $V=n^\eta T$，其中 $0<\eta<1/100$ 可任意小。

对固定 $r,g=(a,r),m=r/g$，在模 $m$ 的单位群上作字符展开。系数含 $\tau_m(\bar\chi)/\varphi(m)$，约分分子从模 $r$ 到模 $m$ 等纤维，故对分子的平方和权仍为 $\varphi(r)|\tau_m(\bar\chi)|^2/\varphi(m)^2$。记
$$
 \begin{aligned}
 A_g(\chi,t)&=\sum_{(a,r)=g} w_U(a) W_A(a/A)\chi(a/g)(a/A)^{it},\\
 P_r(\chi,t)&=\sum_p E_r(p)W_P(p/P)\chi(p)(p/P)^{it}.
 \end{aligned}
$$
把 $H(x)e(n\beta x)$ 作 Mellin 反演，$x=ap/n$。采用 $\mathcal H_\beta(t)=\int_0^\infty H(x)e(n\beta x)x^{-it}\,dx/x$ 的记号，则角色分量为
$$
 \frac1{2\pi}\int_{\mathbb R}\mathcal H_\beta(t)
             (AP/n)^{it} A_g(\chi,t)P_r(\chi,t)\,dt.
$$
在 $|t|>V$ 内，$|n\beta|\le2T$，相位在固定 x 支撑上无驻点，反复分部积分给 $|\mathcal H_\beta(t)|\ll_L(\log n)^{O_L(1)}|t|^{-L}$。因 $V\ge n^\eta$，尾部在后续所有有限和中都可做到 $O(n^{-D})$，$D$ 任意，只需按 $\eta,D$ 选 $L$。

截断到 $|t|\le V$ 后，先在 x 上视作函数 $H(x)x^{-1}$ 乘以 Mellin 反演，再对 $\beta$ 用线性 Fourier Plancherel，扩大到整条实轴。由于 x 支撑离零有固定距离，在 $s=\log x$ 变量上再用 Plancherel，得到平方积分
$$
  \ll \frac1n\int_{-V}^V |A_g(\chi,t)P_r(\chi,t)|^2\,dt + O(n^{-D}).
$$
常数一致于 $r,g,\chi$。这一步在平方积分内做变换，避免为点值的两次部分求和支付 $T$ 的高次幂。合并 $g$ 时损失至多 $\tau(r)$。每层可按同一集合选定允许的 $g$，非负平方能量可以扩大 $r$ 的允许范围至 $R$。[Helfgott 的加性扭曲 Mellin 变换](https://arxiv.org/abs/1305.2897)

## 3. 非主特征与混合大筛

**扭曲短和。** 若 $\chi^*$ 是本原非主特征，模 $f>1$，$\Phi$ 为固定正尺度光滑权，则一致于所有 $M>0$，
$$
 \left|\sum_{\ell\ge1}\chi^*(\ell)\Phi(\ell/M)(\ell/M)^{it}\right|
 \ll \sqrt{f(1+|t|)}(\log n)^{O(1)}.
$$
对各余类作 Poisson，得到 $M/\sqrt f$ 乘以频率 $M j/f$ 上的 Fourier 变换和，Gauss 系数范数归一到至多 1，$j=0$ 项为零。把 $H_t=1+|t|$。$|M j/f|\le c H_t$ 时，二阶导数估计给各积分 $O(H_t^{-1/2}(\log n)^{O(1)})$，因为相位为 $t\log y-2\pi(M j/f)y$，且 $y$ 在正尺度紧集；$|t|\le1$ 用平凡积分。该段非零格频个数至多 $2c f H_t/M$，无需额外的 1。取 $c$ 充分大后，余段 $|M j/f|>c H_t$ 无驻点。其积分为 $O_L((\log n)^{O_L(1)}|Mj/f|^{-L})$。按二分频带以相同的非零格点数上界求和，得 $O_L(\sqrt f H_t^{1-L}(\log n)^{O_L(1)})$。

在 $A_g$ 中，诱导模数为 $m=fk$。展开 $w_U(ga')$ 与诱导特征的互素条件。每个条件 $d\mid ga'$ 等价于 $d/(d,g)\mid a'$，其余互素条件通过容斥处理。每段换元后得到上述某个尺度 $M$ 的和，若换元步长与 $f$ 不互素则该段为零。总计至多 $U\tau(m)$ 段，因此
$$
 |A_g(\chi,t)|\ll U\tau(m)(\log n)^{O(1)}\sqrt{fV},\qquad |t|\le V.
$$
模型 $L_r$ 在 $P_r(\chi,t)$ 中可用 Poisson 完成。其模 $r$ 周期函数 ${\bf1}_{(p,r)=1}\chi(p)$ 在非主特征时均值为零。由于 $rV/P\ll B(\log n)^2n^\eta/P=o(1)$，所有非零格频都在无驻点区，重复分部积分给任意幂次小。真素数部分中 $\chi(p)=\chi^*(p)$，与 $g,k,r$ 无关。令
$$
 {\cal E}_V(f)=\sum_{\chi^*\bmod f}\int_{-V}^V
 \left|\sum_{p\ {\rm prime}}\log p\, W_P(p/P)\chi^*(p)(p/P)^{it}\right|^2 dt .
$$
混合大筛给 $\sum_{f\le R}{\cal E}_V(f)\ll (P+R^2 V)P(\log n)^{O(1)}$。简证是把 $\log p$ 作为频率。长度 $1/V$ 的滑动对数区间指标的 Fourier 变换在 $|t|\le V$ 上模长 $\gg 1/V$，故 Plancherel 控制截断能量。对每个滑动窗，其中的整数 $p$ 落在长度 $O(P/V+1)$ 的普通区间，应用乘法大筛。每个 p 被计入的对数窗测度恰为 $1/V$，于是得到 $P+R^2V$（因 $V\ll P$ 可吸收整数端点）。此处用的是不依赖 $g,k$ 的同一素数序列。[Montgomery–Vaughan 的乘法大筛](https://doi.org/10.1017/9781009445030.005) · [Gallagher 窗口法](https://arxiv.org/abs/1411.1739)

对非主特征用 $|\tau_m(\bar\chi)|^2\le f$ 和 $\varphi(r)/\varphi(m)^2\ll_\varepsilon n^\varepsilon g/(fk)$。若允许的公因子集合为 $I$，记 $D_I=|I|$，则平方积分的非主项受控于
$$
 \frac{n^\varepsilon U^2}{n}
 \sum_{\substack{g\in I,\,f,k\ge1\\gfk\le R}}\frac{g f V}{k}\,{\cal E}_V(f)
 \ll_\varepsilon
 \frac{n^\varepsilon U^2 R V D_I}{n}\,(P+R^2 V)P .
$$
在求和中保留 $g f k\le R$ 后，用 $g f V/k\le RV/k^2$ 兑现第八轮的有限和节省。$RV\ll B n^\eta(\log n)^2$ 抵消了扭曲短和的额外频率因子，而 $R^2V\ll B^2 n^\eta(\log n)^2$。取足够小的 $\eta$，并把二分层数纳入任意小幂，最终界为
$$
 {\cal L}_{\rm non}(I)
 \ll_\varepsilon n^\varepsilon \frac{U^2 B}{n}(P+B^2)P\,D_I.
$$
临界尺度时它恰为 $O_\varepsilon(n^{19/24+\varepsilon}D_I)$，适用于全宽弧。

## 4. 主特征的短区间平方能量

主特征中，模型 p 上的零格频为 $\int W_P(x/P)(x/P)^{it}\,dx$，因为 $r/\varphi(r)$ 抵消单位密度。非零格频仍任意幂次小。设
$$
 F(t)=\int_0^\infty (x/P)^{it} W_P(x/P)\,d\nu(x),
 \qquad d\nu=d\theta-dx .
$$
同一个对数滑动窗的 Plancherel 估计给
$$
 \int_{-V}^V |F(t)|^2dt
 \ll V^2\int_0^\infty
 \left|\int_u^{(1+\delta)u}W_P(x/P)\,d\nu(x)\right|^2\,\frac{du}{u},
 \qquad \delta=e^{1/V}-1.
$$
其中 $\delta\asymp V^{-1}$，且 $V\le P^{3/4}$ 对充分大的 $n$ 成立。在 $u\asymp P$ 的有限个二分区间，Saffari–Vaughan 的乘法短区间 Selberg 积分（引理 5，式 (6.3)，采用 Huxley 密度常数 $12/5$）给 $\int |\theta((1+\delta)u)-\theta(u)-\delta u|^2\,du/u\ll_H P^2\delta^2(\log P)^{-H}$ 对任意 $H$ 成立。此处 $\delta\gg P^{-3/4}$ 位于 $\delta\ge P^{-5/6+\epsilon_0}$ 区，$\epsilon_0$ 可取 $1/24$。

权 $W_P(x/P)$ 替换为 $W_P(u/P)$ 的误差是 $O(P\delta^2(\log n)^{O(1)})$，因窗内权变动 $O(\delta(\log n)^{O(1)})$，而 $d\nu$ 的绝对质量至多 $O(\delta P\log n)$。由 $V\ge n^\eta$，平方后乘 $V^2$ 给任意对数节省。故 $\int |F(t)|^2dt\ll_H P^2(\log n)^{-H}$。乘以 $|A_g(\chi_0,t)|\ll (A/g)\tau(g)\log n$，利用 $|\tau_m(\chi_0)|\le1$，对 $r=gm$ 求和仅付 $\sum_{gm\le B}(gm)^{-1}\tau(gm)^{O(1)}$ 的调和对数，再除以 $n$，得到主特征全宽弧能量 $O_K(n(\log n)^{-K})$，一致于任意 $I$。[Saffari–Vaughan 原文第 6 节](https://aif.centre-mersenne.org/item/10.5802/aif.649.pdf) · [Languasco–Zaccagnini 对同一短区间界的重述](https://arxiv.org/pdf/1206.0250)

## 5. 全宽弧结算和非临界覆盖

全宽弧上的无限制一侧有 $O(n(\log n)^{O(1)})$ 平方能量。真实素数函数用不交宽弧和全圆 Parseval。模型完成后零频的 $\beta$ 包络为 $(1+n|\beta|)^{-1}$，权为 $(AP/\varphi(r))\tau(r)^2(\log n)^{O(1)}$。平方积分及分子求和留下可积的包络和调和权 $\sum_r\tau(r)^4/\varphi(r)$。非零格频为任意幂次小。同一个计算适用于本轮列出的所有尺度。

大公因子乘积 $g_1g_2>Y$ 的绝对转移沿用第八轮。按 $b$ 合成 Ramanujan 和，每个 $t\mid r$ 将 p、q 先后限入两个余类。因 $P,Q\gg B$，Brun–Titchmarsh 给与临界盒同样的 $O_\varepsilon(n^{1+\varepsilon}B/Y)$，使用 $AC P Q\asymp n^2$ 及 $\sum_{[g_1,g_2]\mid r}1/r$。每个离散因子计数 $O(A/g_1),O(C/g_2)$ 仍有效，因为有贡献时 $g_i$ 不超过相应区间上端。该界对所有由 $r,g_1,g_2$ 选取的子和成立。

令非主能量为 $O_\varepsilon(n^{1-\lambda_i+\varepsilon}|I_i|)$。临界有 $\lambda_1=\lambda_2=5/24$。其它所列尺度时，由第 3 节得
$$
       \lambda_1=2\alpha-11/24,\qquad
       \lambda_2=\gamma-1/8 .
$$
两者都为正。设 $\sigma=(\lambda_1+\lambda_2-1/3)/3>0$，$x_i=\lambda_i-2\sigma,\ z_i=\lambda_i-\rho$，$\rho>0$ 在最终的 $\varepsilon$ 预算内。

1. 至少一侧 $g_i\le n^{x_i}$ 时，用该侧能量和另一无限制侧的能量。低阈值交集通过两侧受限能量扣一次。若 $x_i<0$，对应集合为空。非主配对给 $O_\varepsilon(n^{1-\sigma+\varepsilon})$。
2. 两侧均超过各自低阈值且一侧超过 $n^{z_i}$ 时，$g_1g_2>n^{1/3+\sigma-\rho}$，用全宽弧的乘积界。
3. 剩余两侧按 $g_i$ 二分，矩形低尺度为 $D_1,D_2$。若 $D_1D_2>n^{1/3+\sigma}$，整块交给乘积界。其它矩形的非主对非主项由两侧能量开方，至多 $n^{1-(\lambda_1+\lambda_2)/2+\varepsilon}\sqrt{D_1D_2}\le n^{1-\sigma+\varepsilon}$。两侧的任一主特征配对均有任意对数节省，因为受限非主能量已经严格小于线性尺度。

盒尺度临界时，$\sigma=1/36$。所有幅度界一致于固定目标，Cauchy–Schwarz 允许原相位 $e(-n(b/r+\beta))$。

混合项及纯模型在临界盒直接使用 [第八轮](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6741)。在上述非临界区也有相同的任意对数节省。对混合项，若误差侧因子尺度为 $n^u$，选固定 $0<\kappa<\lambda_i$ 且 $\kappa>\max(0,(u-1/3)/2)$。这些区间中始终存在该 $\kappa$。当 $g_i\le n^\kappa$ 时用全宽弧能量。否则，对模型侧作 Poisson 后用 $t/(c,t)\mid r/(c,r)$，有效模数至多 $B/n^\kappa \ll \sqrt Q/(\log n)^D$（误差在 p 侧时将 Q 换成 P），用第七轮的有效模数转移和 Bombieri–Vinogradov。转移的总尺度仍为 $O(n)$，因为 $AC P Q\asymp n^2$。所需模型导数按原 p 积分变量完成，有 $a|\beta|\le O(Aw/r)=o(1/r)$，且积分包络在 $n\beta$ 上快速衰减。

纯模型沿用第六轮的短 Möbius 前缀和 $S_r=\sum_{r\mid d,\ d\le U}\mu(d)/d$。取固定 $0<\kappa'<1/16$。对 $r\le n^{\kappa'}$，主系数满足 $|S_r|\ll_H r^{-1}(\log n)^{-H}$，端点误差为 $O(U\sigma_1(r)/\varphi(r))$。沿 a、c 的分部求和使用同一包络，只多对数。在对 $b$ 求和后乘 $c_r(-n)$。含一个或两个端点误差的预算分别为 $O_\varepsilon(n^{1+\varepsilon}U(A^{-1}+C^{-1}))$ 和 $O_\varepsilon(n^{1+\varepsilon}U^2 n^{\kappa'}/(AC))$。对于 $r>n^{\kappa'}$，直接模型权给 $O_\varepsilon(n^{1+\varepsilon}\sum_{r>n^{\kappa'}}|c_r(n)|/r^2)$，有严格幂次节省。故纯模型、混合项和全部双误差可在同一宽弧上相加。[第六轮纯模型](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6658) · [第七轮有效模数](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6661)

## 6. 长第三带的直接 Poisson 完成

设 $C\ge n^{19/48+\zeta}$、$C\lesssim n^{2/3}$、$CQ\asymp n$，其中 $\zeta>0$ 固定。在第三带展开 $w_U(c)$，令 $c=d\ell$、$d\le U$。固定素数 q，先对 $\ell$ 作 Poisson，长度为 $C/d$。有
$$
 r|d q\beta|\ll UQ w\ll U B C^{-1}(\log n)^2=o(1),
 \qquad C/(dr)\ge C/(UB)\gg n^\zeta .
$$
因此若 $r\nmid dq$，所有格频距相位至少 $1/(2r)$。用任意多次平滑分部积分，得全部贡献任意幂次小。若 $r\mid dq$，恰有一个零格频，给出
$$
 \frac1d\, I_C(q,\beta),\qquad
 I_C(q,\beta)=\int W_C(v/C)H(vq/n)e(\beta vq)\,dv,
$$
其余格频同样任意幂次小。且 $I_C(q,\beta)\ll_L C(\log n)^{O_L(1)}(1+n|\beta|)^{-L}$。相位的小偏移是在 Poisson 前保留的。定义 $h=r/(r,q)$，则 $r\mid dq$ 等价于 $h\mid d$。故零格频系数为 $-S_h$，其中 $S_h=\sum_{d\le U,\,h\mid d}\mu(d)/d$。

若 $q\mid r$，因为 $q\gg Q\gg B$ 或 $q\gg B$ 的固定倍数，$h=r/q=O(1)$，且每个 $r\le B$ 仅有 $O(1)$ 个候选 q。第六轮的 Mertens 估计给 $|S_h|\ll_H(\log n)^{-H}$，一致于这些 h。故这部分在整组弧上的平方能量为
$$
 \ll_H C^2 B^2 n^{-1}(\log n)^{-H}\ll_H n(\log n)^{-H}.
$$
与第二带的全圆 Parseval 配对即可。这个删项专门处理 $Q\asymp B$ 的上端。

其余 $q\nmid r$ 的主项可写为
$$
    -S_r X_r(\beta),\qquad
 X_r(\beta)=\sum_{q\nmid r}\theta_q W_Q(q/Q)I_C(q,\beta).
$$
它与约分分子 b 无关，且只支持 $r\le U$。由素数权的平凡上界或 Chebyshev 界，$|X_r(\beta)|\ll_L CQ(\log n)^{O_L(1)}(1+n|\beta|)^{-L}$。

对第二带按 $\theta_p=L_r(p)+E_r(p)$ 分开。真素数误差与 $X_r$ 配对时，对分子先求和得到 $c_r(ap-n)$。展开后有效模数 $s=t/(a,t)\le r\le U$ 全在 Bombieri–Vinogradov 区。用 $|S_r|\ll\log(2U)/r$、$\beta$ 包络和 p 权一次导数，第七轮有效模数转移给出的前置尺度是 $CQA/n$。再乘 $P$ 及任意对数节省，得到 $O_K(n(\log n)^{-K})$。另一项完成第二带模型 p 后，两个主项与 b 无关。求分子和得到 $c_r(-n)$，积分上界为
$$
 \ll n(\log n)^{O(1)}
       \sum_{r\le U}|S_r|\,|c_r(n)|\,\tau(r)^2/r .
$$
对 $r\le n^{\kappa'}$ 采用 $|S_r|\ll_H r^{-1}(\log n)^{-H}$，其中 $0<\kappa'<1/16$。$\sum_{r\ge1}|c_r(n)|\tau(r)^2/r^2$ 只长固定次对数，展开 Ramanujan 和后用 $\sum_{d\mid n}\tau(d)^2/d$。其 Euler 因子在素数 $\ell\mid n$ 处为 $1+O(1/\ell)$，按 $\ell\le\log n$ 或更大求和即可。余下 $r>n^{\kappa'}$ 用 $|S_r|\ll\log n/r$ 和 $\sum_{r>n^{\kappa'}} |c_r(n)|/r^2\ll \tau(n)n^{-\kappa'}$，有严格幂次节省。此处还应计入模型完成的任意幂次小余项。合并各项即得本节全宽弧界。

## 7. 全圆系数与未覆盖区

在本轮覆盖的盒中，冻结次弧积分等于
$$
 \sum_{ap+cq=n} w_U(a)w_U(c)\log p\,\log q\,W(a,p)\widetilde W(c,q)
  +O_{K,\varepsilon}\bigl(n(\log n)^{-K}+n^{1-\sigma+\varepsilon}\bigr),
$$
其中首项 p、q 为真素数。等式来自全圆正交和本轮宽弧界，锐端点按第 1 节恢复。第 9 节估计首项后，把两条宽弧新覆盖取并集，仍有两类问题。第一类是同时满足 $2\alpha+\gamma\le11/12$ 与 $\gamma\le19/48$ 的饱和乘积盒及阈值边界，缺少宽弧界。第二类是 $AC$ 接近 $n$ 时参数区间过短的全圆系数。另有前几轮判据未覆盖的低乘积盒。不能从已覆盖盒直接推出整个第（2，3）格。

## 8. 全圆固定系数的低有效模数部分

在第 6 节长第三带内，若另外有 $Q\le\sqrt P\,n^{-\delta_0}$（$\delta_0>0$ 固定），则可以对全圆系数划出并完成一块。指数条件为 $\gamma>(1+\alpha)/2$。展开 $w_U(c)=-\sum_{d\le U,d\mid c}\mu(d)$，并用 $c=(n-ap)/q$。先按 $q\mid a$ 划项。该情况必有 $q\mid n$，每个 q 仅需 $O(A/q)$ 个 a 和 $O(P)$ 个 p（无 a 时直接为零），故总贡献 $O_\varepsilon(n^{1+\varepsilon}/Q)$。其余项中 $q\nmid n$，因为若 $q\mid n$ 就有 $q\mid p$，而本范围两素数尺度严格分离。

记 $e=(a,d)$、$v=d/e$。经 $\mu(d)$ 限制，仅有平方自由 d。原同余 $ap\equiv n\bmod dq$ 在 $e\mid n$ 时约为唯一余类，模数 $s=qv$，且该类约分当且仅当 $(v,n)=1$。另一方面 $v$ 与 a 互素。因盒内 $p\gg qU$，非约分类没有真实素数。定义 $R_0=c_0\sqrt P/(\log n)^D$，其中 $D$ 取决于所需节省。以下证明 $s\le R_0$ 的**有符号 d 展开子和**为 $O_K(n(\log n)^{-K})$。

对固定 a、q，p 上的平滑权是 $W_A(a/A)W_P(p/P)H(ap/n)W_C((n-ap)/(qC))H((n-ap)/n)$ 乘以 q 的盒权。该权在 p 上的总变差至多固定次对数，且与 d 无关。对低模数部分，余类里的素数对数权先替换为该权的积分除以 $\varphi(s)$。每个 s 至多确定一个 q，因为 $q>U$ 而 $v\le U$。固定 e 后，a 只取 e 的倍数，绝对权和为 $\ll(A/e)\tau(e)\log n$。故替换总误差至多 $A(\log n)^{O(1)}\sum_{s\le R_0}\Delta(P;s)$，由 Bombieri–Vinogradov 得任意对数节省。这里对 p 的前缀误差取最大并用部分求和，权与 q 的变化不改变该界。

替换后的同余主项，对固定 a、q 可把 $1/\varphi(q)$ 及 p 积分提出，剩下带符号权为
$$
 \sum_{\substack{e\mid(a,n)\\e\le U}}\mu(e)
    \sum_{\substack{v\le\min(U/e,R_0/q)\$v,an)=1}}
       \frac{\mu(v)}{\varphi(v)} .
$$
上式的参数条件可逐个素数检验。特别地，$(v,n/e)=1$ 等价于 $(v,n)=1$，因为 $(v,a)=1$ 且 $e\mid a$。对于 $e\le n^{\kappa''}$ 的固定小阈值 $0<\kappa''<1/16$，内和截止点至少是 n 的某个固定正幂。对任意 $Z\ge n^\eta$ 与 $M_0\le n^{O(1)}$，有
$$
 \sum_{v\le Z,\,(v,M_0)=1}\frac{\mu(v)}{\varphi(v)}
          \ll_{H,\eta}(\log n)^{-H}.
$$
具体地，将 $\mu/\varphi$ 卷积拆成 $\mu(v)/v$ 与乘法函数 $b$，其中 $b(\ell^j)=-1/(\ell^j(\ell-1))$ 对素数 $\ell$ 和 $j\ge1$ 成立。这个局部等式来自 $(1-z/(\ell-1))/(1-z/\ell)$。限制 $(v,M_0)=1$ 时可同步限制两个卷积因子。因 $\sum |b(k)|k^{1/4}<\infty$，按 $k\le\sqrt Z$ 分开，对前段用第六轮的受限 $\mu(v)/v$ Mertens 界，后段用绝对收敛。

最后按 e 的倍数对 a 求和。小 e 段只付调和对数。大 e 段用 $\sum_{e\mid n,\ e>n^{\kappa''}}\tau(e)/e\ll_\varepsilon n^{-\kappa''+\varepsilon}$ 和 $\sum_{v\le U}1/\varphi(v)\ll(\log n)^{O(1)}$，有幂次节省。q 侧 $\sum_{q\asymp Q}\theta_q/\varphi(q)$ 至多固定次对数。以上主项和误差合计为 $O_K(n(\log n)^{-K})$。在这一长带子区，固定系数的剩余困难缩至 $s=qv>R_0$，因而 $v\gg n^{\delta_0}(\log n)^{-D}$。这给出需做更高模数分散的精确范围。

## 9. 用 Möbius 支撑稀疏性控制全圆固定系数

这里 $a\asymp A$、$c\asymp C$，两尺度在原第（2，3）带，$AC\le n^{1-\delta}$ 且 $\delta>0$ 固定。p、q 可以在任意指定子盒中，也可只要求为素数且大于 U。证明不使用两侧 p、q 的平滑性。

### 9.1 两个固定线性形式的统一上界筛

令 $g=(a,c)$。若 $g\nmid n$ 则无解。否则令 $u=a/g,\ v=c/g,\ m=n/g$，则所有整解为 $p=p_0+v j,\ q=q_0-u j$，其中 $u p_0+v q_0=m$。从 $p,q>0$ 可把 j 限在一个长度至多 $H=n g/(ac)$ 的区间（为应用取包含它的长度 $H+2$ 的区间）。有 $n^\delta\ll H\le n$。若 $\ell\nmid 2uvm$，乘积的模 $\ell$ 零点恰有两个，因为第一次求得的两个根重合当且仅当 $\ell\mid m$。筛去所有 $\ell\le z=H^{1/100}$ 且 $\ell\nmid 2uvm$。真实 p、q 大于 U，而 $z<U$，它们全部留在筛中。

以下给出所需的统一 Selberg 界，特别允许斜率随 n 变化。对上述好素数组成的平方自由数 d，设 $g_0(d)=\prod_{\ell\mid d}2/\ell$、$h(d)=\prod_{\ell\mid d}2/(\ell-2)$。在 j 区间，模 d 的计数为 $(H+O(1))g_0(d)+O(2^{\omega(d)})$。给 d 截断到 $d\le z$，选 $\lambda_1=1$，以 $(\sum_{d\mid pq}\lambda_d)^2$ 上筛。主二次型是
$$
 \sum_{d,e}\lambda_d\lambda_e g_0([d,e])
 =\sum_{\ell\le z}\frac1{h(\ell)}
     \left(\sum_{\ell\mid d}\lambda_d g_0(d)\right)^2 .
$$
令内和为 $\mu(\ell)h(\ell)/G$，其中 $G=\sum_{\ell\le z}h(\ell)$，各和只走允许的平方自由数。倍数反演给 $\lambda_1=1$、$|\lambda_d|\le\prod_{\ell\mid d}(1-2/\ell)^{-1}\le3^{\omega(d)}$，主型等于 $1/G$。余项至多 $O((\sum_{d\le z}6^{\omega(d)})^2)=O(z^2(\log z)^{10})$。

证明 $G\gg(\log z)^2/(\log\log n)^{O(1)}$ 时，先将门限改为每个好素因子至多 $z^\rho$，其中 $\rho>0$ 足够小。乘积权的总量为 $\prod_{\ell\le z^\rho,\ \ell\nmid2uvm}(1-2/\ell)^{-1}$。按此乘积归一的概率测度，$\log d$ 的期望是 $2\sum_{\ell\le z^\rho,\ell\nmid2uvm}\log\ell/\ell\ll \rho\log z$。故至少一半重量仍满足 $d\le z$。素数 Mertens 乘积给全好素数乘积的不删项版本 $\gg(\log z)^2$。排除 $\ell\mid2uvm$ 至多损失 $(\log\log n)^{O(1)}$，因为 $uvm\le n^{O(1)}$，按 $\ell\le\log n$ 与更大分开即可。于是乘上两素数的对数权后，有
$$
 \sum_{\substack{p,q>U\\ap+cq=n\\p,q\ {\rm prime}}}\log p\,\log q
             \ll_\delta \frac{ng}{ac}(\log\log n)^{O(1)}.
$$
余项乘 $(\log n)^2$ 仍由右端吸收。这个上界适用于任意子盒或任意删去的素数对。[Green–Tao 的 Selberg 上界筛框架](https://arxiv.org/abs/math/0405581)

### 9.2 权重在倍数类上的稀疏性

取固定 $0<\eta_0<1/64$，$g\le n^{\eta_0}$。令 $X=A/g$，此处 $X\gg U^2$。第七轮的条件二阶矩给
$$
 \sum_{j\asymp X}|w_U(gj)|^2\ll X\tau(g)^6.
$$
为复核支撑，在 $gj$ 有素因子 $\ell\le\exp((\log n)^{\zeta_0})$ 时，用 $d,\ell d$ 配对。非零权迫使 $gj$ 有除数在 $(U/\ell,U]$。把该除数的素幂在 g 与 j 之间分配，得 $j$ 有一个除数在 $(U/(e\exp((\log n)^{\zeta_0})),U/e]$，其中 $e\mid g$。划成 $O((\log n)^{\zeta_0})$ 个二倍区间。其尺度下端至少 $n^{1/16-\eta_0-o(1)}$，上端 $O(U)\le\sqrt X$，故可统一用 Ford 的二倍区间上界，得 $O(X\tau(g)(\log n)^{\zeta_0-\delta_{\rm EFT}})$ 个。$gj$ 没有这类小素因子时，j 也没有，由一维上界筛计数为 $O(X(\log n)^{-\zeta_0})$。取 $\zeta_0=\delta_{\rm EFT}/4$，其中 $\delta_{\rm EFT}=1-(1+\log\log 2)/\log 2$。由 Cauchy–Schwarz，
$$
 \sum_{a\asymp A,\,g\mid a}|w_U(a)|
       \ll (A/g)\tau(g)^4(\log n)^{-\zeta_0/2}.
$$
c 侧相同。与第七轮的条件版本相比，此处允许 $g$ 多达一个小的固定幂次，因为仍有 $X\gg U^2$ 且所有 Ford 区间下端为正幂尺度。[Ford 的二倍区间定理](https://arxiv.org/abs/math/0607473) · [第七轮条件平方矩与支撑](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6661)

### 9.3 固定目标求和

对 $g=(a,c)\mid n$ 分组后，把两侧的人数放宽到所有 g 倍数。用 9.1 和 9.2，$g\le n^{\eta_0}$ 的全圆绝对权和至多
$$
 n(\log n)^{-\zeta_0}(\log\log n)^{O(1)}
       \sum_{g\mid n}\frac{\tau(g)^8}{g}.
$$
最后的因子也只有固定次 $\log\log n$，由 $\prod_{\ell\mid n}(1+O(1/\ell))$ 得出。大 g 部分直接以 $|w_U(a)w_U(c)|\le n^\varepsilon$ 及每侧倍数数目计数，有 $O_\varepsilon(n^{1-\eta_0+\varepsilon})$。可取 $\xi_0=\delta_{\rm EFT}/8$。故临界盒、满足第 5 节条件的盒，以及长第三带中 $AC\le n^{1-\delta}$ 的盒，在冻结次弧上的积分全都为 $o(n)$。长第三带尺度靠近 $AC=n$ 时，9.1 的 $(\log H)^{-2}$ 无法统一抵消两素数的对数权；这说明此方法在哪里失去节省。
