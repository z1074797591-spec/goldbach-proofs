# 原 Type-II (2,3) 的加性能量、平方目标与双号质量

固定冻结题 L-goldbach-cut-0b24030c66e5ac8d8507eca1。记 $I_{23}(n)$ 为用原 $\Lambda$、原锐截断和原移动弧集计算的次弧系数。记 $C_{23}(n)$ 为将两个余因子限制为真素数后的原有符号全圆系数，$P_{23}(n),N_{23}(n)$ 分别为其正项质量和负项的绝对质量。

给定有限 $D\subset[X,2X]\cap\mathbb Z$，以 $E(D)=\#\{(a,b,c,d)\in D^4:a+b=c+d\}$ 记加性能量。无条件有
$$
 \sum_{n\in D}|I_{23}(n)|\ll_\epsilon X^{7/6+\epsilon}E(D)^{1/4}. \tag{1}
$$
于是对任意整数 $b$、正整数 $r$ 及 $k\ge1$，在 $n=b+rk^2\in[X,2X]$ 中，
$$
 \#\{n: |I_{23}(n)|>n^{23/24}\}\ll_\epsilon X^{5/12+\epsilon}. \tag{2}
$$
常数与 $b,r$ 无关。

采用 OpenAI 的 Dirichlet $7/8$ 无零半平面时，在同一平方族的偶数 $n\in[9X/8,11X/8]$ 中，除至多 $O_\epsilon(X^{197/400+\epsilon})$ 个目标外，同时有
$$
 |I_{23}(n)|\le n^{23/24},\qquad
 |C_{23}(n)|\le X^{399/400},\qquad
 P_*(n)=A_2 A_3 L_X(n)\mathfrak S(n)+O(X^{399/400}). \tag{3}
$$
这里 $P_*$ 是第 4 节指定的真实四真素数正项子族，$A_2,A_3\to\log(25/24)$，$L_X(n)=X/4-|n-5X/4|$，$\mathfrak S(n)$ 是二元素数奇异级数。特别地，$P_{23}(n),N_{23}(n)\gg X n/\varphi(n)$ 在这些目标上同时成立。

