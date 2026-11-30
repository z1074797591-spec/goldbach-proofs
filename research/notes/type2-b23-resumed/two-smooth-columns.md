# Type-II 第（2，3）格 · 双光滑列覆盖与长频大筛下界

冻结任务为 [L-goldbach-cut-0b24030c66e5ac8d8507eca1](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1)。在双向除数切换的真实素数余项中，同时打开右侧原截断权和新截断权，得到一片可用二维 Poisson 整体删除的有效素数区域。另对跨大素因子长频模型构造接近加性大筛上界的有界权，定位必须恢复的原算术结构。完整原引理仍待证明。沿用此前档案的原宽弧、原中心区和长第三带结算。[原始余项与导子归约](../type2-b23-rounds-19-25/rounds-21-25.md)

## 1. 整个有效素数盒的新增覆盖

取 $L=\log n$、$U=\lfloor n^{1/16}\rfloor$。沿用第十四轮 §6 的对数精度双向除数切换。固定原近饱和盒 $(A,C,P,Q)$，其中 $AP,CQ$ 约为 $n$ 到固定次对数，且左右均分拆。两个 Vaughan 切点满足 $X_2\ll\sqrt n/A$、$X_3\ll\sqrt n/C$。令 $\ell\asymp E_\ell$、$r\asymp E_r$ 为式 (7) 的有效真素数，$(\ell r,n)=1$。记 $C=n^\gamma$、$E_\ell=n^\lambda$、$E_r=n^\rho$。若对固定的 $\delta>0$ 有
\[
                 \frac32\lambda+\rho\le \gamma-\frac5{16}-\delta ,
                 \tag{1}
\]
则这个整个有效素数盒的带符号贡献为 $O_{K,\delta}(nL^{-K})$，其中 $K>0$ 任意。原锐带和乘积条件可保留，见下文的结算顺序。[第十四轮式 (7) 与对数切点](../type2-b23-rounds-11-18/round-14.md#6-精确到对数因子的平方根截断)

证明时展开 $w_{X_2}(b),w_{X_3}(d)$ 的短除数 $v\le X_2,z\le X_3$，同时展开右侧原 $w_U(c)$ 的短除数 $k\le U$。写 $b=v x,\ c=k u,\ d=z y$。按短除数取二分盒，长度分别记为 $V_0,Z_0,K_0$。方程成为
\[
 s x+t u y=n,\qquad s=a v\ell,\quad t=k z r.
 \tag{2}
\]
左侧 $w_U(a)$ 完整留在 $s$ 的系数中。$\mu(v)\theta_\ell$ 与 $\mu(k)\mu(z)\theta_r$ 分别并入两条系数列。$(\ell r,n)=1$ 可以各自在相应列中施加。有效素数范围 (1) 强制 $\lambda,\rho$ 与 $1/2$ 有固定距离，所以 $b/X_2,d/X_3$ 各有固定正幂下界，$b,d>1$ 自动满足。用 $S,T,M,N_0$ 分别记 $s,t,u,y$ 的尺度。则
\[
 \begin{aligned}
 S&\asymp A V_0 E_\ell\ll \sqrt n\,E_\ell,
 &T&\asymp K_0 Z_0 E_r\ll U\sqrt n\,E_r/C,\\
 M&\asymp C/K_0\gg n^{\gamma-1/16},
 &N_0&\asymp Q/(Z_0E_r)\gg n^{1/2-\rho}L^{-O(1)}.
 \end{aligned}
 \tag{3}
\]
左右皆分拆确保 $\gamma\le1/2+o(1)$。因此 $M,N_0$ 有固定正幂长度。$S^{3/2}T\ll n^{21/16-\gamma+(3/2)\lambda+\rho}$，由 (1) 至多 $O(n^{1-\delta})$。

现在可用第十五轮 §6 的二维 Poisson 估计，在 $u,y$ 上完成。先删去 $(s,n)>n^\kappa$，固定其余 $s,t$ 后，对 $tu y\equiv n\bmod s$ 完成。非轴频率用复合模数 Weil 界，坐标轴用 Ramanujan 和。该轮式 (10) 给总非零频预算
\[
 O_\varepsilon\!\left(n^{\varepsilon+\kappa}
          \bigl(S^{3/2}T+T(M+N_0)\bigr)\right).
\]
因 $TMN_0\ll nL^{O(1)}$，两项均有幂次节省，$\varepsilon,\kappa$ 取充分小。零频采用第十五轮式 (11)–(14) 的倍数预算。小倍数 $h$ 上的 $s$ 系数可写为 $\sum_{a j=s}w_U(a)\Gamma(j)$，$\Gamma$ 含 $v,\ell$ 的权和各自区间，具有固定阶除数上界乘固定次对数。故第十五轮式 (6) 的受限 Mertens 前缀可沿用。其余倍数由该轮的调和尾估计支付。

平滑 $c=k u$ 及 $q=z y r$ 的原盒权用 Mellin 分配至各变量，原 $a$ 权可留在 $a$ 前缀。光滑积分及加权前缀的固定阶导数只花固定次对数。也可在原锐带结算这一人工子和的平滑误差。若某个原变量在相对宽 $\epsilon=L^{-J}$ 的边界，受影响一侧的整数乘积数为 $O(n(\epsilon+n^{-\zeta}))$，其中 $\zeta>0$ 来自各原变量的固定正幂长度。例如 $a$ 在边界条 $I$ 时，用 $\sum_{a\in I}n/a$ 计数。固定该乘积 $m$ 后，两侧所有展开分解的绝对权由 $L^{O(1)}\tau_j(m)\tau_j(n-m)$ 控制，$j$ 固定。Hölder 与四阶除数矩给边界总误差 $O(n L^{O(1)}(\epsilon+n^{-\zeta})^{1/2})$。在真素数全圆式与人工余项各自均可支付该误差。划分 $v,z,k,x,u,y$ 的二分盒至多固定次对数个，先提高逐盒对数节省再求和。由此得到 (1) 内整个有效素数盒的删除。[二维 Poisson、零频与端点](../type2-b23-rounds-11-18/round-15.md#6-一列长平滑因子对两列中等平滑因子)

例如取 $A\asymp n^{1/4}$、$C\asymp n^{19/40}$、$E_\ell\asymp n^{1/20}$、$E_r\asymp n^{3/40}$。此原盒在已删中心区之外。此时 $S^{3/2}T\ll n^{79/80}$，对所有 $v,z,k$ 的尺度成立。三个短除数都到各自上端时，左 $x$ 指数为 $9/20$，右 $y$ 为 $17/40$，右 $u$ 为 $33/80$。旧的双长光滑判据即使使用较长的右 $y$，其左端也只有 $17<19$。第十四轮的极小有效素数积判据也付不起 $E_\ell E_r\asymp n^{1/8}$。交换两侧可得到 $3\rho/2+\lambda\le\log_n A-5/16-\delta$。

另一种分解适用于本来右侧不做 Vaughan 截断的上部余区。先仅交换左侧 Type-I，另一侧在这一步仍为真素数权。再把右侧转为 $\Lambda$，用精确式 $\Lambda(q)=\log q-\sum_{r y=q,\,y>1}\Lambda(r)$。原左 Vaughan 余项仍只保留有效素数 $\ell$，此处右侧的 $r$ 可先保留素数幂。对于 $\log q$ 项，把 $y=q,r=1$，由 $\log y$ 给光滑权。对于和式，右侧原 $w_U(c)$ 照样打开得到 $t=k r$。现在 $T\ll UE_r$，$M\asymp C/K_0$，$N_0\asymp Q/E_r$。故
\[
         \frac32\lambda+\rho \le \frac3{16}-\delta
         \tag{1'}
\]
给同样的二维 Poisson 节省，并允许原余区的所有 $C$。对 $\log q$ 项取 $\rho=0$。$N_0\gg n^{7/16-\rho}L^{-O(1)}$ 仍有固定正幂长度，右侧 $\Lambda(r)$ 直接作为除数有界系数，零频仍由左原 $w_U(a)$ 支付。这个替代分解保留 (1') 外直至 $E_r\asymp Q$ 的右侧余项。它与双向平方根截断后的 (1) 分别作用于各自的精确展开。

## 2. 有界短系数可以达到加性大筛量级

考虑阶段档案式 (5)、(10) 中已删去大素因子局部修正的模型。记 $\mathscr E=\sum_z W(z/H)|\sum_f G_f(z)|^2$，其中 $W$ 固定、非负、光滑、支撑在 $[-2,2]$，在 $[-1,1]$ 上至少为一。下面证明在一组真实尺度上，仅靠 $|C_{f,t}|\le 1$、$(t,f)=1$ 与 $t$ 区间，能量可达 $F^4$ 除以固定次对数。选阶段档案的代表尺度
\[
 Q=n^{9/20},\quad D\asymp n^{1/16},\quad F=QD\asymp n^{41/80},
 \quad T\asymp F,\quad V\asymp n^{39/80},\quad H\asymp F^2/V .
 \tag{4}
\]
取 $D$ 的固定常数足够小，使下面的小素因子均不超过 $U$。让 $q\in[Q,1.2Q]$、$d\in[D,1.2D]$ 各走素数，略去整除 $n$ 的素数。所得 $f=qd\in[F,2F)$ 均不同。$q,d$ 可取给定常数的小子区间，依素数定理仍有 $\asymp F/L^2$ 个导子。令 $G_f=0$ 于其他导子。每个 $f$ 给 $\varphi(f)\asymp F$ 个约分分数 $h/f$，总数 $M_*\asymp F^2/L^2$。任选各 $B_f$ 为单位，特别可取 $B_f=n\bmod f$。

令 $U_f=(\mathbb Z/f\mathbb Z)^\times$，用单位剩余类指标 $h,t$ 定义矩阵
\[
 M_f(h,t)=f^{-1/2}
      e_q(B_f\bar d\,\overline{th})\,
      \left(e_d(B_f\bar q\,\overline{th})+\frac1{d-1}\right).
 \tag{5}
\]
若 $C_f$ 是单位类短权向量，则 $M_f C_f$ 就是式 (10) 的加性 Fourier 系数。取一个共同区间 $[T,2T)$、$T=\lceil2F\rceil$，可在每个 $f$ 上选连续 $f$ 个整数，形成单位类的一次完整提升，再把其余短权置零。这使任何 $C_f$ 向量在模型的 $t$ 支撑内都可实现。

按 CRT，$P_f=M_f M_f^*$ 为
\[
                  P_f=(I-J_q/q)\otimes (I-J_d/(d-1)).
 \tag{6}
\]
这里 $J_p$ 是 $p-1$ 阶全一矩阵。第一因子由 $\sum_{x\ne0\bmod q} e_q(ax)$ 的两个值给出。对 $d$，未加常数时得 $I-J_d/d$。加常数后行和、列和均为零，且在常数向量的正交补上作用不变，故得第二因子。乘子 $B_f\bar d,B_f\bar q$ 都是单位，作用只相当于重标。于是 $\|M_f\|_{\rm op}\le1$，且
\[
 \operatorname{tr}((I-P_f)^2)\le(q-1)+(d-1)\ll F/D .
 \tag{7}
\]

把 $[0,1)$ 分为 $J_*=\lceil100H\rceil$ 个等长区间，对每区间赋独立 Rademacher 符号 $\epsilon_j$。对每个 $f,h$，令 $\xi_f(h)$ 为 $h/f$ 所在区间的符号。因 $H\gg F$，同一 $f$ 的各分数落在不同区间，$\mathbf E(\xi_f\xi_f^*)=I$。令
\[
 {\cal A}a(z)=\sum_{f,h}a_f(h)e(hz/f),\qquad
       \|A\|_{W,H}^2=\sum_z W(z/H)|A(z)|^2 .
\]
对 $|z|\le H$，同一区间内的相位弧长至多 $2\pi/100$。若第 $j$ 区有 $m_j$ 个分数，则该区相位和的绝对值 $\gg m_j$。区间符号互相独立，且 $\sum_j m_j=M_*$。因此
\[
 \mathbf E\|{\cal A}\xi\|_{W,H}^2\gg H\sum_j m_j^2
                                     \gg M_*^2\asymp F^4/L^4.
 \tag{8}
\]
令 $P$ 为所有 $P_f$ 的直和。所有约分分数的间距至少 $(4F^2)^{-1}$。由对偶加性大筛、$H\ll F^2$ 和 (7)，
\[
 \mathbf E\|{\cal A}(P-I)\xi\|_{W,H}^2
  \ll F^2\sum_f\operatorname{tr}((I-P_f)^2)
  \ll F^4/(DL^2)=o(F^4/L^4).
 \tag{9}
\]
这在对所有符号和 $z$ 的联合平方范数内可用三角不等式，故 $\mathbf E\|{\cal A}P\xi\|_{W,H}^2\gg F^4/L^4$。

取暂未归一的 $C_f=M_f^*\xi_f$。每一坐标是独立符号的复线性组合，系数平方和不超过一。对实、虚部分分别用 Hoeffding 界，再对 $O(F^2)$ 个坐标作并集上界。以至少 $1-n^{-10}$ 的概率，全部坐标绝对值至多 $C\sqrt L$，$C$ 为绝对常数。另一方面，由投影算子收缩和对偶大筛，任意符号选择均满足 $\|{\cal A}P\xi\|_{W,H}^2\ll F^4$。因此存在满足上述坐标上界的符号选择，同时 $\|{\cal A}P\xi\|_{W,H}^2\gg F^4/L^4$。将 $C_f$ 除以 $C\sqrt L$ 后得到
\[
             |C_{f,t}|\le1,\qquad \mathscr E\gg F^4/L^5 .
 \tag{10}
\]
同 $q$ 与同 $d$ 的配对合计至多 $O((H+F^2/Q+F^2/D)F^2)$，由阶段档案式 (7) 或直接按公共因子分族大筛而得。该量为 $o(F^4/L^5)$，也可扣掉重复计入的同导子配对。因此 (10) 的量级确实出现在不同 $q$、不同 $d$ 的配对中。

在 (4) 中，模型所需的能量标度 $X^2 F/V$（$X\asymp VT\asymp n$）为 $F^3 V$ 到常数。下界 (10) 比它大 $\gg F/(V L^5)\asymp n^{1/40}/L^5$。所以在真实参数尺度上，加性大筛的幂次损失无法仅凭原能量中的短列长度、单位支撑与有界性去掉。该构造是任意短系数模型的反例，原真素数和 Möbius 权未被代入该构造。[阶段档案式 (5)、(7)、(10)](../type2-b23-rounds-19-25/rounds-21-25.md#第二十三轮--在原高模数上一并处理共享因子的能量) · [Montgomery–Vaughan 加性大筛](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf)

## 3. 原式中可保留的跨大素因子共用权

在阶段档案式 (4) 中固定 $e,e_1,e_2$ 与 Mellin 参数。把右盒 $W_c((n-ap)/(qC))$ 用 Mellin 分开，$q$ 的权与 $n-ap$ 的权分别入独立因子。左 $a,p$ 的盒和余下 $n-ap$ 平滑权也按同一方法分开，支撑和 Mellin 范数沿用阶段档案。对两个光滑变量 Poisson 后，再用统一频率区间的公共前缀作部分求和。此处 $\widehat F_i(k_i V_i/f)$ 及其归一变差可放进依赖 $f$ 和前缀端点的外权。令 $t$ 为左侧未完成的乘积，保留其原卷积系数 $B(t)$。在 $(t,qd)=1$ 上，所有名义模数 $v$ 的原权可先合并成
\[
   B(t)\sum_{\substack{\ell_0 d\mid v,\ v\le U/e\\
                    (v,en)=1,\ (t,v)=1}}
                    \frac{\mu(v)\varphi(d)}{\varphi(v)},
 \qquad \ell_0=[e_1,e_2].
 \tag{11}
\]
这里 $(d,\ell_0)=1$ 由诱导容斥给出，允许更多已有的只依赖 $v,d$ 的支撑限制。因 $q>U\ge v$，$\varphi(qv)=\varphi(q)\varphi(v)$ 且 $\varphi(qd)=\varphi(q)\varphi(d)$，两者的比值正给 (11)。乘子 $n/e$、$e_1e_2$ 和互素条件仍在原处。$q$ 仅通过显式外权、核、$qd$ 截止和 $(q,t)=1$ 进入。特别是固定 $d$ 后，不能让不同 $q$ 各自选择这个短列的系数。下一步可在同一个平方展开中用 (11) 保留该结构，再按小模 $[d,d']$ 处理 $h$。第 2 节的矩阵构造恰恰使用了不同 $q$ 的独立选权。

原右短除数的完整前缀还可在平方根邻域给一片跨 $q$ 的节省。设固定 $\eta,J>0$，并保留
\[
      \frac U{e d\ell_0}\ge n^\eta,\qquad
      R_e<qd\asymp F\le\sqrt X L^J,\qquad T\le F L^J .
      \tag{12}
\]
在 (11) 中使用原完整 $v$ 前缀和原互素条件。若 $(t,d\ell_0)=1$、$(d\ell_0,en)=1$，写 $v=d\ell_0 u$，则右短权是
\[
 \frac{\mu(d\ell_0)}{\varphi(\ell_0)}
 B(t)\sum_{\substack{u\le U/(e d\ell_0)\\(u,d\ell_0 ent)=1}}
                           \frac{\mu(u)}{\varphi(u)} .
 \tag{13}
\]
其余 $t,d$ 使原系数为零。这里 $d,\ell_0$ 平方自由。对任意 $K'>0$，内和为 $O_{\eta,K'}(L^{-K'})$。证明可将 $\mu(u)/\varphi(u)$ 写成 $\mu(u)/u$ 与乘法函数 $j$ 的 Dirichlet 卷积，其中 $j(p^k)=-1/(p^k(p-1))$（$k\ge1$）。这从素数局部 Euler 因子相除得到，截互素条件后仍成立。由于 $\sum_u|j(u)|u^{1/2}<\infty$，将 $j$ 的变量截到 $n^{\eta/2}$，长尾为 $O(n^{-\eta/4})$，短段对 $\mu(u)/u$ 用已有的受限 Mertens 前缀。其排除模数 $d\ell_0ent$ 为 $n^{O(1)}$，且实际前缀长至少 $n^{\eta/2}$。[受限 Mertens 前缀](../type2-b23-rounds-11-18/round-13.md#3-主特征仍有-möbius-符号节省)

为结算 (12)，在 (5) 的二频归一中，对数损失可直接保留为固定次幂。每个 Mellin 层里，$\sum_t|B(t)|^2\ll \tau(e)^{O(1)}T L^{O(1)}$，因为 $B(t)$ 由固定个因子形成，左短除数重标的额外重数至多 $\tau(e)$。同一单位类上按至多 $O(1+T/F)$ 个 $t$ 用 Cauchy–Schwarz，由 (13) 给完整平方能量因子 $T(1+T/F)$ 乘 $\tau(e)^{O(1)}L^{-2K'+O(1)}/\varphi(\ell_0)^2$。频率乘积的平方范数由 $\sum_{z\le H}\tau(z)^2\ll H(1+\log H)^3$ 支付。对两个 Poisson 变量分别取公共前缀，包含实质贡献的频长为 $F/V_i$ 乘固定次对数。更远的频带可按 $1+|k_i|V_i/(FL^{B_1})$ 二分，在对应前缀用同一对偶大筛，以 Poisson 权及其导数的任意次衰减结算扩大频带的多项式成本。这一步保持纯对数损失，且频带内任何 $V_i\gg1$ 的非空单位频段均适用。于是对应原线性和的预算为
\[
 \frac{\tau(e)^{O(1)}L^{-K'+O(1)}}{\varphi(\ell_0)}
          F\sqrt{VT}\sqrt{1+T/F}
 \ll \frac{\tau(e)^{O(1)}X}{\varphi(\ell_0)}
                L^{-K'+O_J(1)} .
 \tag{14}
\]
这里 $VT\ll X L^{O(1)}$，且 $X=AP/e\ll n/e$。在平方自由的 $e_1,e_2$ 上以 $\prod_{p\le U}(1+3/(p-1))\ll L^{O(1)}$ 支付 $1/\varphi(\ell_0)$，再对 $e\mid n$ 用 $\sum_e\tau(e)^{O(1)}/e$。取 $K'$ 适当大后，(12) 的整个原层有 $O_{\eta,J,K}(nL^{-K})$，包括 $q\ne q'$ 配对。比如 $Q\asymp n^{9/20}$、$d\asymp n^{1/20}$、$e=\ell_0=1$、$T\asymp F\asymp \sqrt X$ 时，$U/(ed\ell_0)\asymp n^{1/80}$。这层超出已有低本原导子截止。第 2 节的障碍例 (4) 则取 $d\asymp U$、$F/\sqrt X\asymp n^{1/80}$，不满足 (12)。

## 4. 文献与适用范围核查

- Pascadi 11 月 25 日 v1 的定理 5.2 需 $|a|\le x/12$ 及短卷积列条件。即暂去常数限制、用 $N_{\rm short}\ge x^{1/4-o(1)}$，第一项模数上界也只有 $x^{90/389+o(1)}$。定理 5.3 的行列式应用要求两列普通光滑权，等尺度表达不能代替余下四列算术权。 [Pascadi v1，§5.2–5.3](https://arxiv.org/html/2611.34917v1#S5)
- Dong–Robles–Zeindler 的 11 月 20 日 v3 定理 1.5 在大剩余类情形仍需 $Q_{\rm mod}\le N_{\rm short} x^{-\sigma}$ 及 $|a|^6N_{\rm short}^{35}\le x^{14-\sigma}Q_{\rm mod}^{8}$。若取本题 $N_{\rm short}\asymp n^{1/4}$，第一条件就与 $Q_{\rm mod}\ge\sqrt{x}$ 冲突。Li 的 11 月预印本定理 1.4 固定 $a$，并规定粗糙支撑及权的模数分解。 [Dong–Robles–Zeindler v3，定理 1.5](https://arxiv.org/html/2601.00292v3) · [Li，定理 1.4](https://arxiv.org/html/2611.29075v1)
- Blomer–Pascadi 定理 1.1、5.5 在单一模数上给 Kloosterman 双线性节省，其输入是两个线性区间与固定单位乘子。这里 (5) 的短列以及不同 $qd$ 的有符号相关仍须统一结算。Maynard–Pandey–Radziwiłł 定理 1.1 是以有理逼近控制单个素数线性相位的帽，也缺少该跨模数平均。 [Blomer–Pascadi v1](https://arxiv.org/html/2607.24311v1) · [Maynard–Pandey–Radziwiłł v1](https://arxiv.org/html/2608.14777v1)
- Pascadi 的稀疏 Fourier 谱筛定理 1.5 和 1.7 分别要求单一线性相位或 $h_1\ell_1-h_2\ell_2$ 的两条光滑频率列。式 (11) 共用短权提供了保留结构的起点。要使用这些谱界，还需从双倒数换模推出相应的线性差指标和合格的谱层级，本文未得到这一转化。 [Pascadi，定理 1.5、1.7](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/large-sieve-inequalities-for-exceptional-maass-forms-and-the-greatest-prime-factor-of-n21/DC9B30CB4824955671C7B018C473863A)

冻结任务的数学状态仍开放。本文是书面解析证明。有限核验用有理数及素数分圆环复核了 14,224 个局部矩阵系数、2,136 个名义模数权比值和 1,500 个 $\mu/\varphi$ 卷积系数，并用有理数核对主要尺度。[接续检查点](README.md)
