# 原（2，3）格的全带二阶矩与多小素因子目标

令 $I_{23}(n)$ 为冻结声明中的次弧积分，保留原来的 $\Lambda$、所有锐端点及随整数 $n$ 变化的宽弧。对充分大的 $X$ 及任意 $\varepsilon>0$，有无条件估计
$$
 \sum_{X\le n\le 2X}|I_{23}(n)|^2\ll_\varepsilon X^{8/3+\varepsilon}. \tag{1}
$$
这里允许全部整数。特别地，给定 $\kappa>0$，有 $|I_{23}(n)|>n^{1-\kappa}$ 的偶数至多 $O_\varepsilon(X^{2/3+2\kappa+\varepsilon})$ 个。

用 OpenAI 的 Dirichlet $7/8$ 无零半平面作进一步的反向检验。给定 $0<c<1/4$，每个充分大的 $[X,3X/2]$ 中都有偶数 $n$，被所有 $\ell\le c\log X$ 的素数整除，同时
$$
 |I_{23}(n)|\le n^{23/24},\qquad
 P_{23}(n)\gg_c n\log\log n .                                 \tag{2}
$$
$P_{23}$ 是原全圆真素数系数中所有正项的和。第二式只计 $a,c'$ 也为素数的正项就成立。结合早先档案对宽弧及素数幂的书面估计，在同一批目标上负项总绝对值也有 $\gg_c n\log\log n$。下面分别给出 (1)、(2) 的证明及这个最后推论的额外依赖。

## English review summary

For the original moving minor-arc coefficient of cell (2,3), the dyadic second moment is $\ll_\varepsilon X^{8/3+\varepsilon}$ unconditionally. This keeps the two sharp bands, the actual von Mangoldt weights, the target-dependent Möbius cutoffs, and the moving union of wide arcs. Disjoint rational envelopes encode both moving arc tests as finite prefixes. Perron's formula separates the product cutoffs while preserving the minor-arc angle. A third-band bilinear bound followed by Bessel gives the moment on the whole cell.

For every fixed $0<c<1/4$, every sufficiently large $[X,3X/2]$ contains even targets divisible by every prime up to $c\log X$ for which the original minor-arc coefficient is at most $n^{23/24}$ in modulus. On the same targets the four-prime positive subfamily alone has mass $\gg_c n\log\log n$. For the positive subfamily the progression count has an explicit main term uniformly for even moduli up to $X^{41/80-\eta}$. This assertion uses the published Dirichlet $7/8$ zero-free input for the progression count. The conclusion that the negative full-circle mass has this size as well additionally invokes the earlier written wide-arc estimate. The pointwise frozen claim remains open.

## 从已证格子迁移的步骤

社区的（2，4）格将第四带改写为短步长等比和，并在有理中心之间分配能量。（3，4）格在指数 $55/96$ 分流，长侧的步长帽为 $n^{47/96}$。若直接把第三带从立方根处开始的全部上带代入，余因子可达 $n^{2/3}$，乘上短 Möbius 除数后的步长上界为 $n^{35/48}$。这不能兑现上述步长帽。两格的公开裁决均为已证。[（2，4）源文件](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/FrontierType2B2B4.lean) · [（3，4）源文件](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/FrontierType2B3B4.lean)

本文采用另一项社区思想。（2，2）移动对角二阶矩让频率、积分集合和系数端点共用一个目标整数。（1，3）短窗工具按目标分类并控制移动投影。这里利用（2，3）中第三带两个因子各自有 $O(X^{2/3})$ 的长度上界，将深弧上的双线性点态估计配第二带的 Parseval。移动边界全部保留。所得是对倍增区间的二阶矩。（1，3）工具关于平方根短窗的结论有另一套局部投影估计。[（2，2）移动对角定理](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/Type2MovingDiagonalMoment.lean) · [（1，3）短窗定理](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/MixedB13ShortEvenMean.lean)

## 1. 同时保留全部移动边界

