# Farey 阶数平均与交叠倒数谱的八分之一次截断

作者 / Author **z1074797591-spec**。研究笔记 / Research note。适用范围、输入、未闭合处及与前文关系见正文和索引。

2026-12-02。固定原 B23 的目标 $n$、两带权重与锐乘积截断。记 $F(x)=S_{2,n}(x)S_{3,n}(x)e(-nx)=\sum_{|m|\le n}C_n(n+m)e(mx)$。沿用冻结宽弧半径参数 $\delta=W/n$ 和 $Q=\lfloor1/\delta\rfloor\asymp n^{2/3}/(\log n)^2$。令 $A_{\le L}(u)$ 为 $q\le L$、半径 $u/q$ 的圆周既约弧并，取
$$
 L=\lfloor n^{2/3-1/48}\rfloor,\quad
 D=\lfloor Qn^{-1/96}\rfloor,\quad
 M=\lfloor n^{9/16-1/96}\rfloor,\quad H=\lfloor n^{1/4}\rfloor.
$$
因此 $M\ll L<D<Q$，各尺度间有固定幂次余量。目标是保持原深弧积分 $J_{\rm deep}=\int_{A_{\le L}(\delta)^c}F$，把交叠倒数权的 Fourier 频率 $h$ 截在 $H$。这与目标偏移 $m$ 的近频删项是不同的估计。[原整片深弧归约](2026-12-02-Type-II-Farey交叠与固定目标除数切换.md) · [已验收 Farey 覆盖](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/FareyComplementQuadrature.lean)

## 1. 阶数平均的边界误差

当 $s\asymp Q$、$(b,s)=1$ 时，逐点有
$$
 |S_{2,n}(b/s)|\ll_\varepsilon n^{13/16+\varepsilon},\qquad
 |S_{3,n}(b/s)|\ll_\varepsilon n^{35/48+\varepsilon}.\tag{1}
$$
两式允许再加乘积上端点 $z\le n$。右高步长权也适用。为证此事，将除数变量分为长度尺度 $A$ 的二分盒，再展开 $w_U(a)=-\sum_{d\mid a,\ d\le U}\mu(d)$。固定余因子 $v\le n/A$，令 $a=dj$。盒和乘积条件给 $j$ 的一个区间。右高步长条件只对固定 $d$ 添加对 $v$ 的限制。对各 $d$ 作几何和，再按 $s/(s,d)$ 分块 $v$，预算为 $n^\varepsilon[U(n/A+s)+Un/s+A]$。这里 $(s,d)\le d$，且每个完整块的几何和上界为 $O(A/d+(s/(s,d))\log(2s))$。第二带用 $n^{1/4}\ll A\ll n^{1/3}$，第三带用 $n^{1/3}\ll A\ll n^{2/3}$。这证明 (1)。对长度 $O(Q^{-2})$ 的额外偏移，用乘积前缀作 Abel 求和，费用 $1+O(n/Q^2)=O(1)$。

现令 $j\in[Q-M,Q+M]$ 为整数，$u_j=1/j$。归一化半径在 $\delta$ 与 $u_j$ 之间，其跨度至多 $\Delta\ll M/Q^2$。对 $q\le L$、$(a,q)=1$ 和其中任一正归一化半径 $u$，从同余类 $as\equiv-1\pmod q$ 选取距 $1/u$ 至多 $q$ 的 $s$。则 $s\asymp Q$，$b=(as+1)/q$ 为整数且 $(b,s)=1$，并有 $|a/q+u/q-b/s|\ll Q^{-2}$。负侧用 $as\equiv1\pmod q$ 和行列式 $-1$。$q=1$ 时同余条件为空。由 (1)，这些边界点上的 $|F|\ll_\varepsilon n^{37/24+\varepsilon}$。

对分母盒 $q\asymp R\le L$，用同一 $u$ 参数积分，Jacobian 为 $1/q$。同号边界点 $a/q\pm u/q$ 的圆周间距是 $\gg R^{-2}$，因为相对于既约中心的偏移至多 $O(1/(QR))$，且 $R=o(Q)$。一方面用上一段逐点界，另一方面分别对两带用加性大筛并作 Cauchy–Schwarz，得到盒内边界改变量的绝对积分至多
$$
 O_\varepsilon\left(\Delta n^\varepsilon
 \min\{R n^{37/24},\ n(n/R+R)\}\right).
$$
当 $R\le\sqrt n$，取两项的几何平均给 $O(\Delta n^{85/48+\varepsilon})$。当 $R>\sqrt n$，第二项更小，因为 $R\le L$。故一致有
$$
 \int_{A_{\le L}(u_j)^c}F=J_{\rm deep}+O_\varepsilon(n^{1-1/96+\varepsilon}).\tag{2}
