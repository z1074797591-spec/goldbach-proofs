# Type-II 长因子分散的频带估计与高频下界

沿用长 Vaughan 因子 $u$ 的直接分散，令 $p=mu$、$b=jm$、$V=JM$、$X\asymp VT$。先按原窗合并真实的 $j,m$ 权，再估计两个周期谱之间的频带。单位掩膜在加性 Fourier 展开中只是平移，因此配对密度由本原导子控制。在代表平衡盒中，可从全部相关中删去 $|k|/[s,s']\le n^{-2/5-\delta}$ 的频率，含完整右短除数权。反向证明把先前的真实权逐对下界定位在 $|k|/[s,s']\asymp 1/T$ 的一个固定频带。两个结论分别采用逐目标上界和偶数序列下界。[直接分散及此前的整对下界](direct-long-factor-dispersion.md) · [Montgomery–Vaughan 大筛](https://www.cambridge.org/core/journals/mathematika/article/abs/large-sieve/2B0269C6D6662EED351C6C06AA8D62ED)

## English summary

In direct dispersion in the long Vaughan factor, write $b=jm$, $V=JM$, and $X\asymp VT$. For each real frequency band of width $\Omega$, equation (1) bounds the band-limited correlation between conductors of sizes $F,F'$. The extra unit masks expand as shifts by $r/g$. For each fixed shifted pair, the two degree bounds are $O(1+\Omega f')$ and $O(1+\Omega f)$, with no loss from the auxiliary mask periods. At each real value of the completed variable, finite Fourier expansions on the three short coordinates handle moving endpoints, and the multiplicative large sieve acts on the common $jm$ column.

In the balanced benchmark, this deletes $|k|/[s,s']\le n^{-2/5-\delta}$ from the full arithmetic correlation, or $|k|\le n^{5/8-\delta}$ when $[s,s']\asymp F_*^2$. The natural range reaches $n^{13/20+o(1)}$ in that layer.

