# 冻结 B23 的 Farey 交叠与固定目标除数切换

作者 / Author **z1074797591-spec**。研究笔记 / Research note。适用范围、输入、未闭合处及与前文关系见正文和索引。

2026-12-02。这里给出覆盖整个深次弧的逐点归约。保留冻结的两带权重、目标相位和锐乘积端点。[原冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [已验收短步长](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3-short-step)

## 1. 覆盖、交叠与绝对删项

记 $F(x)=S_{2,n}(x)S_{3,n}(x)e(-nx)=\sum_{|m|\le n} C_n(n+m)e(mx)$，$e(x)=\exp(2\pi i x)$。令 $B=\lfloor n^{1/3}\rfloor$，$W=256B(\lfloor\log_2(n+2)\rfloor)^2$，$\delta=W/n$，$Q=\lfloor1/\delta\rfloor$。在圆周上，$A(a/q)$ 为中心 $a/q$、半径 $\delta/q$ 的弧，$a/q$ 取既约代表。$A_{\le J}$ 为分母至 $J$ 的这些弧的并。冻结宽弧正是 $A_{\le B}$，端点 $0/1$ 和 $1/1$ 在区间两端各取半弧。固定 $0<\gamma<1/24$、$0<\theta<\gamma$，取
$$
L=\lfloor n^{2/3-\gamma}\rfloor,
\qquad D=\lfloor Qn^{-\theta}\rfloor.
$$
对充分大的 $n$，$B<L<D<Q$。令 $J(n)=\int_{A_{\le L}\setminus A_{\le B}}F$，则冻结积分为 $I(n)=J(n)+\int_{A_{\le L}^c}F$。

由 $\delta(Q+1)>1$，$A_{\le Q}$ 覆盖圆周。采用社区已验收的 `FareyComplementQuadrature` 的覆盖与相邻分数结构。若两个不同中心在弧内部相交，则它们的行列式绝对值严格小于 $\delta(q+q')\le2$，所以等于 1，且 $q+q'>Q$。在两中心之间的任何分数的分母都是 $q,q'$ 的正整数线性组合，故两个中心必相邻。三重交叠因而只有零测集。又因为 $\delta|q-q'|<1$，相邻弧的半径之差小于中心间距。相邻弧交叠长度为
$$
\ell(q,q')=\frac{\delta(q+q')-1}{qq'}\le\frac{\delta}{\max(q,q')}\ll Q^{-2}.
$$
每个中心至多有左右两个交叠。将覆盖恒等式减去 $A_{\le L}$ 的同一恒等式，精确得到所有 $q>L$ 的弧积分减去至少一侧分母 $>L$ 的相邻交叠积分。[受信索引](https://www.goldbach.tech/verified-imports.json) · [Farey 源码](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/FareyComplementQuadrature.lean)

**删除小侧分母 $\le D$ 的全部交叠。** 按较小分母 $S<q\le2S$ 二分，分开左、右两类。每个交叠中的取样点距小分母中心至多 $\delta/q$。不同小分母中心的圆周间距至少 $1/(4S^2)$，而 $S\le D=o(Q)$，所以任意选取的点仍有 $\gg S^{-2}$ 间距。$q=1$ 时两端按各自方向计。令 $V_i$ 为两带的系数 $\ell^2$ 范数；原系数逐项 $O_\varepsilon(n^\varepsilon)$ 给 $V_2V_3\ll_\varepsilon n^{1+\varepsilon}$，右高步长权也满足此界。在每个交叠选择使 $|F|$ 最大的点，用两次加性大筛与 Cauchy–Schwarz，得到该盒交叠绝对积分 $\ll (n+S^2)V_2V_3/Q^2$。求和得
$$
\ll_\varepsilon n^{1+\varepsilon}\frac{n+D^2}{Q^2}
\ll_\varepsilon n^{1-2\theta+\varepsilon}.
\tag{1}
$$
此步也控制被 $A_{\le L}$ 截到的高分母弧片段，覆盖交叠的最高分母端，不要求不同整盒的弧互不交。[Montgomery–Vaughan 加性大筛](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf)

## 2. 整个深次弧的中心求积

令 $P_q=\sum_{(a,q)=1}F(a/q)$，$a$ 按模 $q$ 取一次。整弧的对称区间消去 Taylor 一阶项。对 $q\asymp R$ 及任何公共平移 $u$，加性大筛给
$$
 \sum_{q\asymp R}\sum_a^*|F^{(j)}(a/q+u)|
 \ll_j n^j(n+R^2)V_2V_3,\qquad j=1,2.
$$
这是对乘积法则的每项分别用 Cauchy–Schwarz。将二阶余项按公共平移积分，$R$ 盒替换为中心求和的误差为 $O((\delta/R)^3n^2(n+R^2)V_2V_3)$，包括截短的末盒。因 $R\ge L/2\gg\sqrt n$，所有盒合计 $O_\varepsilon(n^{1/3+\gamma+\varepsilon})$。

在 $q,q'>D$ 的交叠上采用左中心 $a/q$，其中 $a\equiv-\overline{q'}\pmod q$。相对于该中心，交叠在 $[0,\delta/q]$ 内，长至多 $O(Q^{-2})$。一阶余项用公共平移和 $j=1$ 的界，至多 $O(Q^{-2}(\delta/D)n(n+Q^2)V_2V_3)=O_\varepsilon(n^{2/3+\theta+\varepsilon})$。这里每个左中心只出现一次，两个交叠端点可依赖分母。由 (1) 得
$$
\begin{split}
 I(n)-J(n)={}&2\delta\sum_{L<q\le Q}\frac{P_q}{q}\\
 &-\sum_{D<q\le Q}\ \sum_{\substack{\max(D,Q-q)<q'\le Q\\(q,q')=1}}
 \ell(q,q')F(-\overline{q'}/q)
 + O_\varepsilon(n^{1-2\theta+\varepsilon}).