写 $e(t)=\exp(2\pi i t)$，$B_n=\lfloor n^{1/3}\rfloor$，$w_n=256B_n\lfloor\log_2(n+2)\rfloor^2/n$。冻结宽弧是 $q\le B_n$、$|qt-a|\le w_n$ 的既约有理中心并集。在 $[0,1]$ 内保留两个端点中心。取 $B_+=\max B_n,\ w_+=\max w_n$，其中极值遍历块内整数。充分大时 $2B_+ w_+<1$，由既约分数间距，最大的这些区间两两不交。覆盖中的每个 $t$ 因而只需记中心分母 $q(t)$ 和距离 $\rho(t)=|q(t)t-a(t)|$。把不超过 $X+1$ 个不同的 $w_n$ 排序，$\rho(t)\le w_n$ 成为一个有限整数秩的前缀条件。覆盖外的点另设一个固定掩膜。这样两个前缀的乘积准确恢复每个 $n$ 的宽弧指示，含边界等号，无须假设 $w_n$ 随 $n$ 单调。

所有原次弧都落在共同集合 $E$ 内。其定义是从 $[0,1]$ 删掉 $q\le X^{1/3},\ |qt-a|\le 2X^{-2/3}$ 的各个既约区间。这些小区间包含于每个原宽弧。Dirichlet 逼近取阶 $\lfloor X^{2/3}\rfloor$，故任意 $t\in E$ 有既约近似
$$
 X^{1/3}<s\le X^{2/3},\qquad |t-h/s|\le s^{-2}.                \tag{3}
$$
后面的固定弧掩膜一律先乘 $1_E$。