取 $b=0$、任意偶数 $2\le r\le X^{1/100}$，结论 (3) 覆盖原窗口内几乎所有 $rk^2$，也覆盖几乎所有将 $k$ 限制为素数的目标。取 $r=\prod_{\ell\le c\log X}\ell$、固定 $0<c<1/100$，则同一批目标的两种质量均 $\gg X\log\log X$。[原冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [OpenAI 定理 1.1](https://github.com/openai/math/tree/main/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026)

## 1. 移动投影上的带符号靶和

写 $e(t)=\exp(2\pi it)$。沿用原移动二阶矩的共同弧掩膜与截断分离。具体地，设 $B_n=\lfloor n^{1/3}\rfloor$，$w_n=256 B_n\lfloor\log_2(n+2)\rfloor^2/n$。在 $X\le n\le2X$ 上，取 $B_n,w_n$ 的两个最大值构成覆盖。因 $2\max B_n\max w_n<1$，该覆盖的既约弧不交。$\mathfrak M_n$ 的指示函数是覆盖内分母和 $\lvert qt-a\rvert$ 的两个秩前缀之积。覆盖外另有固定掩膜。各原次弧都落在 $E_0$，即删去 $q\le X^{1/3},\ |qt-a|\le 2 X^{-2/3}$ 后的圆周部分。用阶 $\lfloor X^{2/3}\rfloor$ 的 Dirichlet 逼近，在 $E_0$ 上有既约 $h/s$，
$$
 X^{1/3}<s\le X^{2/3},\qquad |t-h/s|\le s^{-2}.
$$

分母秩、弧半径秩、两侧除数带和余因子下限及 Möbius 截断可各作一次有限循环 Fourier 分离。一个区间指示在长度 $H$ 的群上的归一 Fourier 系数逐频由 $O(1/(1+\min(j,H-j)))$ 控制。对目标先取系数的逐频上确界再求和，只花 $O(\log(2H))$。Möbius 截断写在 $w_U(a)=-\sum_{d\mid a,\ d\le U}\mu(d)$ 内。两个锐乘积条件先按二分盒截到乘积 $O(X)$，再用半整数端点的截断 Perron 分开。实部 $1/\log(2X)$、高度 $X^{12}$，核的绝对积分 $O(\log X)$，逐项截断误差 $O(X^{-10})$。Mellin 扭曲只乘各变量一个单位相位。这个过程把依赖 $n$ 的部分放到有统一上界的复标量，而公共积分的弧掩膜 $M$ 与两个多项式均独立于 $n$。每个逐频和积分参数的标量 supremum 通过上述可求和上界支付。误差对 $D$ 求和后可忽略。[原二阶矩的分离细节](https://github.com/z1074797591-spec/goldbach-proofs/blob/cf08acbc6ed6d95a9a869b103dfde1a0e49a71e6/research/notes/type2-b23-resumed/moving-cell-moment-and-primorial-targets.md#1-同时保留全部移动边界)

因此，在对 $D$ 求绝对值和时先选模长至多 1 的相位使各项同号。对任一分离项，把外部标量同这些相位一并吸收到
$$
 K_D(t)=\sum_{n\in D}z_n e(-nt),\qquad |z_n|\le1 .
$$
Fourier 正交给 $\int_0^1 |K_D(t)|^4dt\le E(D)$，因为展开中的四元组恰满足加法等式，每个系数乘积的模至多 1。故所需共同估计为
$$
 \left|\int M(t) S_2(t) S_3(t)K_D(t)\,dt\right|
 \le \|S_2\|_2\ \|1_{E_0}S_3\|_4\ E(D)^{1/4}, \tag{4}
$$
其中 $|M|\le1$ 且 $M$ 支持于 $E_0$。对于改用其他公共弧区的情形，(4) 相应换掉 $E_0$。真素数或 $\Lambda$ 均可用于外侧余因子。这一步是 Aquila 关于例外集四阶矩的做法在原移动格上的迁移。Aquila 的命题 3 针对两个素数与短进程。这里所需的新输入是原截断分离在带符号靶和中仍有逐参数的统一预算。[Aquila，命题 3 及其前后的 Hölder 估计](https://hexagonmath.org/pdf/2611.01316v1#page=2)

记一个第三带盒的变量长度为 $C,V$，$CV\ll X$ 且 $C,V\ll X^{2/3}$。对外侧 $c$ 作 Cauchy–Schwarz，展开 $v,v'$。几何级数给
$$
 |S_3(t)|^2\ll_\epsilon X^\epsilon
 \left(C^2V+CV\sum_{1\le j\le 2V}\min(C,\|jt\|^{-1})\right).
$$
按长度至多 $\lfloor s/2\rfloor$ 分块，各块的 $jt$ 在圆上有至少 $1/(2s)$ 的间距。按距整数的距离求和，得到
$$
 |S_3(t)|^2\ll_\epsilon X^\epsilon CV(C+V+s+CV/s).
 \tag{5}
$$
在 $E_0$ 上右端为 $O_\epsilon(X^{5/3+\epsilon})$。两侧的乘积系数均由固定阶除数函数乘对数控制，故 Parseval 给 $\|S_i\|_2^2\ll_\epsilon X^{1+\epsilon}$。于是 $\|1_{E_0}S_3\|_4^4\ll_\epsilon X^{8/3+\epsilon}$。代入 (4) 并支付分离费用，即 (1)。

平方族中若 $h\ne0$，$n-n'=h$ 等价于 $(k-k')(k+k')=h/r$。当 $r\nmid h$ 时无解，当 $r\mid h$ 时每个有符号因子对至多给一对正整数 $k,k'$。因 $|h|\le X$，差值重数 $\ll_\epsilon X^\epsilon$。零差贡献 $|D|^2$，非零差用 $\sum_h r_{D-D}(h)=|D|^2$ 给
$$
 E(D)\ll_\epsilon X^\epsilon |D|^2. \tag{6}
$$
取 $D$ 为违反阈值 $|I_{23}(n)|\le n^{1-\kappa}$ 的目标，(1)、(6) 给 $|D|\ll_\epsilon X^{1/3+2\kappa+\epsilon}$，取 $\kappa=1/24$ 得 (2)。

## 2. 一个统一的固定小分母弧区

设 $Q=\lfloor X^{1/40}\rfloor$，令 $\mathfrak A$ 为圆周上所有既约 $h/s$、$s\le Q$ 的 $|t-h/s|\le 2Q/(sX)$ 的并集。各弧不交。Dirichlet 逼近取阶 $\lfloor X/Q\rfloor$，在 $\mathfrak A^c$ 上给 $Q<s\le X/Q$ 且 $|t-h/s|\le s^{-2}$。对上节任何保留原带因子上界的 $S_3$，或第 4 节右侧的正项多项式，(5) 给
$$
 \|1_{\mathfrak A^c}S_3\|_\infty^2\ll_\epsilon X^{2-1/40+\epsilon}.
$$
同样以 Parseval 和 (4) 得
$$
 \sum_{n\in D}|R(n)|\ll_\epsilon X^{5/4-1/160+\epsilon}E(D)^{1/4}, \tag{7}
$$
其中 $R(n)$ 可为原真素数有符号算式在 $\mathfrak A^c$ 的系数，或者是第 4 节四素数子族在 $\mathfrak A^c$ 的系数。前者仍用原带和原乘积条件的分离。后者只有两个固定锐乘积窗要分开，端点同样按半整数处理。由 (6)，在平方族上超过 $X^{1-\kappa}$ 的目标至多 $O_\epsilon(X^{1/2-1/80+2\kappa+\epsilon})$ 个。

## 3. 原有符号全圆算式的小分母部分

从 $7/8$ 无零半平面使用两个前缀估计。对模 $s$ 的角色 $\chi$、$y\le2X$，有
$$
 \sum_{p\le y}(\log p)\chi(p)=1_{\chi=\chi_0}y+
 O_\epsilon\big(y^{7/8+\epsilon}s^\epsilon\big),\qquad
 \sum_{\substack{d\le y\\(d,s)=1}}\frac{\mu(d)}d
 \ll_\epsilon y^{-1/8+\epsilon}s^\epsilon. \tag{8}
$$
前者由对 $-L'/L$ 的尖 Perron 移线得出，主角色取 1 处留数，然后去掉真素数幂。后者对 $1/L(s',\chi_0)$ 移线后部分求和，且 $1/L(s',\chi_0)$ 在 $s'=1$ 为零。移线在 $7/8$ 右侧留固定距离。所需对数导数与倒数的一致亚幂界来自零点自由带上的 Borel–Carathéodory、三圆定理及有限 Euler 因子。[前缀移线细节](https://github.com/z1074797591-spec/goldbach-proofs/blob/cf08acbc6ed6d95a9a869b103dfde1a0e49a71e6/research/notes/type2-b23-resumed/prime-dispersion-twisted-characters-and-dilations.md)

记 $U=\lfloor n^{1/16}\rfloor$、$t=h/s+\beta$、$u=X|\beta|$。在小弧里 $s\le Q<U$，故原真素数余因子全为单位。对固定原除数 $a$，在模 $s$ 的单位群上展开 $v\mapsto e(hav/s)$。主角色系数为 $c_s(a)/\varphi(s)$，$c_s$ 是 Ramanujan 和。系数的平方模和为 1，故绝对和至多 $\sqrt{\varphi(s)}$。用 (8) 和一次 Abel 求和，在余因子 $U<p\le n/a$ 的原锐区间上得到
$$
 \frac{c_s(a)}{\varphi(s)} f(a)+
 O_\epsilon\big(X^\epsilon\sqrt s\,(X/a)^{7/8}(1+u)\big),
 \qquad f(z)=\frac1z\int_{zU}^n e(\beta v)\,dv .
$$
这里 $(h,s)=1$ 故 $c_s(ha)=c_s(a)$，且 $zU<n$ 遍及原两带。对 $a$ 乘 $w_U(a)$ 求和，外侧最大端点 $X^{1/3}$、$X^{2/3}$ 分别给误差 $X^{11/12+\epsilon}\sqrt s(1+u)$ 和 $X^{23/24+\epsilon}\sqrt s(1+u)$。

为了结算模型项，用
$$
 \frac1s\sum_{j\bmod s}\frac{c_s(dj)}{\varphi(s)}=1_{s\mid d}
 \tag{9}
$$
及原 $w_U$ 的短除数展开。在 $a\asymp A$ 的原锐盒上，$f$ 的大小及总变差都是 $O(X/A)$，因为 $f'(z)=-f(z)/z-Ue(\beta zU)/z$。对每个 $d\le U$ 和 $a/d\bmod s$ 比较离散格和积分，由 (9) 得主项系数 $-\sum_{s\mid d,\ d\le U}\mu(d)/d$，总端点误差 $O(s U X/A)$。用原 $A\gg X^{1/4}$ 及 $s\le Q$，此误差比上述素数估计小。若 $s$ 平方自由，主项系数等于 $-\mu(s)/s$ 乘 (8) 的互素前缀，非平方自由时为零。因此两侧模型项满足
$$
 |M_i(t)|\ll_\epsilon X^{1+\epsilon}U^{-1/8}s^{-7/8}(1+u)^{-1}.
$$
这里用 $|\int_{zU}^n e(\beta v)\,dv|\ll X/(1+u)$，并对原除数带积分支付固定次对数。于是原多项式为 $S_{i,n}=M_i+E_i$，误差 $|E_i|\ll_\epsilon X^{\sigma_i+\epsilon}\sqrt s(1+u)$，$\sigma_2=11/12,\ \sigma_3=23/24$。

用每个分母至多 $\varphi(s)$ 个中心、$dt=du/X$、$u\le2Q/s$，直接积分绝对值。模型乘积、两交叉项之和、误差乘积依次至多
$$
 X^\epsilon\left(XU^{-1/4}Q^{1/4},
      X^{23/24}U^{-1/8}Q^{13/8},\ X^{7/8}Q^3\right). \tag{10}
$$
例如交叉项的 $(1+u)^{-1}$ 与 $(1+u)$ 抵消，留下 $Q\sum_{s\le Q}\varphi(s)s^{-11/8}\ll Q^{13/8}$。误差乘积用 $\sum_{s\le Q}\varphi(s)/s^2\ll\log(2Q)$。$U\asymp X^{1/16}$，三项指数分别为 $1-3/320,\ 1-17/1920,\ 19/20$。因此 $\int_{\mathfrak A}|S_{2,n}S_{3,n}|\ll_\epsilon X^{1-17/1920+\epsilon}$，逐目标成立。这个估计和 (7) 对小分母外的检验可直接用于总全圆系数，无需调用先前原宽弧全覆盖的解析证明。

## 4. 真实四素数正项的小分母主项

定义 $P_*(n)$ 为 $ap+cq=n$ 的真素数 $a,p,c,q$ 加权数，权为 $\log p\log q$，且
$$
 X^{3/10}\le a\le X^{5/16},\qquad
 X^{2/5}\le c\le X^{5/12},\qquad ap,cq\in[X/2,3X/4].
$$
在 $n\in[X,2X]$ 上，所有条件都落在原带内且 $w_U(a)=w_U(c)=-1$。所以 $P_{23}(n)\ge P_*(n)$。令 $A_2=\sum_a1/a,\ A_3=\sum_c1/c$，只对上述相应区间的真素数求和。由素数定理，$A_i\to\log(25/24)$。记 $V(\beta)=\int_{X/2}^{3X/4}e(\beta x)\,dx$。四素数子族的两侧多项式在 $h/s+\beta\in\mathfrak A$ 均为
$$
 \frac{\mu(s)}{\varphi(s)} A_i V(\beta)
 +O_\epsilon\big(X^{1-7/96+\epsilon}\sqrt s(1+u)\big). \tag{11}
$$
实际用 (8) 与单位群展开于长素数，固定短素数后其模 $s$ 为单位，故 Ramanujan 系数为 $\mu(s)/\varphi(s)$。长素数尺度至少 $\tfrac12 X^{7/12}$，于是固定短素数 $a$ 的误差可用 $X^{1-7/96+\epsilon}/a$ 乘 $\sqrt s(1+u)$ 统一控制。右侧换成 $c$。短素数倒数和有界。两侧原和及模型皆 $\ll_\epsilon X^{1+\epsilon}$，用分母计数和每弧长度积分，乘积换权总误差 $\ll_\epsilon X^{1-7/96+\epsilon}Q^{5/2}=X^{95/96+\epsilon}$。

对正项模型的有理中心按分母求和产生 $\mu^2(s)c_s(n)/\varphi(s)^2$。对于 $Y\ge1$，
$$
 \sum_{s>Y}\frac{\mu^2(s)|c_s(n)|}{\varphi(s)^2}
 \ll_\epsilon X^\epsilon Y^{-1+\epsilon}.
 \tag{12}
$$
事实上平方自由时 $|c_s(n)|\le(s,n)$，展开 $(s,n)=\sum_{d\mid(s,n)}\varphi(d)$ 后分别对 $d\le Y$ 和 $d>Y$ 求和。对 $s\le\sqrt Q$ 把 $|\beta|\le2Q/(sX)$ 延到实线，漏掉的 $|V|^2$ 积分为 $O(XQ^{-1/2})$。对 $s>\sqrt Q$ 可用 (12) 和全实线的 $O(X)$ 能量。总截断误差为 $O_\epsilon(X^{1-1/80+\epsilon})$。实线 Fourier 反演给 $\int_{\mathbb R}V(\beta)^2 e(-n\beta)d\beta=L_X(n)$，中心窗口内 $L_X(n)\ge X/8$。

因此 $\mathfrak A$ 上的系数为 $A_2A_3L_X(n)\mathfrak S(n)+O_\epsilon(X^{95/96+\epsilon})$。平方自由 Euler 积为
$$
 \mathfrak S(n)=\prod_{\ell\mid n}\left(1+\frac1{\ell-1}\right)
            \prod_{\ell\nmid n}\left(1-\frac1{(\ell-1)^2}\right).
$$
对偶数 $n$，第二个乘积有绝对正下界，所以 $\mathfrak S(n)\gg n/\varphi(n)$。

## 5. 合并及反向检验

在 (7) 的两次应用中取 $\kappa=1/400$，分别剔除超阈值的平方目标。为得到 (3) 中 $|C_{23}(n)|$ 的系数 1，可以在剔除时将阈值设为 $\tfrac12 X^{399/400}$，因为式 (10) 更小；正项误差由 (11)–(12) 和 (7) 直接给出。两次剔除合计 $O_\epsilon(X^{197/400+\epsilon})$，吸收 (2) 中的例外。由 $C_{23}=P_{23}-N_{23}$ 与 $P_{23}\ge P_*$，两号质量结论成立。$b=0,\ r\le X^{1/100}$ 时窗口中的 $k$ 有 $\asymp\sqrt{X/r}$ 个，限制 $k$ 为素数仍有 $\asymp\sqrt{X/r}/\log X$ 个。最小幂次 $99/200$ 大于 $197/400$。素数连乘的大小由素数定理给出，$r/\varphi(r)\asymp\log\log X$ 由 Mertens 乘积给出。

对于全体超阈值目标 $D$，(1) 必须满足 $|D|^4\ll_\epsilon X^{2/3+4\kappa+\epsilon}E(D)$。若只用 $E(D)\le|D|^3$，所得仍为 $|D|\ll_\epsilon X^{2/3+4\kappa+\epsilon}$，且在固定阈值 $cX$ 上还原先前的 $2/3$ 指数。普通等差进程的能量可达三次量级。要从此途径降低全体例外数，需要在由例外集本身产生的进程上证明局部投影界，或以新信息排除集中。逐点方面，(10) 给出固定小分母弧区的幂次节省，超出该弧区的原有符号余项依然需要逐个偶数的控制。

## 6. 与已验收 B23 短步长的精确对接

研究台已验收 L-goldbach-frontier-type2-b2-b3-short-step。记 $M=U\lfloor n^{111/256}\rfloor\ll n^{127/256}$。该定理在原冻结次弧上逐点处理右侧展开的 $d q\le M$ 支路，其中 $w_U(c)=-\sum_{d\mid c,d\le U}\mu(d)$，并允许原 $\Lambda$。拆分后，冻结题等价于在原次弧对 $d q>M$ 取得逐偶数 $o(n)$。下述全圆估计对真素数权使用 (8)：
$
 C_{\le M}(n)\ll_\epsilon n^{255/256+\epsilon}.
 \tag{13}
$
$C_{\le M}$ 指真素数全圆系数中将右权改为 $-\sum_{d\mid c,\,d\le U,\,dq\le M}\mu(d)$ 的部分。[已验收的 B23 短步长](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3-short-step) · [Lean 源文件](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/FrontierType2B2B3ShortStep.lean)

**约分及大公因子。** 与原全圆低模数归约相同，先删去 $q\mid n$。固定这样的素数 $q>U$，右乘积最多有 $n/q$ 个取值，随后左乘积分解及 $d$ 权的重数为 $O_\epsilon(n^\epsilon)$，所以总误差为 $O_\epsilon(n^{15/16+\epsilon})$。在其余项令 $e=(a,d)$，$a=ej,\ d=ev$。必有 $e\mid n$，且 $(v,en)=1$。原方程精确成为 $jp\equiv n/e\bmod s$，其中 $s=qv$，$(s,n/e)=1$，$s\le M/e$。对平方自由 $d$，反向同余也强制 $(a,d)=e$，因为 $(e,v)=1$ 且 $(j,v)=1$。固定 $e,q$ 后 $p>U$、乘积及右除数区域只要求 $jp$ 位于一个锐区间，外加固定的 $p$ 下限。$q>U\ge v$ 使 $(q,v)\mapsto s$ 单射。把 $a,q$ 分二分盒，记 $a\asymp A,\ q\asymp Q_1,\ J=A/e,\ P=n/A$，则 $AP=n,\ AQ_1\ll n$。若 $e> n^{1/24}$，用每个 $j,v,q$ 的 $O(1+P/(qv))$ 个解计数。带权求和逐 $e$ 为 $O_\epsilon(n^\epsilon(AP/e+AQ_1 U/e^2))$，累加为 $O_\epsilon(n^{47/48+\epsilon})$。下面取 $e\le n^{1/24}$。

**约分主项。** 固定 $p$ 与 $s$ 互素，在 $j$ 的锐区间用短除数展开。将每个平方自由短除数写成 $u k$，其中 $u\mid\operatorname{rad}(e),\ (k,e)=1$。有
$
 \sum_{\substack{j\in I\\(j,s)=1}}w_U(ej)
 =-|I|\frac{\varphi(s)}s\sum_{u\mid\operatorname{rad}(e)}\mu(u)
    \sum_{\substack{k\le U/u\\(k,es)=1}}\frac{\mu(k)}k
   +O(U\tau(e)\tau(s)).
$
式 (8) 将主部控制为 $O_\epsilon(n^\epsilon J(U/e)^{-1/8})$。乘 $p$ 权和再除 $\varphi(s)$，对 $q,v$ 用调和和，对 $e\mid n$ 用 $JP=n/e$。总误差为 $O_\epsilon(n^{1+\epsilon}U^{-1/8}+n^{13/16+\epsilon})$。第二项来自端点，$PU\ll n^{13/16}$。

**约分误差。** 对模 $s$ 的非主特征按本原导子 $f$ 分拆。若 $f\le F_0=n^{1/24}$，固定 $j$ 后用 (8) 控制 $p$ 的锐前缀，再对 $j$ 付 $n^\epsilon J$。全部名义模数上的该类角色总权
$\sum_{f\le F_0}\varphi(f)\sum_{s\le M/e,\, f\mid s}1/\varphi(s)\ll_\epsilon n^\epsilon F_0$。因 $P\gg n^{2/3}$，该段为 $O_\epsilon(n^\epsilon JP n^{-1/24})$。

若 $f\asymp F>F_0/2$，在 $j,p$ 两个变量上对诱导互素条件容斥，出现 $d_1,d_2\mid s$，且均与 $f$ 互素。对所有这样的 $s$ 的权和
$\sum_{f[d_1,d_2]\mid s\le M/e}1/\varphi(s)\ll_\epsilon n^\epsilon/(f[d_1,d_2])$。两个序列的能量至多为 $n^\epsilon J/d_1$ 和 $n^\epsilon P/d_2$，空序列直接略去。第 1 节的半整数 Perron 分离允许把每个模数各自的乘积区间换成同一个 Mellin 积分内的模长有界标量。乘法大筛和 Cauchy–Schwarz 给导子层上界
$
 \ll_\epsilon n^\epsilon
 \sum_{d_1,d_2\ge1}
 \frac{\sqrt{(J/d_1+F^2)(P/d_2+F^2)JP/(d_1d_2)}}{F[d_1,d_2]}
 \ll_\epsilon n^\epsilon(JP/F+J\sqrt P+P\sqrt J+F\sqrt{JP}).
$
最弱的 $d_1,d_2$ 绝对和是 $1/([d_1,d_2]\sqrt{d_1d_2})$。置 $d_1=gx,d_2=gy,(x,y)=1$，该项为 $g^{-2}(xy)^{-3/2}$，可绝对求和。加上第 1 节的锐端点误差，最高项为 $(M/e)\sqrt{JP}\ll n^{255/256}/e^{3/2}$，其他项与主项都更小。这里对两侧都作容斥，因而无需把 $p=q$ 当作本原角色的单位。把 $q$ 的 $\log q$、$e\mid n$ 和盒数付进 $n^\epsilon$，得 (13)。[原全圆约分式及低模数大筛](https://github.com/z1074797591-spec/goldbach-proofs/blob/cf08acbc6ed6d95a9a869b103dfde1a0e49a71e6/research/notes/type2-b23-rounds-11-18/README.md)

如在 (13) 中保留原 $\Lambda$，固定任一侧的真素数幂 $v>U$，该侧的乘积至多有 $n/v$ 个取值。每个乘积的带权分解重数为 $O_\epsilon(n^\epsilon)$，该结论容许 $dq\le M$ 截断。由 $\sum_{v>U,\ v\ {\rm proper\ prime\ power}}\Lambda(v)/v\ll U^{-1/2}(\log(2U))^{O(1)}$，合计只增加 $O_\epsilon(n^{31/32+\epsilon})$，仍满足 (13)。结合已验收的短步长次弧定理，也得到原 $\Lambda$ 短步长项在冻结宽弧上的有符号 $o(n)$。

在 (3) 的同一批目标上，(13) 给 $C_{>M}=C_{23}-C_{\le M}=O(X^{399/400})$，因为 $255/256<399/400$。每个 $P_*$ 的右余因子 $q\gg X^{7/12}>M$，所以对该子族，所有 $d$ 都满足 $d q>M$，整个原右权保留。求完右侧高步长的 $d$ 后，所得真实系数的正项和负项绝对质量均 $\gg X n/\varphi(n)$。这就在已验收估计所留下的权上复现了双号下界。

## 7. 将已验收 B22 的外弧大公因子剔除移到 B23

对固定 $n$，取 $1\le B_1\le B_2\le n$、$T,G\ge1$。记 $\mathfrak C$ 为以下弧的并集与原冻结次弧的交集：
$$
 B_1\le s\le B_2,\quad (h,s)=1,\quad (s,n)\ge G,\quad
 |s t-h|\le T/n .
$$
对原两侧多项式，包括原 $\Lambda$ 和锐端点，无条件有
$$
 \int_{\mathfrak C}|S_{2,n}(t)S_{3,n}(t)|\,dt
 \ll_\epsilon n^{1+\epsilon}T
       \left(\frac1{B_1}+\frac{B_2}{nG}\right). \tag{14}
$$
把分母按 $s\asymp R$ 分盒，再按 $g=(s,n)$ 分组。固定 $g\mid n$ 的既约中心在圆上相距至少 $g/(4R^2)$，因为交叉分子是 $g$ 的非零倍数。固定任一偏移 $\beta$，加性大筛给平移中心上每个多项式的平方和至多 $O((n+R^2/g)\lVert S_{i,n}\rVert_2^2)$，其中原乘积频率位于 $[1,n]$。对 $|\beta|\le T/(nR)$ 积分，比真实分母半径只放宽固定常数。由原 Parseval 界 $\lVert S_{i,n}\rVert_2^2\ll_\epsilon n^{1+\epsilon}$，用 Cauchy–Schwarz 结算乘积，再对 $g\mid n$ 及二分盒求和，得到 (14)。[B22 尾部归约受信源码](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/B22TerminalPrimeReduction.lean) · [Montgomery–Vaughan 大筛](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf)

例如取 $T\asymp n^{1/3}(\log n)^2$、$B_2\le n^{2/3}$、$B_1\ge n^{1/3+\delta}$、$G=n^\kappa$，有幂次节省 $n^{-\min(\delta,\kappa)+\epsilon}$。这覆盖原次弧共同 Dirichlet 尺度上的大公因子弧，只要分母与立方根之间有固定幂次余量。它保留逐点量词，也适用于系数仍受除数界的右高步长截断。分母贴近立方根时，(14) 的第一项仍可能是线性量级。

## 来源及范围

- 原题及父格的线上状态仍为开放。社区已验收的 Type2ClosePairDivisorMass 控制近余因子对。B22 尾部素数归约也已验收，其分母、公因子剔除保留固定目标。B23 自身的新验收结果已在第 6 节用于对接逐点余项。本文借用 Aquila 的带系数靶和能量办法，并沿用原移动二阶矩对锐边界的处理。[冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [父格](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3) · [近对证明](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/7187) · [B22 归约提案](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/7086)
- (1)–(2) 与 (14) 无条件。其余依赖见 (8)，其中使用公开的全部 Dirichlet L 函数的无零半平面。本文的渐近陈述为书面解析证明，等待独立审核。有限算术核验通过 16,512 个 Ramanujan 周期、8,256 个 Möbius 倍数模型、227,820 个非零平方差、1,665 个卷积重叠值、1,264 个步长截断的 CRT 配置（8,474 个逐项匹配）及所列指数比较。

**English summary.** The moving frozen minor-arc coefficient satisfies the unconditional additive-energy estimate (1), with all sharp bounds and the moving major arcs retained. This gives (2) on any translated and dilated list of squares. Under OpenAI's public $7/8$ zero-free theorem, a separate small-denominator analysis proves signed cancellation and a four-prime singular-series asymptotic simultaneously on the same square targets, with at most $O_\epsilon(X^{197/400+\epsilon})$ exceptions. This applies to primorial multiples of prime squares. The frozen pointwise estimate is still open.