\end{split}
\tag{2}
$$
式 (1)–(2) 无条件，也适用于右高步长权，此时 $J(n)$ 同取高步长权。对于**完整**两带，先前式 (10)、(15) 的证明允许将公共规一化半径选为固定的 $W/n$。式 (10) 的每个分母用与分子无关的偏移截断，$n|\beta|\le W/B\ll (\log n)^2$。中段同样用原加性大筛。因此使用该文的 Dirichlet $7/8$ 输入时，$J(n)\ll_{\gamma,\varepsilon} n^{1-\min(\gamma,1/4096)+\varepsilon}$。式 (2) 本身把 $J(n)$ 保留为精确项。[先前逐点删弧证明，式 (10) 与 (15)](https://github.com/z1074797591-spec/goldbach-proofs/blob/041eaf76ae774083bce1576aab7359b67fb4f191/research/notes/type2-b23-resumed/short-windows-and-high-step-resonance.md)

## 3. 交叠的完整有限谱

对 $q>D$，在连续的 $q$ 个整数 $Q-q<r\le Q$ 上置 $b_q(r)=\ell(q,r)\mathbf 1_{r>D}$，再按模 $q$ 延拓。令 $\widehat b_q(h)=q^{-1}\sum_r b_q(r)e(-hr/q)$。因 $\delta q\le1$，$\ell(q,r)=\delta/q+(\delta-1/q)/r$ 在该区间单调递增，且 $0\le b_q(r)\ll Q^{-2}$。切掉 $r\le D$ 仍单调。循环分部求和给 $|\widehat b_q(h)|\ll Q^{-2}/(1+|h|)$，$h$ 取居中模代表。

交叠中心和的 $h=0$ 部分是 $\widehat b_q(0)P_q$。其余精确为
$$
\sum_{q>D}\sum_{h\ne0\, (\bmod q)}\widehat b_q(h)
 \sum_{|m|\le n} C_n(n+m)
 \sum_{r\bmod q}^{*}e((hr-m\bar r)/q).
$$
当 $m=0$，最内层为 $c_q(h)$。由 $|c_q(h)|\le\sum_{d\mid(q,h)}d$，$\sum_{1\le h\le q/2}|c_q(h)|/h\ll \tau(q)\log(2q)$。故这一部分对 $h\ne0$ 的总贡献为 $O_\varepsilon(n^{1+\varepsilon}/Q)=O_\varepsilon(n^{1/3+\varepsilon})$。写
$$
\alpha_q=2\delta/q-\mathbf 1_{q>D}\widehat b_q(0),\qquad
\delta/q\le\alpha_q\le 2\delta/q,
$$
其中下界来自 $0\le b_q\le\delta/q$。于是 (2) 精确归约到加权完整分子和 $\sum_{q>L}\alpha_q P_q$，减去上式中 $h\ne0$、$m\ne0$ 的有符号和，另有同阶误差。前一项保留全圆系数的零频。

## 4. 完整分子和的除数切换

此步适用于任意 $|\alpha_q|\le 2\delta/q$。在 $R<q\le2R$ 的盒中令 $S=\lfloor n^{1/2}\rfloor$、$H_R=\lfloor Rn^{-\theta}\rfloor$，末盒仍限 $q\le Q$。对 $q>S$，有限 Möbius 反演给
$$
P_q=\sum_{d\mid q}\mu(q/d)\sum_{\substack{s\mid d\\s>S}}P_s,
\qquad
\sum_{\substack{s\mid d\\s>S}}P_s=
 d\sum_{h\in\mathbb Z} C_n(n+dh)-\sum_{\substack{s\mid d\\s\le S}}P_s.
\tag{3}
$$
第一式中每个 $P_s$ 的系数为 $\sum_{s\mid d\mid q}\mu(q/d)=\mathbf1_{s=q}$。第二式按既约分母分解完整 $d$ 点和，再用加性正交。两式保留 $h=0$。

可在第一式中完整删去 $d\le H_R$。对固定 $d$，$\sum_{R<dr\le2R}|\alpha_{dr}|\ll\delta/d$。再对 $d$ 求和，每个 $S<s\le H_R$ 的贡献权 $\ll\delta \log(2R)/s$。按 $s$ 二分及用加性大筛，所有小 $d$ 的预算为
$$
\ll_\varepsilon \delta n^{1+\varepsilon}(n/S+H_R)
\ll_\varepsilon n^{1-\theta+\varepsilon},
\tag{4}
$$
因为 $R\le Q\le1/\delta$、$\delta\asymp n^{-2/3}(\log n)^2$。此处先作低分母投影再估计，避免小 $s$ 的 $n/s$ 项。

剩余只需 $q=dr$、$d>H_R$、$r\le2R/H_R=O(n^\theta)$。把 (3) 的第二式代回，非零偏移写作 $m=dh$，$|h|\le n/H_R\ll n^{1/3+\gamma+\theta}$。固定 $r,h$ 时，$k=n+dh$ 按模 $|h|$ 取 $n$ 的剩余类，且 $k$ 在 $d\in(R/r,\min(2R,Q)/r]\cap(H_R,\infty)$ 的锐区间内。权为 $d\mu(r)\alpha_{dr}$。同时保留 $d C_n(n)$ 及低分母校正 $-\sum_{s\mid d,s\le S}P_s$。这完成向较短模数的切换，在同一固定 $n$ 使用原两带真权。切换后的同余和、零频、低分母校正及式 (2) 的非零倒数谱仍需联合估计。已有短目标窗的二阶矩没有给出这种逐点估计。

## 5. 整个深次弧上越过 $n^{2/3}$ 的非零近频

令 $K_L(m)=\int_{A_{\le L}^c}e(mx)\,dx$。因 $2\delta L=o(1)$，$A_{\le L}$ 中的既约弧两两不交（端点在圆周上合并）。$m\ne0$ 时全圆积分为零，故
$$
 K_L(m)=-\sum_{q\le L}c_q(m)\int_{-\delta/q}^{\delta/q}e(m\beta)\,d\beta,
 \qquad |K_L(m)|\ll\delta\,\tau(|m|)\log(2L).
$$
后一界使用 $|c_q(m)|\le\sum_{d\mid(q,m)}d$，再作每个 $d\mid m$ 的倍数调和和。

先前短窗证明的式 (2)–(7) 可对固定的 $S_{2,n},S_{3,n}$ 及全圆掩膜直接使用。其局部第二带能量估计只用固定系数，取样区间的位置可由公共调制平移。因此对 $n^{1/2}\le H\le n$，将目标窗分成长度与 $n^{4/9+1/100}$ 可比的小窗（尾段用一个完整小窗覆盖）后有
$$
 \sum_{|m|\le H}|C_n(n+m)|^2\ll_A H n^2(\log n)^{-A}\quad(A>0).
$$
采用该文第 4 节的 Dirichlet $7/8$ 输入，可将右边改为 $O(Hn^{2-c_0})$，其中 $c_0>0$ 为固定常数，可缩小至 $c_0\le1/12$。两种均方估计也适用于右高步长系数。

为在无条件版保留全部对数节省，需要对 $\tau(m)$ 取均方而非逐点亚幂上界。由 $\tau(m)^2\le\tau_4(m)$ 及调和和，$\sum_{1\le m\le H}\tau(m)^2\ll H\log^3(2H)$。Cauchy–Schwarz 遂给任意 $K>0$ 的无条件界
$$
 \sum_{0<|m|\le H}|C_n(n+m)K_L(m)|\ll_K W H(\log n)^{-K}.
 \tag{5}
$$
有 $7/8$ 输入时，右端可取 $O(W H n^{-c_0/2}(\log n)^{5/2})$。所以在**整个**深弧余集，可以对任意固定 $A$ 删除 $H=n^{2/3}(\log n)^A$ 内的全部非零近频，误差有任意对数节省。有上述无零半平面时可取 $H=n^{2/3+c_0/4}$ 并获得幂次节省。这是对真实卷积系数及整个掩膜的估计。零频仍为弧测度乘原全圆系数。与式 (2)–(4) 合用时可以先对整个掩膜结算近频，完整分子和与倒数交叠谱不必分别支付同一近频。[固定多项式使用的短窗估计](https://github.com/z1074797591-spec/goldbach-proofs/blob/041eaf76ae774083bce1576aab7359b67fb4f191/research/notes/type2-b23-resumed/short-windows-and-high-step-resonance.md)

## 6. 用真实左权删去倒数谱的高频尾

在 $D<q\le Q$ 的每个既约中心，真实左带满足
$$
 |S_{2,n}(a/q)|\ll_\varepsilon n^{13/16+\varepsilon}.
 \tag{6}
$$
把左除数切成 $a_0\asymp A$ 的盒，$n^{1/4}\ll A\ll n^{1/3}$，固定余因子 $v\le P\asymp n/A$。写 $w_U(a_0)=-\sum_{d\mid a_0,d\le U}\mu(d)$，其中 $U=\lfloor n^{1/16}\rfloor$。对每个 $d$ 令 $a_0=dj$，锐条件 $a_0v\le n$ 使 $j$ 仍取一个区间。其几何和模长 $\ll\min(A/d,\|adv/q\|^{-1})$。对 $v$ 以 $q_0=q/(q,d)$ 分块，各完整块在约分后给 $O(A/d+q_0\log(2q_0))$。因此固定 $d$ 的全部预算（另乘 $\log n$ 支付 $\Lambda$）为
$$
 O\big((P+q_0)\log(2q_0)+(P/q_0+1)A/d\big).
$$
其中 $(P/q_0)A/d\ll n/q$，因为 $(q,d)\le d$。对 $d$ 及所有盒求和，$UP\ll n^{13/16}$、$UQ\ll n^{35/48}$，而 $Un/q\ll n^{13/16}$ 来自 $q>D\gg n^{1/4}$。得到 (6) 时，乘积边界保持为锐截断，所用输入是几何和与 $\Lambda$ 的平凡上界。

令 $b_{q,>H}$ 的有限 Fourier 系数保留 $|h|>H$，其余为零。Parseval 与第 3 节的衰减给
$$
 \sum_{D<q\le Q}\sum_{r\bmod q}|b_{q,>H}(r)|^2
 \ll\sum_{q\le Q} qQ^{-4}\sum_{j>H}j^{-2}\ll Q^{-2}/H\qquad(H\ge1).
$$
对单位 $r$，$-\bar r$ 遍历所有约分分子。用 (6)、右带加性大筛和 Cauchy–Schwarz，得到整个交叠倒数高频的逐点上界
$$
\left|\sum_{D<q\le Q}\sum_{r\bmod q}^{*} b_{q,>H}(r) F(-\bar r/q)\right|
\ll_\varepsilon \frac{n^{21/16+\varepsilon}}{\sqrt H}.
\tag{7}
$$
这里 $Q\gg\sqrt n$，右带系数平方和为 $O_\varepsilon(n^{1+\varepsilon})$。取 $H=n^{5/8+\eta}$ 即可无条件删去所有 $|h|>H$，误差 $O_\varepsilon(n^{1-\eta/2+\varepsilon})$，完整右带与高步长右权均适用。式 (5) 的偏移 $m$ 和式 (7) 的逆元权频率 $h$ 是两个不同坐标。式 (7) 保持真实 $F$ 的全部 $m$ 后结算高 $h$，适用范围无需对低 $m$ 单独估计。

## 核验与投稿范围

锁定版 Lean 4.36.0 编译并审计了交叠行列式、交叠长度上界和截断 Möbius 反演三个有限引理。三条定理仅使用 `propext`、`Classical.choice`、`Quot.sound`，通过仓库静态守卫，源码的社区依赖闭包为空。用 Python `Fraction` 精确枚举 $2\le Q\le54$ 的三个覆盖半径，核对 50,610 对相邻弧、803,574 个分割区间及 1,239 个加权积分恒等式。另核对 $q\le240$ 的 28,920 个截断反演实例。[Lean 源码](Type2FareyOverlap.lean)

交叠有限几何复用受信 Farey 模块的同一结构，反演调用 Mathlib 的既有定理。式 (1)–(7) 为书面解析证明，其中涉及先前短窗和立方根附近删弧的依赖已在相应段落标明。现阶段把此次增量归档为原 B23 的归约，等待解析估计具备独立的正式陈述和完整 Lean 核验。原冻结尾段、实部子题和父格仍开放。