对于任一取 $H$ 个值的整数坐标，用阶 $O(H)$ 的循环群展开任意前缀或区间。归一 Fourier 系数在频率 $k$ 处绝对值 $\ll 1/(1+\min(k,H'-k))$，$H'$ 是所取群阶。此界可先对端点取上确界，再对频率求和，代价 $O(\log(2H))$。用它分离上述两个弧秩，以及两侧各自的除数带、余因子下限和短 Möbius 截断。在原带中 $a>1$，故可写 $w_U(a)=-\sum_{d\mid a,d\le U}\mu(d)$。分离后，除数侧的权是有界相位乘短除数和，绝对值至多 $\tau(a)$，$\Lambda$ 侧的权至多 $\log(2X)$。各项中依赖 $n$ 的 Fourier 系数都仅为标量，剩下的相位和弧掩膜跨目标共用。

对两侧乘积 $ap\le n,\ c'q\le n$，先取因子二分盒，只留端点乘积 $\ll X$ 的可能非空盒。用截断 Perron 在 $n+1/2$ 处分离两个乘积，各取实部 $1/\log(2X)$、高度 $X^{12}$。每个整数乘积 $m\ll X$ 离半整数至少 $1/2$，截断误差 $\ll X^{-10}$，乘两侧总绝对权后仍可忽略。核的绝对积分为 $O(\log X)$，乘积扭曲 $m^{-it}$ 分解为两个坐标的单位相位。这一步保证积分角度仍在 (3)。因此用三角不等式的 $\ell^2(n)$ 形式，所有端点、二分盒及积分只花 $X^\varepsilon$，所需的共同项为
$$
 \int_E M(t)\,S_2(t) S_3(t)e(-nt)\,dt,\qquad |M(t)|\le1 ,
$$
其中 $M$ 及两多项式均与 $n$ 无关。更确切地，任一已分离项外的标量可依赖 $n$，在取 $\ell^2$ 范数前用上述逐频统一上界支付。

## 2. 深弧上的统一界

每个分离后的第三带盒可写为
$$
 S_3(t)=\sum_{c'\sim C}\gamma_{c'}\sum_{v\sim Q}\lambda_v e(c'v t),
 \quad CQ\ll X,\quad C,Q\ll X^{2/3},\quad
 |\gamma_{c'}|+|\lambda_v|\ll_\varepsilon X^\varepsilon .
$$
这里 $Q$ 的上界来自原下端 $c'>\lfloor n^{1/3}\rfloor$ 及 $c'v\le n$。采用与 $X$ 对齐的二分盒，只改变绝对常数。Cauchy–Schwarz 去掉 $\gamma$，展开另一边，几何级数给
$$
 |S_3(t)|^2\ll_\varepsilon X^\varepsilon
 \left(C^2 Q+ C Q\sum_{1\le j\le 2Q}\min(C,\|jt\|^{-1})\right).
$$
按长度至多 $\lfloor s/2\rfloor$ 分块。同一块内不同 $j$ 的点 $jt\bmod 1$ 相隔至少 $1/(2s)$，由 (3) 和 $(h,s)=1$ 即得。最近的常数个点付 $O(C)$，其余按距离分壳。因此总和 $\ll (1+Q/s)(C+s\log(2s))$，从而
$$
 |S_3(t)|^2\ll_\varepsilon X^\varepsilon
  (C^2 Q + C Q s + C^2 Q^2/s + C Q^2)
 \ll_\varepsilon X^{5/3+\varepsilon}.                          \tag{4}
$$
第二带每个整数频率的系数绝对值为 $O_\varepsilon(X^\varepsilon)$，因为同时分解 $ap$ 和 $d\mid a$ 的重数受固定阶除数函数控制。因此 $\int_0^1 |S_2(t)|^2dt\ll_\varepsilon X^{1+\varepsilon}$。对共同项应用 Bessel，以 (4) 控制第三带，得 (1)。此证明直接作用于冻结积分，既包括素数幂，也包括整个原第三带。

## 3. 在多小素因子目标上寻找反例

记 $x=X$。在早先全圆绝对下界的四真素数子族内取较窄的固定指数区间
$$
 x^{3/10}\le a\le x^{5/16},\quad x^{2/5}\le c'\le x^{5/12},
 \qquad x/2\le ap,c'q\le 3x/4 .
$$
$n=ap+c'q$ 自动为 $[x,3x/2]$ 中的偶数，两个除数位于原带的内部，所有余因子大于 $U$，且 $w_U(a)=w_U(c')=-1$。令 $P_*(n)$ 为这些项的 $\log p\log q$ 加权数，则 $P_{23}(n)\ge P_*(n)$，由除数界 $P_*(n)\ll_\varepsilon x^{1+\varepsilon}$。

对任意固定 $\eta>0$ 及偶数 $2\le r\le x^{41/80-\eta}$，该正项子族有一致渐近式
$$
 \sum_{r\mid n}P_*(n)=(K+o_\eta(1))x^2/\varphi(r),\qquad
 K=\frac{(\log(25/24))^2}{16}.                                \tag{5}
$$
对模 $r$ 的字符，记 $A(\chi)=\sum_{a,p}\chi(ap)\log p$，按上述条件求和，$C(\chi)$ 对 $c',q$ 同样定义。在计算 (5) 时必须留意非单位项。若 $r\mid n$ 且 $(ap,r)>1$，必有素数 $\ell\mid(r,ap,c'q)$。长素数 $p,q$ 均大于 $r$，短素数 $a,c'$ 来自不相交区间，故这样的 $\ell$ 不存在。因此单位群正交恰给
$$
 \sum_{r\mid n}P_*(n)=\frac1{\varphi(r)}\sum_{\chi\bmod r}
     \overline{\chi(-1)} A(\chi)\overline{C(\chi)}.
$$
对主字符，给定 $a$ 的长素数对数权和为 $(1+o(1))x/(4a)$，误差由素数定理一致控制。短素数倒数和为 $\log(25/24)+o(1)$，因为两侧各自的上下指数之比都为 $25/24$。排除整除 $r$ 的短素数对该倒数和的改变为 $O(x^{-3/10}\log x)$。所以主字符的两侧都为 $(x/4)(\log(25/24)+o(1))$。

对非主字符，只在两个长素数变量上使用 OpenAI 的 $7/8$ 无零半平面及档案中的扭曲前缀推论
$$
 \sum_{p\le y}(\log p)\chi(p)p^{it}\ll_\epsilon
       y^{7/8+\epsilon}(r(2+|t|))^\epsilon .
$$
把两侧分成二分盒，记长度为 $A,P,C,Q$，非空盒满足 $AP,CQ\asymp x$。与第 1 节一样用半整数 Perron 分离两个乘积区间，两个积分变量各自对所有字符共用，绝对积分只付固定次对数。固定扭曲时短素数权的模不超过 1。对任一长 $O(A)$ 的短侧区间和这样的系数 $z_a$，字符正交及逐余类 Cauchy–Schwarz 给
$$
 \sum_{\chi\bmod r}\left|\sum_a z_a\chi(a)\right|^2
 \le \varphi(r)(1+O(A/r))\sum_a |z_a|^2\ll (r+A)A .
$$
另一侧同理。故两长素数和取上界后，未除 $\varphi(r)$ 的非主项总量至多
$$
 x^\epsilon(PQ)^{7/8}\sqrt{(r+A)A(r+C)C}
 \ll x^{7/4+\epsilon}(AC)^{-3/8}(r+x^{5/12}).
$$
盒数可吸收入 $x^\epsilon$。现在 $AC\gg x^{7/10}$，所以上式相对 $x^2$ 的比例至多为 $O_\epsilon((r+x^{5/12})x^{-41/80+\epsilon})$，在 (5) 的范围内有固定幂次节省。主项的 $o(1)$ 取自素数定理。这里的超平方根范围属于指定四素数正项的同余计数。[OpenAI 定理 1.1](https://github.com/openai/math/tree/main/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026) · [扭曲前缀的归约](prime-dispersion-twisted-characters-and-dilations.md)

设 $0<\kappa<1/6,\ \eta>0$，且 $2\le r\le x^{1/3-2\kappa-\eta}$。由 (1)，例外目标的 $P_*$ 总质量至多 $O_\varepsilon(x^{5/3+2\kappa+\varepsilon})$。即使把它们全部放进 $r\mid n$，(5) 的同一主项仍在 $|I_{23}(n)|\le n^{1-\kappa}$ 的目标上成立。共有 $O(x/r)$ 个备选目标，因此存在同时满足
$$
 r\mid n,\quad |I_{23}(n)|\le n^{1-\kappa},\quad
 P_*(n)\gg n\,r/\varphi(r) .                                   \tag{6}
$$
将最后的绝对常数取足够小，低于该阈值的总质量至多占 (5) 的一半。由 $P_*(n)\ll_\varepsilon x^{1+\varepsilon}$，每个 $\varepsilon>0$ 至少给出 $\gg_{\eta,\kappa,\varepsilon}x^{1-\varepsilon}/\varphi(r)$ 个这样的目标。

取 $r=\prod_{\ell\le c\log x,\ \ell\ {\rm prime}}\ell$。素数定理给 $r=x^{c+o(1)}$，Mertens 乘积给 $r/\varphi(r)\asymp\log\log x$。在 (6) 取 $\kappa=1/24$ 和 $0<\eta<1/4-c$ 得 (2)。更一般地，每个 $c<1/3$ 都允许任意固定 $0<\kappa<(1/3-c)/2$ 的幂次节省。这给先前完整绝对权下界增加了无界的 $\log\log n$ 因子，并将它和原次弧积分的幂次节省落实在同一批实际偶数上。

## 4. 有符号全圆系数与逐点缺口

记 $P_{23}^-(n)$ 为全圆真素数负项的绝对值之和。早先书面宽弧估计和素数幂删项给
$$
 I_{23}(n)=P_{23}(n)-P_{23}^-(n)
       +O_K(n(\log n)^{-K}+n^{15/16}) .
$$
因而 (2) 中同一目标上 $P^-_{23}(n)\gg_c n\log\log n$，且两种总量之差为 $O_K(n(\log n)^{-K})$。此推论额外依赖此前的宽弧证明。(1)、(5)、(6) 各自的证明均已在上文给出。[全圆归约和原正项子族](../type2-b23-rounds-11-18/round-12.md)

(1) 识别了所有可能违反逐点 $o(n)$ 的目标必须满足的稀疏性。即使要求被所有小素数整除，(6) 仍在每个大尺度给出许多满足幂次节省的目标。对于某个预先指定的偶数，特别是预先指定的一个素数连乘本身，平均和同余筛选尚不足以判定其是否例外。仅从 (1) 的量词看，模型序列 $t(n)=n1_{n=2^j\text{ for some }j}$ 的倍增区间二阶矩甚至为 $O(X^2)$，在其支撑上仍有 $t(n)=n$。冻结引理继续开放。

有限复核检查了 5,148 个移动弧掩膜判定、722 个循环前缀 Fourier 反演值、6 个单位群上的反射乘积正交式、3,078 组非单位与同余判定，以及 (1)、(5)、(6) 的临界指数。解析证明待独立审核。

## 5. 用粗半素数处理可能的例外实字符

仅用经典无零区域也能在同一目标上得到 $\gg n\log\log n$ 的正项及原次弧的幂次节省。对任意固定 $0<\kappa<1/6$，取 $y=(\log X)^{1/3}$，$r=\prod_{\ell\le y}\ell$（素数连乘）。每个充分大的 $[X,3X/2]$ 内存在偶数 $n$ 满足
$$
 r\mid n,\qquad |I_{23}(n)|\le n^{1-\kappa},\qquad
 P_{23}(n)\gg n\log\log n.                                      \tag{7}
$$
这里保留连乘中的全部素数。正项允许第三带除数是一个素数或两个都大于 $U$ 的素数的乘积。这两个选择在原 Möbius 权中均有 $w_U(c')=-1$。

写 $L=\log X$。所用经典输入是带例外项的素数定理。对本节的 $r=\exp(O(L^{1/3}))$ 及 $X^{0.18}\le z\le 2X$，有绝对常数 $b>0$ 使
$$
 \sum_{p\le z}(\log p)\chi(p)
 =1_{\chi=\chi_0}z-1_{\chi=\chi_*}z^\beta/\beta
    +O(z\exp(-b\sqrt L)).
 \tag{8}
$$
第二项只在模 $r$ 上有相应的例外实字符时出现。可对整个 $z$ 范围预先选同一个例外字符：在经典零点自由区和 Landau–Page 定理中取公共界 $\exp(\sqrt L)$，在通常带例外项的显式素数公式中取高度 $\exp(c_1\sqrt L)$。非例外的右半边零点到 1 的距离 $\gg 1/\sqrt L$，从而在 $z\ge X^{0.18}$ 上留有同一指数衰减。由本原转诱导只改变模素因子上的素数幂，删去高素数幂也在误差以内。(8) 使用带可能例外项的经典定理，此处无需任何固定无零半平面。[Davenport，算术级数素数定理](https://doi.org/10.1007/978-1-4757-5927-3) · [Ford–Green–Konyagin–Maynard–Tao，引理 7.1 及对经典素数公式的说明](https://www.ams.org/journals/jams/2018-31-01/S0894-0347-2017-00876-2/S0894-0347-2017-00876-2.pdf#page=32)

左侧仍取 $a,p$ 两个真素数。右侧若无例外字符或 $\chi_*(-1)=+1$，取第 3 节的 $c',q$ 两真素数。若 $\chi_*(-1)=-1$，改取 $c'=uv$，
$$
 X^{0.190}\le u\le X^{0.195},\qquad X^{0.205}\le v\le X^{0.210},
$$
且 $u,v,q$ 均为素数。区间互不相交，所以第三带除数中的分解唯一。$uv$ 的指数在 $[0.395,0.405]$ 内，两短素数均超过 $U$，故原权确实为 $-1$。各个素数均大于 $r$。

为直接控制例外项的符号，把每个短素数指数区间切成相邻的 $[h,(33/32)h)$，只保留完全位于规定范围内的块。对于固定的一个或两个短块，令 $H$ 为各块左端点的乘积，把长素数选在 $[0.52X/H,0.60X/H]$。所有乘积均在 $[X/2,3X/4]$ 内。不同短块对应不同的带权分解。主字符在每一侧的质量均 $\asymp X$，因为每块短素数数目 $\asymp h/\log h$，长素数对数权质量 $\asymp X/H$，而每个固定指数区间的 $\sum_h 1/\log h\asymp1$。

在一个块上，(8) 及对 $1/\log p$ 的分部求和将每个例外字符短素数和写成负的非负实数加误差。主部的绝对值为 $\int_I t^{\beta-1}/\log t\,dt$，误差为 $O((h/\log h)\exp(-b'\sqrt L))$。长素数带对数权，对应非负积分为 $\int_I t^{\beta-1}dt$。因此，若某侧共有 $k$ 个素数，其例外字符和在所有块求和后为 $(-1)^k M+O(X\exp(-b'\sqrt L))$，其中 $0\le M\ll X$。普通非主字符只用长素数上的 (8) 即给该侧总和 $O(X\exp(-b'\sqrt L))$。

用第 3 节的反射正交式。左侧有两个素数，右侧的个数 $k$ 取到 $\chi_*(-1)(-1)^k=+1$，故例外主部对总量的贡献非负。所有误差都由 $O(X^2\exp(-b''\sqrt L))$ 控制，这比 $X^2/\varphi(r)$ 小一个趋零的因子。因此所选正项在 $r\mid n$ 上有 $\gg X^2/\varphi(r)$ 的总质量。每个 $n$ 的贡献仍为 $O_\varepsilon(X^{1+\varepsilon})$。由 (1)，不满足 $|I_{23}(n)|\le n^{1-\kappa}$ 的目标最多消耗 $O_\varepsilon(X^{5/3+2\kappa+\varepsilon})$。因 $\kappa<1/6,\ r=X^{o(1)}$，扣除这部分后仍有原量级。最后 $r/\varphi(r)\asymp\log y\asymp\log\log X$，如 (6) 选取目标，即得 (7)。