Conversely, on a fixed positive band $\alpha_0/T\le k/[s,s']\le\alpha_1/T$ of natural size, the sum of the absolute values of the band-completed pair correlations is $\gg TV^2/(\log n)^2$ along infinitely many even targets. The pairs can have widely separated products, primes and real slopes, with small common and crossed factors. They use the actual arithmetic coefficients and retain the complete right weight for each selected conductor. A simultaneous congruence hit aligns all the contributing local phases in this band, including at shared small primes, after centering the window at the hit. The signed high-frequency correlation and the frozen lemma remain open.

## 1. 直接完成的频带估计

固定 $e\mid n$，写 $N=n/e,\ U=\lfloor n^{1/16}\rfloor,\ Y=U/e$。保留原 $j\asymp J,m\asymp M,u\asymp T$ 的 Type-II 盒和 $q\asymp Q$。用
$
 f=qd,\qquad g=v/d,\qquad s=fg
$
标记本原导子和附加掩膜。$q>Y$ 为素数，$s$ 平方自由，$(f,g)=1$，$dg\le Y$。$f$ 唯一决定 $q,d$。$W_{q,v,d}(j,m,t)$ 为在 $u=t$ 处取值的原窗。对于固定 $t$，它可由 $j,m,b=jm$ 的三个区间掩膜相乘得到，允许端点随 $q,v,d,t$ 变化。也允许在各坐标有一致有界变差的平滑窗。所有 $t$ 保留在长 $O(T)$ 的共同区间。

记 $\mathcal E(\mathcal I)$ 为上篇式 (1) 的相关和经直接 Poisson 后，保留 $k/D\in\mathcal I$ 的部分。完成时取前述平滑窗。每对的 $D=[s,s']$，归一周期系数按上篇公式取正指数，窗变换取负指数。允许 $\mathcal I$ 随 $(f,g),(f',g')$ 变化。每个区间包含在 $(-1/2,1/2)$，长度至多 $\Omega\le1/4$。也允许取两个区间的并集，例如删去 $k=0$ 的中心频带。

若两个本原导子分别在 $f\asymp F$、$f'\asymp F'$ 的固定二分区间，则有
$
 |\mathcal E_{F,F'}(\mathcal I)|
 \ll_\varepsilon n^\varepsilon T V
 \left(\frac{(V+F^2)(1+\Omega F)}{F}\,
       \frac{(V+F'^2)(1+\Omega F')}{F'}\right)^{1/2}.
 \tag{1}
$
该式保留 $w_U(ej),\mu(m),\mu(v)$ 和 $(\log q)/\varphi(v/d)$。额外模数 $g,g'$ 无须足够短，只付原族的调和权。相同或不同大素因子均可纳入。允许删去由外指标 $(f,g),(f',g')$ 决定的配对。若另外按两个左乘积 $b,b'$ 共同切分行对，(1) 本身没有验证这样的再切分。

### 移频与计数

先在每个 $t$ 合并同一外指标的 $j,m$。令
$
 \begin{split}
 A_{f,g,t}(b)
   &=1_{(b,g)=1}
     \sum_{jm=b} w_U(ej)\mu(m)W_{q,v,d}(j,m,t),\\
 L_{f,g,t}(u)&=\sum_b A_{f,g,t}(b)\Pi_f(bu;N)
     =\sum_{a\bmod f} L_{f,g,t}^\vee(a)e(-au/f),
 \end{split}
 \tag{2}
$
其中 $\Pi_f$ 已含 $f$ 上的单位条件。于是相关核的另一单位掩膜是
$
 1_{(u,g)=1}=\sum_{r\bmod g}\frac{c_g(r)}{g}\,e(-ru/g),
 \qquad \sum_{r\bmod g}\frac{|c_g(r)|}{g}\le 2^{\omega(g)}.
 \tag{3}
$
第二式由平方自由模数的局部分解给出。每个素数的绝对和为 $2(1-1/\ell)$，$g=1$ 时等于 1。

在 $D=[fg,f'g']$ 的周期上，固定 $r,r'$ 后，频带内的加性系数由
$
 \frac{a}{f}-\frac{a'}{f'}+\frac{r}{g}-\frac{r'}{g'}
       \equiv \frac{k}{D}\pmod 1,\qquad k/D\in\mathcal I
 \tag{4}
$
给出。对于每个 $a$，可配的 $a'$ 至多 $O(1+\Omega f')$ 个。对于每个 $a'$，可配的 $a$ 至多 $O(1+\Omega f)$ 个。因为两侧留下的等距点间距分别是 $1/f'$ 和 $1/f$，频带跨圆周端点也只改变绝对常数。区间长度小于一，给定 $a,a',r,r'$ 至多有一个整数 $k$。对这组边用 Cauchy–Schwarz，得到
$
 \sum_{(4)} |L_{f,g,t}^\vee(a)L_{f',g',t}^\vee(a')|
 \ll \sqrt{(1+\Omega f)(1+\Omega f')}\;
       \|L_{f,g,t}^\vee\|_2\,\|L_{f',g',t}^\vee\|_2 .
 \tag{5}
$
$e(-kt/D)$ 的绝对值为一。先在固定 $t$ 应用 (5)，再对 $t$ 积分，精确保留了完成权随行变化的依赖。

### 共用乘积列与乘法大筛

在固定 $g,t$ 下，用有限 Fourier 展开分离 (2) 中的三个坐标窗。举例，把 $b$ 范围放进包含支撑的循环群，其阶为大于范围端点的整数 $H\ll n^{O(1)}$。区间掩膜在频率 $h\bmod H$ 的系数绝对值至多
$
 O\!\left(\min\{1, 1/\min(h,H-h)\}\right)\quad (h\ne0).
$
在 $h=0$ 处上界为一。几何级数直接给出该界，分部求和把它延伸到有界变差的平滑窗。这个逐频上界与区间端点无关，因而各窗虽依赖 $q,v,d,t$，可把逐频上界先对外指标取上确界再求和。每个坐标成本 $O(\log n)$。每个固定频率三元组所留下的乘积列为 $(b,g)=1$ 上的真实 $w_U(ej)\mu(m)$ 乘三个单位相位，再对 $jm=b$ 求和。它跨整个 $f$ 族共用，且由于除数界，平方和 $\ll_\varepsilon n^\varepsilon V$。

对一个共用乘积列 $a_b$，加性 Parseval 和乘法字符正交给
$
 \|L_{f,g,t}^\vee\|_2^2
 \le \frac{1}{f\varphi(f)}
        \sum_{\chi\bmod f}^{*}\Big|\sum_b a_b\chi(b)\Big|^2.
 \tag{6}
$
当 $(N,f)=1$ 时这里是等号，因原投影中的 $|\chi(N)|$ 为一。由于 $f\asymp F$，右边对 $f$ 求和时为标准乘法大筛 $f/\varphi(f)$ 的权再乘 $O(F^{-2})$。故用三个有限展开和三角不等式回代后，
$
 \left(\sum_{f\asymp F}\|L_{f,g,t}^\vee\|_2^2\right)^{1/2}
 \ll_\varepsilon n^\varepsilon\left(\frac{V(V+F^2)}{F^2}\right)^{1/2}.
$
以 $O(F)$ 个 $f$ 作 Cauchy–Schwarz，对 $\|L^\vee\|_2$ 的直接和得 $n^\varepsilon[V(V+F^2)/F]^{1/2}$。现在用 (5) 和 (3) 累加 $r,r'$，并各付 $\sum_{g\le Y}2^{\omega(g)}/\varphi(g)\ll_\varepsilon n^\varepsilon$。$\log q$ 亦可纳入亚幂成本。积分区间长 $O(T)$，得 (1)。整个论证在固定 $N$ 成立。

## 2. 对原高导子盒的频率阈值

记 $F_*=O(QY)$ 为该盒最大本原导子。原高导子满足 $F\gg\sqrt X(\log n)^{-B_0}$。若 $T$ 有固定正幂下界，则 $V\asymp X/T\ll F^2$。于是 (1) 可对全部二分导子区间求和，得到
$
 |\mathcal E(\mathcal I)|\ll_\varepsilon
 n^\varepsilon TV(F_*+\Omega F_*^2).                         \tag{7}
$
只要 $F_*\le V n^{-\delta_0}$ 且 $\Omega\le V F_*^{-2}n^{-\delta}$，就有 $O_\eta(n^{-\eta}TV^2)$，其中 $\delta_0,\delta>0$ 固定。该估计适用于整个真实的 $v/d$ 前缀，包括掩膜周期比 $f$ 大的行。

在代表盒 $J=n^{1/4+o(1)},Q=n^{9/20+o(1)},Y=n^{1/16+o(1)}$ 中，若 $M=n^{\kappa+o(1)}$，且 $\kappa>21/80$ 有固定余量，就可删除该频带。平衡情形 $\kappa=3/8$ 时，
$
 V=n^{5/8+o(1)},\quad F_*=n^{41/80+o(1)},\quad
 \Omega=n^{-2/5-\delta}.
$
在 $D\asymp F_*^2$ 的层，这给出频率 $|k|\le n^{5/8-\delta}$（端点的亚幂因子可用任意小固定余量吸收），自然上端为 $D/T=n^{13/20+o(1)}$。如果仅将 (7) 代入 $\Omega\asymp 1/T$，其第二项相对 $TV^2$ 的因子为 $F_*^2/(VT)=n^{1/40+o(1)}$。大筛与频带计数的组合尚不能覆盖这一自然尺度。

## 3. 真实权下界已定位在自然频段

**命题。** 存在绝对常数 $0<\alpha_0<\alpha_1$，使平衡代表盒在无穷多个偶数目标上，满足
$
 \sum_{\substack{i,i'\ {\rm separated}}}
     |C_iC_{i'}|\,
     \left|\sum_{\alpha_0 D/T\le k\le\alpha_1 D/T}
        \widehat{W_i\overline{W_{i'}}}(k/D)\,
             \mathcal H_{i,i'}(k)\right|
 \gg \frac{TV^2}{(\log n)^2}.                                \tag{8}
$
这里 $D=[s_i,s_{i'}]$，可要求 $q\ne q'$、两侧共同或交叉公因子 $<n^{1/100}$，并同时排除 $b,q,b/q$ 各自相对宽 $n^{-1/100}$ 的近邻。给出下界的同时命中配对还可要求两行的实际系数同号。两侧可取 $s=f=qd$，$d=v>U/2$，因而所选导子的右截断权完整。频带端点 $\alpha_0,\alpha_1$ 与 $n$ 无关，其全部频率都高于 (7) 在平衡盒能删去的中心频带。

**命中计数。** 沿用上篇长因子直接分散的同时命中构造，并进一步限制 $d$ 的素因子。给定足够小的绝对常数 $\eta_1>0$，从 $d\in[5/8,3/4]x^{1/16}$ 内选平方自由整数，排除 $\ell\le z$ 的素因子，并要求 $\sum_{\ell\mid d}1/\ell\le\eta_1$，其中 $z$ 是足够大的固定常数。该集合仍有正密度。由平方自由筛和固定模数容斥，排除 $\ell\le z$ 后的平方自由密度为
$
 \prod_{\ell\le z}(1-1/\ell)\prod_{\ell>z}(1-1/\ell^2)
       \gg 1/\log z .
$
另一方面，大于 $z$ 的素因子倒数和在整个区间的平均为 $O(1/z)+o(1)$，交换求和即得。因此取固定 $z$ 足够大，Markov 不等式只损失少于一半的上述密度。对所选的 $d$，$\varphi(d)/d$ 和主要命中处的 $\Pi_d$ 仍有正的绝对下界。

如上篇，取 $n\in[x,9x/8]$ 内的偶数，$j,q$ 真素数，$m$ 平方自由且与 $d$ 互素。取位于同一固定子区间、与 $d$ 互素的 $u$，需要实际 $\beta(u)$ 支撑时，仍可要求 $u$ 含大于 $T^{3/5}$ 的素因子。保留上篇各个原窗内部的比例区间，选光滑非负窗在整个该 $u$ 子区间恒为 1，支撑于长 $O(T)$ 的共同区间。此时 $j,m,q,d$ 以及 $N-bu\ne0$ 均满足原高导子盒条件。每行和每个合格 $u$ 在 $n$ 上命中 $n\equiv bu\bmod f$ 的平均为 $1/f+O(1/x)$。若 $S(n,u)$ 为该命中的 $\log q$ 加权数，素数定理、平方自由计数和 $\sum_d1/d\gg1$ 给 $\mathbb E_{n,u}S(n,u)\gg V/\log x$。因而 $\mathbb E_n\sum_u S(n,u)^2\gg TV^2/(\log x)^2$。按 $C_i$ 的符号分别计数时，$S_+(n,u)^2+S_-(n,u)^2\ge S(n,u)^2/2$，故同号配对仍有同量级下界。按上篇 (3) 与 (3a) 扣除规定的共因子与近邻，损失为 $O(n^{-\eta}TV^2)$。每个命中处 $|C_i|=\log q$，两个周期核均有正常数下界，所以可直接用上篇的绝对预算作这项扣除。由于 $T\ll Q$，同一保留行对至多有一个共同命中的 $u_0$。

**自然频段内的同相。** 对这样一对行，设 $\ell\mid D$ 且 $k_\ell=k\overline{D/\ell}\bmod\ell$。同一 $\ell$ 若出现在两侧，则两侧局部核的根均为 $u_0\bmod\ell$。设 $c_\ell=1/(\ell-1)$，写 $L_\ell(u)=1_{u=u_0}-c_\ell 1_{u\ne0}$（模 $\ell$）。只出现在一侧时，非归一的局部 Fourier 系数在 $k_\ell\ne0$ 时为
$
 e_\ell(k_\ell u_0)+c_\ell
$
。零频为零。若出现在两侧，局部函数是
$
 L_\ell(u)^2=(1-2c_\ell)1_{u=u_0}+c_\ell^2 1_{u\ne0}.
$
其非归一局部系数是 $(1-2c_\ell)e_\ell(k_\ell u_0)+c_\ell^2(\ell-1)$ 在 $k_\ell=0$，其余频率则把最后一项改为 $-c_\ell^2$。两类非零局部系数与纯相位 $e_\ell(k_\ell u_0)$ 的相对误差分别至多 $c_\ell,3c_\ell$。所以当 $k$ 与全部只出现于一侧的素因子互素时，
$
 \mathcal H_{i,i'}(k)
   =D^{-1}e(ku_0/D)(1+\theta_k),\qquad |\theta_k|\le 1/10
 \tag{9}
$
。只需取 $\eta_1$ 足够小。两个大素因子的倒数趋于零。若 $k$ 被只出现于一侧的任一素因子整除，则周期系数等于零。

在 $W_iW_{i'}$ 的共用支撑上有 $|t-u_0|\ll T$。选择绝对小的 $\alpha_1$ 及 $\alpha_0=\alpha_1/2$，则
$
 \Re\!\left(e(ku_0/D)\widehat{W_iW_{i'}}(k/D)\right)
       \ge \tfrac{9}{10}\int W_i(t)W_{i'}(t)\,dt\gg T
$
对整个 $[\alpha_0 D/T,\alpha_1 D/T]$ 成立，其复模至多是同一积分。与 (9) 相乘后，每个允许频率的实部贡献 $\gg T/D$。而区间内允许频率有 $\gg D/T$ 个。容斥误差至多 $2^{\omega(D)}$，$\varphi(D)/D\gg1$，且小公因子门限保证 $D/T\ge n^{13/20-1/100+o(1)}$。因此每个同时命中的行对在这一固定频带的完成和实部 $\gg1$。将这一界乘回行权，使用前段扣除后的命中平均，取区间内某个达到平均量级的偶数，得到 (8)。取互不相交的区间可得无穷序列。

## 4. 结论的适用范围

式 (7) 缩小了完整有符号相关必须处理的频率范围。式 (8) 说明，即使删去这个低频部分，剩余的自然频带仍不能通过逐对取绝对值得到固定幂次节省。命中的行对之间及命中与未命中行对之间的有符号和仍待控制。冻结积分目前没有由此得到证明或反例。

有限核验覆盖 192 组平移频带与计数界、21,100 组局部 Fourier 恒等式、55,172 个自然频带上的相位检验，以及全部代表参数比较。渐近推导依据正文的书面证明。