$$
这里 $\Delta n^{85/48}\ll_\varepsilon M n^{7/16+\varepsilon}$。式 (2) 用的是原固定目标的实际多项式。[加性大筛原文](https://doi.org/10.1112/S0025579300004708)

## 2. 完整的阶数平均权

取固定非负光滑函数 $\psi$，支撑于 $(-1,1)$ 且积分正。令 $p(x)=\psi((x-Q)/M)/\sum_{j\in\mathbb Z}\psi((j-Q)/M)$，在整数上令 $p_j=p(j)$。取固定光滑非减函数 $g_0$，值在 $[0,1]$，在 $t\le1$ 为零，在 $t\ge2$ 为一。设 $g(s)=g_0(s/D)$。

对每个 $j$，$u_j=1/j$ 以 Farey 阶数 $j$ 覆盖圆周。复用前篇式 (1)–(2)，用 $g(q)g(s)$ 保留相邻交叠，误差由较小分母至 $2D$ 的同一大筛界支付。按左中心求积，得到
$$
 \int_{A_{\le L}(u_j)^c}F
 =\sum_{L<q\le j}\frac{2}{jq}P_q
 -\sum_{q\le j}\sum_{\substack{j-q<s\le j\\(q,s)=1}}
  g(q)g(s)\frac{q+s-j}{jqs} F(-\bar s/q)
 +O_\varepsilon(n^{1-2/96+\varepsilon}),\tag{3}
$$
其中 $P_q=\sum_{a\bmod q}^*F(a/q)$。误差一致于 $j\in[Q-M,Q+M]$。将 (3) 以 $p_j$ 平均。对整数 $s\ge1$ 定义
$$
 B_q(s)=\frac{g(q)g(s)}s\sum_{k=0}^{q-1}\left(1-\frac{k}{q}\right)
 \frac{p_{s+k}}{s+k}\,\mathbf1_{s+k\ge q},\tag{4}
$$
其他 $s$ 取零。这里 $k=j-s$；求和有效支撑只用 $s+k\asymp Q$。将 $B_q$ 按模 $q$ 周期化为 $b_q$，其系数为
$$
 \widehat b_q(h)=\frac1q\sum_{s\in\mathbb Z}B_q(s)e(-hs/q).
$$
因此平均后的倒数和为 $\sum_q\sum_{r\bmod q}^* b_q(r)F(-\bar r/q)$。当 $q>D$ 时，$0\le B_q(s)\ll Q^{-2}$。周期化后仍有 $0\le b_q(r)\ll Q^{-2}$，因为对每个给定的 $j$，$j-q<s\le j$ 恰含每个剩余类一次，且原交叠长度逐项 $O(Q^{-2})$。$q\le D$ 时权为零。

## 3. 小于阶数窗口的分母与窗口内的分母

对 $D<q\le Q-M$，式 (4) 的指标恒为一于 $p$ 的支撑上。将 $p$ 和 $g$ 作实变量延拓。每一项对 $s$ 求 $A$ 次导，得 $O_A(Q^{-2}M^{-1-A})$。确切地说，$s\ge D$、$j=s+k\asymp Q$、$q-k\le\min(q,s)$ 且 $\max(q,s)\gg Q$，故无导数的分母部分至多 $O(Q^{-2})$。每次对它或 $g$ 求导至多多出 $O_A(D^{-1})$，每次对 $p$ 求导花 $M^{-1}$，而 $M=o(D)$。任意 $s$ 至多出现 $O(M)$ 个 $k$，有效 $s$ 区间长度 $O(q+M)=O(q)$。用有限差分表示为导数积分，再在 Fourier 和中作 $A$ 次分部求和，得到
$$
 |\widehat b_q(h)|\ll_A Q^{-2}\left(\frac{q}{M|h|}\right)^A,
 \qquad 1\le |h|\le q/2.\tag{5}
$$

对 $Q-M<q\le Q+M$，指标 $s+k\ge q$ 需要显式保留。设 $v(s)=g(s)/s$（$s\le0$ 取零），$u(s)=p_s\mathbf1_{s\ge q}/s$（仅在支撑内取分式），$z(s)=\sum_{k=0}^{q-1}(1-k/q)u(s+k)$。定义 $\nabla f(s)=f(s+1)-f(s)$。滑动斜权满足
$$
\begin{split}
 \nabla z(s)&=-u(s)+q^{-1}\sum_{k=1}^q u(s+k),\\
 \nabla^2 z(s)&=-\nabla u(s)+q^{-1}\{u(s+q+1)-u(s+1)\}.\tag{6}
\end{split}
$$
有 $\sum |u|\ll Q^{-1}$、$\sum |\nabla u|\ll (MQ)^{-1}$，后者包括截断端点跳变。$u(s+q+1)$ 的支撑在 $|s|\le2M+1$，在此 $v$ 与它的一、二阶差分均为零。$u(s+1)$ 及 $\nabla u(s)$ 的支撑则在 $s\asymp Q$，故乘 $v$ 或其固定平移付 $O(1/Q)$。因此 $v\nabla^2 z$ 对 $s$ 的绝对和 $\ll(MQ^2)^{-1}$。

在 $v$ 的差分有支撑处，$s\ge D-O(1)$，$|\nabla^a v(s)|\ll_a s^{-1-a}$。由 (6) 第一行，$|\nabla z|\le |u|+O(Q^{-2})$，故 $\nabla v$ 乘 $\nabla z$ 的绝对和 $\ll Q^{-3}+Q^{-2}/D$。另因 $s+k\ge q$，有 $q-k\le s$，故 $|z(s)|\ll s/Q^2$，从而 $z\nabla^2 v$ 的绝对和也为 $O(Q^{-2}/D)$。上述界均允许固定一两格平移，对 $B_q=g(q)vz$ 用离散乘积法则即得 $\sum_s |\nabla^2 B_q(s)|\ll(MQ^2)^{-1}$。于是
$$
 |\widehat b_q(h)|\ll\frac{1}{MQh^2},
 \qquad 1\le |h|\le q/2.\tag{7}
$$

## 4. 原固定目标的四分之一次谱归约

对第一组模数，由 (5)，$H$ 以外的 Fourier 系数绝对和逐 $q$ 为 $O_A(Q^{-2}H(Q/(MH))^A)$。用加性大筛得 $\sum_{q\le Q+M}\sum_a^*|F(a/q)|\ll_\varepsilon Q^2n^{1+\varepsilon}$。因为 $Q/(MH)\ll n^{-13/96}$，取足够大的固定 $A$ 可使该组高频误差为 $O(n^{1-1/96})$。

第二组有 $O(M)$ 个模数。由 (7) 与有限 Parseval，所有 $|h|>H$ 频率重构出的权在 $q,r$ 上的平方和至多 $O((MQH^3)^{-1})$。对单位 $r$，$-\bar r$ 遍历既约分子。用 (1) 的左侧逐点界和原右带的加性大筛，$F(-\bar r/q)$ 的 $\ell^2$ 范数为 $O_\varepsilon(Q n^{21/16+\varepsilon})$。于是这组的整个高频误差为
$$
 O_\varepsilon\left(n^{21/16+\varepsilon}\sqrt{Q/M}\,H^{-3/2}\right)
 =O_\varepsilon(n^{1-1/192+\varepsilon}).\tag{8}
$$

合并 (2)–(8)，定义 $\alpha_q=(2/q)\sum_{j\ge q}p_j/j-\widehat b_q(0)$（只在 $q>L$ 使用）。此权非负且 $\alpha_q\ll1/(Qq)$，因为对每个 $j\ge q$，原交叠长度在 $0$ 到 $1/(jq)$ 之间。于是对任意固定目标 $n$ 有无条件式
$$
 J_{\rm deep}=
 \sum_{L<q\le Q+M}\alpha_q P_q
 -\sum_{D<q\le Q+M}\sum_{0<|h|\le H}\widehat b_q(h)
 \sum_{|m|\le n} C_n(n+m) S(h,-m;q)
 +O_\varepsilon(n^{1-1/192+\varepsilon}),\tag{9}
$$
其中 $S(h,-m;q)=\sum_{r\bmod q}^* e((hr-m\bar r)/q)$。对 $m=0$，可用 $S(h,0;q)=c_q(h)$ 独立结算。的确每个单阶数的 $b_q$ 值域 $O(Q^{-2})$，循环总变差同阶（$g(s)$ 可取单调，乘单调的原长度），故平均后系数仍为 $O(Q^{-2}/(1+|h|))$。乘 $C_n(n)$ 后，以 $\sum_{1\le h\le q/2}|c_q(h)|/h\ll_\varepsilon n^\varepsilon$ 给全体模数误差 $O_\varepsilon(n^{1/3+\varepsilon})$。完整分子和仍能应用前篇的截断反演和偏移除数切换。

式 (9) 将保留的非零倒数谱全部推入 $4\pi\sqrt{|hm|}/q\ll_\varepsilon n^{-1/32+\varepsilon}$ 的 Bessel 参数范围。该条件可供 Kuznetsov 方向使用。阶数平均权仍有 $e(-hs/q)$ 相位及 $j\ge q$ 的端点效应，因此小参数本身不足以给出带原卷积权的有符号界。原冻结问题仍需联合结算 (9) 中的低频倒数谱、完整分子和及零频。原积分和深弧积分之差仍是原立方根肩部项，完整两带可沿用前篇中标明的 $7/8$ 输入，式 (9) 无需该输入。[Kuznetsov 的平滑模数形式及谱大筛](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.70291)

## 5. 保持两个矩，进一步去掉阶数窗口内的谱尾

下面对式 (4) 给出较强的替代。对 $D<q\le Q-M$ 保持 $B_q$。对 $Q-M<q\le Q+M$，仍记 $u(s)=p_s\mathbf1_{s\ge q}/s$。取两个非负光滑函数 $p_-,p_+$，以 $Q-M$、$Q+M$ 为中心各作半宽 $M/4$ 的偶函数缩放，分别按离散质量一归一化。它们的离散一阶矩恰为各自中心。存在非负系数 $a_q,b_q'$，使 $\widetilde u_q=a_qp_-+b_q'p_+$ 与 $u$ 有同一离散零阶矩和一阶矩。这由 $u$ 的支撑在 $[Q-M,Q+M]$ 及其非负性得出。若总质量为零，两系数取零。另有 $a_q+b_q'\ll Q^{-1}$。用 $\widetilde u_q$ 替换式 (4) 滑动斜权中的 $u$，记所得为 $\widetilde B_q(s)$，周期化后为 $\widetilde b_q$。

**改变量只在 $|s-q|\le3M$ 出现。** 只需考虑 $s>D$。若 $s<Q-2M$，则区间 $[s,s+q-1]$ 含有 $u,\widetilde u_q$ 的全部支撑，因为 $D\gg M$ 且 $q>Q-M$。滑动权 $1-(j-s)/q$ 对 $j$ 是一次多项式，所以两个矩相同使改变量恰为零。若 $s>Q+2M$，两种权都为零。剩余位置上 $s\asymp q\asymp Q$，改变量逐点 $O(Q^{-2})$。

**在倒数中心上支付改变量。** 写 $s=q+t$，$0<|t|\le3M$，$(q,t)=1$。$t=0$ 的类因 $q>1$ 而不在单位和中。令 $0\le a<q$ 满足 $at\equiv-1\pmod q$，$b=(at+1)/q$。则
$$
 \frac aq=\frac bt-\frac1{qt},\qquad bq\equiv1\pmod {|t|},\qquad (b,|t|)=1.
$$
对 $|t|\asymp T$ 分正负两组。固定既约圆周中心 $b/t$ 确定 $|t|$，再由同余式知可选的 $q$ 至多 $O(1+M/T)$ 个。每个中心的样点偏移为 $O(1/(QT))$，故从各类任选一点仍有 $\gg T^{-2}$ 的间距。取使 $|F|$ 最大的点并用加性大筛，盒内预算为 $O_\varepsilon((1+M/T)(n+T^2)n^{1+\varepsilon})$。另一方面，直接计数有 $O(MT)$ 对 $(q,t)$，由 (1) 可给 $O_\varepsilon(MT n^{37/24+\varepsilon})$。当 $T\le\sqrt n$，两界取小并用几何平均，得 $O_\varepsilon(Mn^{85/48+\varepsilon})$。当 $\sqrt n<T\ll M$，大筛单独给同一界。乘改变量 $O(Q^{-2})$ 并对盒求和，原整片深弧归约的附加误差至多
$$
 O_\varepsilon(M n^{85/48+\varepsilon}/Q^2)=O_\varepsilon(n^{1-1/96+\varepsilon}).\tag{10}
$$

**所有模数具有任意阶衰减。** 对阶数窗口内的 $q$，实变量延拓的 $\widetilde u_q$ 满足 $|\widetilde u_q^{(A)}|\ll_A (Q M^{A+1})^{-1}$。在 $\widetilde B_q(s)$ 中有 $s\ge D$ 和 $s+k=Q+O(M)$，故 $q-k\le s+O(M)\ll s$。因此每一项的 $A$ 阶导至多 $O_A(Q^{-2}M^{-1-A})$。逐 $s$ 只需 $O(M)$ 个 $k$，有效 $s$ 区间长 $O(q)$。与式 (5) 合并得全部 $q$ 上的
$$
 \left|\widehat{\widetilde b}_q(h)\right|\ll_A Q^{-2}\left(\frac{q}{M|h|}\right)^A,
 \qquad 1\le |h|\le q/2.\tag{11}
$$
取 $H_1=\lfloor n^{1/8}\rfloor$，则 $Q/(M H_1)\ll n^{-1/96}$。如第 4 节所用，逐模 Fourier 尾绝对和乘 $\sum_{q,a}^*|F(a/q)|\ll_\varepsilon Q^2n^{1+\varepsilon}$ 可给任意所需幂次节省，只要取足够大的固定 $A$。令
$$
 \widetilde\alpha_q=\frac2q\sum_{j\ge q}\frac{p_j}{j}-\widehat{\widetilde b}_q(0),\qquad q>L.
$$
由权的支撑和大小，$|\widetilde\alpha_q|\ll1/(Qq)$，仍适用前篇的截断反演。倒数谱的 $m=0$ 项也可沿用第 4 节。改变权后，原 $h\ne0$ 分量的 $m=0$ 贡献之差可先对所有 $h$ 求和再去掉 $h=0$。改变权的模数有 $O(M)$ 个，每个模数的改变量绝对和 $O(M/Q^2)$。乘原 $|C_n(n)|\ll_\varepsilon n^{1+\varepsilon}$ 后为 $O_\varepsilon(n^{37/48+\varepsilon})$。式 (11) 的谱尾也可对常数多项式独立结算。因此得到比较强的无条件形式
$$
 J_{\rm deep}=
 \sum_{L<q\le Q+M}\widetilde\alpha_q P_q
 -\sum_{D<q\le Q+M}\sum_{0<|h|\le H_1}\widehat{\widetilde b}_q(h)
 \sum_{0<|m|\le n}C_n(n+m)S(h,-m;q)
 +O_\varepsilon(n^{1-1/96+\varepsilon}).\tag{12}
$$
保留的非零倒数谱现在满足 $4\pi\sqrt{|hm|}/q\ll_\varepsilon n^{-3/32+\varepsilon}$，并在全部模数上使用同一种 Fourier 尾衰减。但 (12) 中的带真权低频谱以及原全圆系数仍需估计。

将 $M$ 改为 $\lfloor n^{9/16-\kappa}\rfloor$，$0<\kappa<1/48$，并取 $H_1=\lfloor n^{5/48+\kappa+\eta}\rfloor$，其中 $\eta>0$ 固定且 $5/48+\kappa+\eta<1/4$，同一证明给误差 $O_\varepsilon(n^{1-\kappa+\varepsilon})$。式 (2)、(10) 的边界预算均为 $O_\varepsilon(Mn^{7/16+\varepsilon})$，式 (11) 的尾误差由 $Q/(M H_1)\ll n^{-\eta}$ 支付。

## 现有谱界的尺度检验

为检验仅靠小 Bessel 参数是否足够，可先取简化的平权模型 $h=1$、$Q<q\le2Q$、$N\le m<2N$。Blomer–Risager–Shparlinski 的 Theorem 1.3 给 $\sum_q S(m,1;q)$ 在 $m$ 上的第二矩 $\ll_\varepsilon n^\varepsilon(NQ^2+N^{1/3}Q^{7/3})$，其中从 $q\le2Q$ 与 $q\le Q$ 的两个前缀相减。以 $Q^{-2}$ 归一化并对真 $C_n(n+m)$ 用 Cauchy–Schwarz，此法给
$$
 O_\varepsilon\left(n^{1+\varepsilon}(N/Q+N^{2/3}Q^{-5/6})\right).
$$
当 $N\asymp n$，首项为 $n^{4/3+o(1)}$ 量级。这个代入只检验上述上界的能力。继续推进需要利用真卷积权在谱侧的有符号结构，或把 (12) 的两项一起估计。[Blomer–Risager–Shparlinski，Theorem 1.3](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.70291)

## 有限核验

式 (6) 的两条差分恒等式和式 (10) 所用的一次权重矩恒等式通过锁定版 Lean 4.36.0、仓库静态守卫和公理审计。三条定理只使用 `propext`、`Classical.choice`、`Quot.sound`，社区依赖闭包为空。另以精确有理数核对 4,347 组差分、34,906 个平均后的剩余类权、4,344 个弧边界逼近，以及 218 个保持双矩的阶数行、15,442 个支撑位置和 4,522 个倒数边界点。解析阶数平均、加性大筛界和 (12) 仍为书面证明。[Lean 核验](Type2FareyRampDifference.lean)
