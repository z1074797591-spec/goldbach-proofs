# 原冻结积分在每个短窗的例外界与高步长的素数分母共振

令 $I(n)$ 为冻结 B23 次弧积分，保留原 $\Lambda$、Möbius 权和所有依赖 $n$ 的锐截断。记 $I_{>M}(n)$ 为在右权的短除数展开中仅保留 $dv>M=U\lfloor n^{111/256}\rfloor$ 的同一次弧积分。已验收的 B23 短步长定理逐点给出 $I-I_{>M}=o(n)$。[冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [短步长定理](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3-short-step)

**短窗定理。** 对任意固定 $\eta>0,\ K>0$，每个 $J\subset[X,2X]$、长度 $H\ge X^{4/9+\eta}$ 的区间都满足
$$
 \sum_{n\in J}|I(n)|^2\ll_{\eta,K} H X^2(\log X)^{-K}. \tag{1}
$$
采用 OpenAI 定理 1.1 的 Dirichlet $7/8$ 无零半平面，则存在 $c=c(\eta)>0$ 使右端可取 $O_\eta(HX^{2-c})$。两式均适用于 $I_{>M}$，也适用于用全圆替代冻结次弧。这里可以对全部整数求和。因而在每个这样的窗口内，后一个估计把超过 $X^{1-c/4}$ 的目标数控制在 $O_\eta(HX^{-c/2})$。原全带的倍增区间二阶矩在 $H<X^{2/3}$ 时单独不能推出这一密度结论。[前次全带二阶矩](https://github.com/z1074797591-spec/goldbach-proofs/blob/cf08acbc6ed6d95a9a869b103dfde1a0e49a71e6/research/notes/type2-b23-resumed/moving-cell-moment-and-primorial-targets.md) · [OpenAI 定理 1.1](https://github.com/openai/math/tree/main/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026)

**逐点反向检验。** 对每个充分大的 $n$，在立方根上方的素数分母次弧，原右侧高步长多项式的平方能量至少为常数乘 $n/\log n$。但在每个分母上先取既约分子的平均后，这个平均分量与原左权及目标相位相乘，所有这些弧的积分合计为 $O_\epsilon(n^{7/8+\epsilon})$。第 5、6 节给出弧的精确定义和估计。剩余是中心分子之间的波动与左权的相关。

**逐点删弧。** 采用同一 $7/8$ 输入，第 7 节式 (10) 对完整原格同时删去全部 $B<s\le n^{1/3+1/1024}$、$|s\beta|\le B(\log n)^D/n$ 的既约有理弧。分母可为合数，也允许与目标互素；此前按大公因子删弧在立方根处的界仍可能是线性量级。结合分母中段的加性大筛，这将同一精度下的逐点缺口推到 $n^{2/3-\gamma}$ 以上，其中 $\gamma>0$ 可任意固定。

## 1. 把短窗问题归结到第二带的局部平方积分

写 $L=\log X,\ e(t)=\exp(2\pi i t)$。只需考虑长度与 $X^{4/9+\delta}$ 可比的小窗，其中 $\delta=\min(\eta/2,1/100)$。较长的 $J$ 可等分为这一级别的区间。以下仍用 $H$ 指小窗的长度，因此 $H\ll X^{1/2}$。把小窗在 $U=\lfloor n^{1/16}\rfloor$ 和 $\lfloor n^{111/256}\rfloor$ 的跳点切开，共 $O(1)$ 段。即使某段很短，以下取样估计使用的尺度仍为 $H$。

在每段取一个整数 $N$ 冻结两侧系数，空段略去。对任一原带端点 $n^\lambda$，变化的整数因子不超过 $O(1+HX^{\lambda-1})$ 个，含这些因子的整数乘积至多 $O(X^{1-\lambda}+H)$ 个。改变乘积上限另涉及 $O(H)$ 个整数。$U,M$ 在段内固定。因 $\lambda\ge1/4$，每个多项式之差至多有 $O(X^{3/4}+H)$ 个系数，每个系数为 $O_\epsilon(X^\epsilon)$，对右高步长截断也成立。Parseval 与 Cauchy–Schwarz 给任意弧掩膜上逐点积分替换误差 $O_\epsilon(X^{7/8+\epsilon})$。每侧冻结多项式的平方范数 $\ll X L^{C_0}$，来自固定阶除数函数的平方矩。

冻结的宽弧补集仍依赖 $n$。像前次移动二阶矩证明一样，用段内最大的分母和半径覆盖所有宽弧。因分数间距，这些既约中心的覆盖弧两两不交（圆周零点只取一次）。覆盖内按中心分母及距离 $|st-b|$ 分别排列秩，覆盖外另用固定掩膜。两个前缀条件分别作有限循环 Fourier 展开，在每个频率上先对端点取上确界，系数绝对和各 $\ll L$。于是只需处理固定掩膜 $|W|\le1$。两次截断的外部标量可随 $n$ 变化，用逐频上界和 $\ell^2$ 三角不等式支付 $O(L^2)$；弧边界零测。此处分离弧时保留第二带的原算术系数。

设 $S$ 为冻结第二带，$T$ 为冻结第三带或其高步长部分。由对偶性，
$$
 \sum_{n\in J}|\widehat{WST}(n)|^2
 \ll H\|T\|_2^2 \sup_\theta \int_{\|\alpha-\theta\|\le1/H}|S(\alpha)|^2\,d\alpha. \tag{2}
$$
确实，令 $K_z=\sum_{n\in J}z_n e(-n\alpha)$，$\sum |z_n|^2=1$。去掉一个公共调制后，$\|K_z'\|_2\ll H$（导数指调制后的多项式），$\|K_z\|_2=1$。把圆分成长度与 $1/H$ 可比的小区间，用每段 $|K_z|^2$ 的平均值及导数积分控制其上确界；求和得 $\sum_{\rm bins}\sup |K_z|^2\ll H$。再对 $\int WSTK_z$ 用 Cauchy–Schwarz 即得 (2)。

## 2. 非小分母中心的局部能量

令 $R=L^B$（无条件版本）或 $R=X^\rho$（幂次版本）。$B$ 可按所需对数节省取得足够大，固定 $\rho>0$ 将按 $\delta$ 取得足够小。Dirichlet 逼近阶取 $\lfloor H/R\rfloor$，给出既约 $b/s$，满足 $s\le H/R,\ |\theta-b/s|\le 2R/(sH)$ 且 $|\theta-b/s|\le s^{-2}$。

用物理窗口的 Plancherel 估计
$$
 \int_{\|\alpha-\theta\|\le1/(4h)} |S(\alpha)|^2\,d\alpha
 \ll h^{-2}\int_{\mathbb R}
 \left|\sum_{x<m\le x+h} u_m e(m\theta)\right|^2dx,\qquad S=\sum_m u_m e(m\alpha). \tag{3}
$$
这由长度 $h$ 的区间指示的 Fourier 变换在所示中心频带模长 $\gg h$ 得到，应用实线 Plancherel 后周期延拓 $S$。

若 $s>R$，取 $h=H/4$。对 $a\asymp A$ 的第二带盒写 $m=av,\ v\le N/a,\ v>U$，$P\asymp X/A$ 为统一上界尺度。外侧 Cauchy–Schwarz 付 $\sum|w_U(a)|^2\ll A L^3$，再展开 $v,v'$ 并积分 $x$。相交长度恰为 $(h-a|v-v'|)_+$。当 $j=|v-v'|>0$ 时，仍允许的 $a$ 是原盒与 $a\le N/\max(v,v')$ 的交集，三角权单调。对 $a$ 求几何和及分部求和，单对贡献的模 $\ll h\min(A,\|j\theta\|^{-1})$。每个 $j$ 的 $v,v'$ 权和 $\ll P L^2$。零差另付 $O(h A P L^2)$，此项在外侧 Cauchy 因子以内。由既约逼近的长度 $s/2$ 分块间距估计，(3) 的右边逐盒为
$$
 \ll L^{C_1}\frac{X}{h}
 \left(A+\sum_{1\le j\ll h/A}\min(A,\|j\theta\|^{-1})\right)
 \ll XL^{C_2}\left(\frac A h+\frac{s}{h}+\frac1s+\frac1A\right). \tag{4}
$$
盒数只花固定次对数。$X^{1/4}\ll A\ll X^{1/3}$ 且 $R<s\le H/R$，故 (4) 给所需的任意对数节省或固定幂次节省。

## 3. 小分母中心的短素数均值及主项

若 $s\le R$，整个待估区间包含在以 $b/s$ 为中心、半径 $(2R+1)/H$ 的弧内。在 (3) 换用 $\theta=b/s,\ h=H/(16R)$。令 $Z=X^{1-\delta/10}$。在 $Z\le x\le N-h$ 中，第二带所有 $a$ 均满足 $x/a>U$，且乘积窗口完全位于原上限内。低端 $-h\le x<Z$ 和高端 $N-h<x\le N$ 对 (3) 的贡献 $\ll (Z+h)L^{C_3}$，因为任意截短的窗口内系数绝对和
$\ll L\sum_a\tau(a)(h/a+1)\ll hL^{C_4}$。这里 $h\gg X^{1/3}$。其余 $x$ 没有支撑。

固定 $a$，按 $x/a\asymp V$ 二分起点，长度 $\ell=h/a$。对充分小的 $\rho$（或任一固定 $B$），一致有 $V^{1/6+\nu}\le\ell\le V$，可取 $\nu=\delta/4$。这是因为 $a\le O(X^{1/3})$，故 $a(X/a)^{1/6}\ll X^{4/9}$，而 $x\ge Z\gg H$。$V\gg X^{2/3-\delta/10}$。小分母上的目标模型是
$$
 \sum_{x/a<v\le(x+h)/a}\Lambda(v)e(bav/s)
 \quad\longmapsto\quad
 \frac{c_s(a)}{\varphi(s)}\,\frac h a . \tag{5}
$$
无条件时，Koukoulopoulos 定理 1.2 给每个 $s\le L^B$ 和每个固定 $\ell$ 的短区间素数定理，以所有约化类取最大值的 $L^1([V,2V])$ 误差为 $O_D(V\ell L^{-D})$，$D$ 任意。其模数和各项非负，$Q=L^B$ 满足该定理的 $Q^2$ 上界。逐类平凡界 $O(\ell L)$ 升至 $L^2$，将至多 $s$ 类之和的代价并入对数预算。原 $\Lambda$ 中的高素数幂在任一长度 $\ell$ 的窗口总权 $\ll(\ell/\sqrt V+1)L^2$，由逐指数的整数幂间距得到。余下真素数均大于 $s$。主项来自单位类的完整和 $c_s(a)$。[Koukoulopoulos，定理 1.2](https://arxiv.org/pdf/1405.6592#page=3)

第 4 节给幂次版本。两种情形下，将 (5) 的单个 $a$ 的误差换回 $x$ 变量，用 $dx=a\,dy$，并对二分起点求和。其 $L^2(dx)$ 范数至多为 $\sqrt X(h/a)$ 乘任意负次对数，或乘 $X^{-c_1}$。由 Minkowski 和 $\sum_a|w_U(a)|/a\ll L^2$，所有 $a$ 的总误差在 (3) 给相同类型的节省。

尚需对 (5) 的模型按 $a$ 带符号求和。令 $\mathcal A=(A_0,A_1]$ 为冻结第二带。利用 $s^{-1}\sum_{j\bmod s} c_s(dj)/\varphi(s)=1_{s\mid d}$，对每个 $d\le U$ 的调和和分部求和，得到
$$
 \sum_{a\in\mathcal A}\frac{w_U(a)c_s(a)}{a\varphi(s)}
 =-\log(A_1/A_0)\sum_{\substack{d\le U\\s\mid d}}\frac{\mu(d)}d
       +O(sU/A_0). \tag{6}
$$
误差来自周期和的前缀偏差 $O(s)$。非平方自由 $s$ 的主和为零；平方自由时等于 $\mu(s)/s$ 乘 $\sum_{j\le U/s,(j,s)=1}\mu(j)/j$。对 $s\le L^B$，后一个前缀有任意对数节省。具体地，把互素限制写为 $\mu(j)/j$ 与只支撑于 $s$ 的素因子所生成整数的 $1/k$ 的卷积。$k\le(U/s)^{1/2}$ 用经典 Mertens 前缀，$k$ 的调和和至多 $s/\varphi(s)$。其余 $k$ 用固定如 $1/4$ 次 Rankin 权，有限积 $\prod_{p\mid s}(1-p^{-3/4})^{-1}\ll_\epsilon s^\epsilon$。幂次版本由 $7/8$ 得到互素前缀 $O_\epsilon((U/s)^{-1/8+\epsilon}s^\epsilon)$，因无穷和为零，可对普通 Möbius 的幂次前缀部分求和，再用同一有限乘积卷积。注意 $sU/A_0$ 也有幂次节省。主项乘 $h$ 后代入 (3)。至此在整个圆上都取得 (2) 所需的局部能量界。[先前对受限 Möbius 前缀的移线证明](https://github.com/z1074797591-spec/goldbach-proofs/blob/a38934d2df4b32da0f7f44304a2a8f19c6de6fc3/research/notes/type2-b23-resumed/prime-dispersion-twisted-characters-and-dilations.md)

## 4. 用固定无零带把短区间均值改为幂次节省

这里只使用 OpenAI 的无零半平面和经典 Dirichlet 零点密度定理。设 $0<\nu\le1/50,\ V^{1/6+\nu}\le\ell\le V,\ s\le V^{\nu/1000}$。对模 $s$ 的任一角色，
$$
 \int_V^{2V}\left|\sum_{y<v\le y+\ell}\Lambda(v)\chi(v)
                  -1_{\chi=\chi_0}\ell\right|^2dy
 \ll_\nu V\ell^2 V^{-\nu/16}. \tag{7}
$$
诱导角色只需增删模素因子上的素数幂，总误差 $O(\log^2(sV))$。对相应本原角色取高度 $T_0=V^{1+\nu/8}/\ell$，可在 $[T_0,T_0+O(1)]$ 选通常显式公式的良好高度 $T$，或用对称截断式。在 $V\le y\le3V$ 处，两个端点相减，除零点和与主项外误差 $O((V/T+1)\log^{O(1)}(sV))$。经典尖截断中的最近整数项由 $O(\log V)$ 控制；端点无关的常数相减消掉。固定无零带亦由函数方程排除靠近零的非平凡零点。[Koukoulopoulos，《The Distribution of Prime Numbers》，显式公式](https://dms.umontreal.ca/~koukoulo/documents/publications/primes.pdf#page=125)

每个零点项的差为 $\int_0^\ell (y+v)^{\rho'-1}dv$。对 $v$ 用 Cauchy–Schwarz。在 $y+v\asymp V$ 上以光滑非负权控制均方，按 $\log((y+v)/V)$ 两次分部积分，零点对的核由 $O((1+|\gamma-\gamma'|)^{-2})$ 控制，常数对实部一致。每个单位高度区间内零点数 $\ll\log(s(T+2))$，所以归一于 $V\ell^2$ 的贡献至多为
$$
 O\!\left(\log^{O(1)}(sV)\sum_{|\gamma|\le T} V^{-2(1-\Re\rho')}\right).
$$
实部低于 $1/2$ 者用总数 $O(T\log(sT))$。对其余零点使用本原角色混合密度界 $N(\sigma,T,\chi)\ll_\nu (s^2T)^{(12/5+\nu/10)(1-\sigma)}\log^{O(1)}(sT)$。此式可由包含该角色的非负总和界取出。$s^2T\ll V^{5/6-7\nu/8+2\nu/1000}$，该指数乘 $12/5+\nu/10$ 至多为 $2-\nu$。按 $1/\log V$ 宽的实部分段，在每段上抵消 $V^{-2(1-\sigma)}$ 后留下 $V^{-\nu(1-\sigma)}$。无零半平面给 $1-\sigma\ge1/8-O(1/\log V)$，故对数损失可吸收进 (7)。截断误差平方的相对量也小于此预算。[经典混合密度界 (1.2) 及 Montgomery、Huxley 原始出处](https://arxiv.org/pdf/1405.6592#page=2)

在单位群展开 $e(bav/s)$，角色系数绝对和 $\le\sqrt{\varphi(s)}$，主角色系数为 $c_s(a)/\varphi(s)$。非单位的素数幂仍只花固定次对数。因此 (7) 在 (5) 的 $L^2$ 范数上给相对节省 $V^{-\nu/32}\sqrt s$，是固定负幂。取 $0<\rho\le\nu/4000$ 即满足第 2、3 节所用的全部余量。把所得局部界代入 (2)，缩小正的节省指数以支付分离、盒数和冻结误差，得 (1) 的幂次版。这一版本仍允许每个短窗有少数例外。

## 5. 立方根以上的素数分母确有高步长共振

令 $B=\lfloor n^{1/3}\rfloor,\ C_+=\lfloor n^{2/3}\rfloor,\ V(\beta)=\int_0^n e(\beta x)\,dx$。取素数 $2B<s\le4B$，$|\beta|\le 1/(100n)$。记 $A_s(F)=\varphi(s)^{-1}\sum_{b\bmod s}^* F(b/s+\beta)$。对原第三带 $S_3$ 和它的高步长部分，任给固定 $K$ 均有
$$
 A_s(S_3)=-V(\beta)/s+O_K(n/(s\log^K n)),\qquad
 A_s(S_{3,>M})=-V(\beta)/s+O_K(n/(s\log^K n)). \tag{8}
$$
此节无条件。素数模的分子平均等于 $s/(s-1)$ 乘频率被 $s$ 整除的子和，减去原多项式在 $\beta$ 的值除以 $s-1$。原 $S_3(\beta)\ll_K n(\log n)^{-K}$：固定余因子 $v$，在 $c\asymp C$ 的任意子区间展开 $w_U(c)$，前缀 $\ll_K C(\log n)^{-K}+U$，一次分部求和支付 $O(1)$，随后对 $v\le n/C$ 求和及二分。

当 $s\mid c$ 时写 $c=sk,\ k\le T_s=\lfloor C_+/s\rfloor$。由于 $s>U$ 且 $s>B$，权成为 $W(k)=-\sum_{d\mid k,d\le U}\mu(d)$，包括 $W(1)=-1$。对每个 $k$ 在 $v\le n/(sk)$ 用经典素数定理和 Abel 求和，得到 $V(\beta)/(sk)$，误差 $\ll_K (n/(sk))(\log n)^{-K}+U\log n$，最后一项支付原下限。利用
$$
 \sum_{k\le T_s}\frac{W(k)}k=-1+
 \sum_{\ell\le T_s/U}\frac1\ell
       \sum_{U<d\le T_s/\ell}\frac{\mu(d)}d=-1+O_K((\log n)^{-K})
$$
得到 $-V(\beta)/s$。此处用 $\mu*1=1_{\{1\}}$，且可提高 Mertens 前缀的对数预算。当 $s\mid v$ 时，因 $s^2 B>n$ 只有 $v=s$。用同一个带符号 $c$ 前缀，在排除 $s\mid c$ 时另用 $O_\epsilon(n^\epsilon n/s^2)$ 的倍数计数（$c\le n/s$）。合计误差 $\ll_K n/(s\log^K n)$。

为计算 $S_{3,\le M}$ 的分子平均，固定 $d\le U$、$\Lambda(v)\ne0,\ dv\le M$，令 $c=dj$。若 $s\nmid v$，$j$ 上的周期因子 $(s1_{s\mid j}-1)/(s-1)$ 在任一段上的和为 $O(1)$。乘 $e(\beta dvj)$ 后总变差仍 $O(1)$。所有 $(d,v)$ 合计 $O(M\log^{O(1)}n)$，比 $n/s$ 小一个固定幂。若 $v=s$，因 $sU<M$，全部原 $d$ 都保留，用上段的 $c$ 前缀即可。故低步长分子平均 $\ll_K n/(s\log^K n)$，得到 (8)。

以上各弧位于原次弧内，因为任一分母 $q\le B$ 都有 $\|qb/s\|\ge1/s$，允许偏移与冻结半径的和为 $o(1/s)$。不同既约中心间距 $\gg B^{-2}\gg 1/n$。$\lvert V(\beta)\rvert\gg n$。Jensen、素数定理及每弧长度给并集 $\mathcal P$ 上
$$
 \int_{\mathcal P}|S_{3,>M}|^2\gg n/\log n,\qquad
 \int_{\mathcal P}|S_{3,>M}|^4\gg n^{7/3}/\log n. \tag{9}
$$
同式适用于完整第三带。因此在这批深弧上，单独对真实右高步长因子作平方能量估计，无法取得固定幂次节省。

## 6. 素数分母平均分量的逐点抵消

令 $F_s(\beta)=A_s(S_{3,>M})$。将每个素数分母上的右因子替为 $F_s$ 后，原左因子与原目标相位的积分之和是 $O_\epsilon(n^{7/8+\epsilon})$。事实上 $|F_s|\ll n/s$。写 $u_m$ 为原第二带系数，固定 $\beta$ 的左分子和精确等于
$$
 s\sum_{m\equiv n\bmod s}u_m e(\beta m)-\sum_m u_m e(\beta m).
$$
对 $s\nmid n$ 提出单位群主角色。乘 $|F_s|$ 并积分后，主角色与第二项合并的误差逐 $s$ 至多为 $O_\epsilon(n^{1+\epsilon}/s^2+n^{1/3+\epsilon}/s)$，因为 $s>B$，非单位项只能由形如 $s^k$ 的余因子产生，除数变量至多 $B$。$s\mid n$ 的 $O(1)$ 个素数用同一非单位项计数及总量除以 $s$ 即足。

非主项的积分总量由下式控制。左除数取 $a\asymp A$、余因子取 $v\le P\asymp n/A$，保留 $v>U$。一次 Abel 求和支付 $1+n|\beta|=O(1)$。把乘积前缀在半整数端点用 Perron 分离，积分核的绝对质量 $O(\log n)$，对每个 $s$ 的不同端点亦一致。素数模的非主角色均本原。用乘法大筛和 Cauchy–Schwarz，逐盒预算为
$$
 \ll_\epsilon \frac{n^\epsilon}{B}
       \sqrt{(A+B^2)(P+B^2)AP}
 \ll_\epsilon n^\epsilon(n/B+A\sqrt P+P\sqrt A+B\sqrt n).
$$
$A\gg n^{1/4},\ A\ll n^{1/3}$ 给所称 $7/8$。总估计保留了真实目标 $n$。右因子的分子波动需要另行估计。

## 7. 完整原格可逐点删去立方根附近的所有分母

以下使用 OpenAI 的 $7/8$ 输入。设 $D$ 固定，$B<s\le n^{1/3+1/1024}$，记 $\mathcal C$ 为所有既约 $b/s$、$|s\beta|\le B(\log n)^D/n$ 的弧并集，$\alpha=b/s+\beta$。有
$$
 \left|\int_{\mathcal C} S_{2,n}(\alpha) S_{3,n}(\alpha)e(-n\alpha)\,d\alpha\right|
 \ll_{D,\epsilon} n^{1-1/4096+\epsilon}. \tag{10}
$$
两侧皆为原 $\Lambda$、完整原带。本式对弧内两侧乘积保留符号。不同弧互不相交，也与冻结宽弧不交，因为间距检验中两半径乘以两分母后的总和 $\ll_D n^{-1}B n^{1/3+1/1024}(\log n)^{O_D(1)}=o(1)$（对冻结弧把对数指数至少取 2）。

**左非主角色平方和。** 写 $s\asymp R,\ a\asymp A,\ P\asymp n/A$。下述 $n^\epsilon$ 可吸收有限次对数和除数重数。按 $g=(a,s)$、$m=s/g$、$a=gj$ 分层，$\gcd(j,m)=1$。非单位余因子 $v$ 是模素因子的幂，其对每个中心的总绝对贡献 $\ll_\epsilon A n^\epsilon$。其平方和 $\ll_\epsilon R^2 A^2 n^\epsilon$ 有固定幂次节省。对于单位余因子，在模 $m$ 的单位群展开 $e(bjv/m)$。其主角色部分与分子 $b$ 无关，记所有 $g$ 的主角色之和为 $P_s(\beta)$，最后再对左盒求和。直接绝对计数给
$$
 |P_s(\beta)|\ll_\epsilon n^\epsilon\sum_{\substack{g\mid s\\g\ll A}}
       \frac{(A/g)P}{\varphi(s/g)}\ll_\epsilon n^{1+\epsilon}/s.
 \tag{11}
$$
因主系数是 $\mu(m)/\varphi(m)$，这个不等式对 $m=1$ 也适用。

对非主部分先用总乘积前缀及 Perron 分开两坐标。Abel 处理 $e(\beta av)$ 的费用为 $1+n|\beta|\ll_D(\log n)^{O_D(1)}$。模 $m$ 角色 $\chi$ 的本原导子记 $f$。对 $b$ 正交后，每角色平方权为 $|\tau_m(\chi)|^2/\varphi(m)\le f/\varphi(m)$，并有从模 $m$ 提升至 $s$ 的重复数 $\varphi(s)/\varphi(m)\ll_\epsilon g n^\epsilon$。此 Gauss 界由诱导 Gauss 和公式得出；其非零情形为 $m/f$ 平方自由且与 $f$ 互素。$g$ 之和先作除数型 Cauchy。固定 Mellin 参数后，短列为 $w_U(gj)$ 的非主角色扭曲，其前缀在原锐盒上界 $\ll_\epsilon n^\epsilon(A/g)^{7/8}$，包括诱导的单位掩膜。长列用 $\Lambda(v)$，可把模 $m$ 的角色替换为模 $f$ 的本原角色，误差 $O(\log^{O(1)} n)$。两项估计同时允许 Perron 高度 $n^{12}$ 的乘法扭曲。短列估计来自 $\sum_j w_U(gj)\chi(j)j^{-z}$ 的 $L(z,\chi)$ 因子与受限 Möbius 前缀，在 $7/8$ 右方移线，整个 $g$ 与截断 $U$ 一致。[短列与长列的扭曲估计 (1)–(4)](https://github.com/z1074797591-spec/goldbach-proofs/blob/a38934d2df4b32da0f7f44304a2a8f19c6de6fc3/research/notes/type2-b23-resumed/prime-dispersion-twisted-characters-and-dilations.md)

取 $G=A n^{-1/256}$。当 $g\le G$，先在短列取上述界，再在长列上用本原乘法大筛。对固定 $g,f$，$\sum_{m\asymp R/g,\, f\mid m} f/\varphi(m)\ll_\epsilon n^\epsilon$。因此固定 $g$ 的总平方预算至多
$$
 n^\epsilon g(A/g)^{7/4}\big(P+(R/g)^2\big)P .
$$
长列换本原的误差可吸收进 $(R/g)^2P$，空层略去。对 $g\le G$ 求和并除以 $n^2$，得到
$$
 \ll_\epsilon n^\epsilon\big((G/A)^{1/4}+R^2/(P A^{1/4})\big). \tag{12}
$$
若 $g>G$，在短列用 $n^\epsilon A/g$，在长列改用每个非主角色的前缀 $n^\epsilon P^{7/8}$。模 $m$ 的角色平方权之和 $\ll m$（由 Parseval 亦得）；求 $m\asymp R/g$ 并支付重复数。逐 $g$ 预算为 $n^\epsilon g(A/g)^2 (R/g)^2P^{7/4}$。对 $g>G$ 求和并除以 $n^2$ 得
$$
 \ll_\epsilon n^\epsilon (R/G)^2 P^{-1/4}. \tag{13}
$$
(12) 首项为 $n^{-1/1024}$，其次项至多 $O(n^{2/3+2/1024-3/4})$。(13) 的最坏情形在 $A\asymp n^{1/4}$，其指数至多 $2/3+2/1024+2/256-11/16<-1/1024$。综上，对每一公共偏移，
$$
 \sum_{s\asymp R}\sum_b^*
 |S_{2,n}(b/s+\beta)-P_s(\beta)|^2
 \ll_\epsilon n^{2-1/1024+\epsilon}.
$$
在此可将各 $P_s$ 按原左盒合并，个别分母的 $\beta$ 截断以正平方和的支撑限制处理。对不带主角色的余量，右多项式的加性大筛平方界为 $(n+O(R^2))n^{1+\epsilon}\ll n^{2+\epsilon}$。Cauchy–Schwarz 后按长度 $O((\log n)^{O_D(1)}/n)$ 的公共偏移积分，得 $O_\epsilon(n^{1-1/2048+\epsilon})$。

**左主角色乘右侧原同余偏差。** 可以先在完整原积分中删去两侧的高素数幂，代价 $O_\epsilon(n^{11/12+\epsilon})$，适用于任意可测弧集。直接证明为每侧受影响的整数乘积至多 $O(\sqrt{nB_i}\log n)$ 个，其中 $B_i\le n^{2/3}$ 是该侧除数上限，逐个除数对余因子的真素数幂计数即可。各系数 $\ll_\epsilon n^\epsilon$，用两次 Parseval 支付误差。前面的非主证明同样适用于余因子只取真素数。以下统一使用此版本，写 $v_k$ 为右乘积系数。

令 $E_d=\max_{z\le n}|\sum_{k\le z,\ k\equiv n\bmod d}v_k|$，则对于 $S\le 2n^{1/3+1/1024}$ 有
$$
 \sum_{d\le S}E_d\ll_\epsilon n^{1-1/256+\epsilon}. \tag{14}
$$
详述如下。若 $g=(d,n)>n^{1/32}$，用每个系数 $\ll_\epsilon n^\epsilon$ 及类长 $O(n/d)$ 求和，费用 $\ll_\epsilon n^{1-1/32+\epsilon}$。若右真素数 $q>U$ 整除 $g$，对应项逐模仍被同一类长控制，对 $q\mid n,\ q>U,\ q\mid d$ 求和为 $O_\epsilon(n^{15/16+\epsilon})$。其余情况下 $g\mid c$，写 $c=gj$，模 $s'=d/g$ 上的右端 $n/g$ 为单位。反向补回的 $q\mid g$ 也由同一费用吸收。此时得到 $j q$ 的锐前缀，$j\asymp J=C/g,\ q\le P'=O(n/C)$，$n^{1/3}\ll C\ll n^{2/3}$。

在约分主项，固定 $q$ 后 $j$ 只取一个区间及 $(j,s')=1$。展开 $w_U(gj)$ 中的平方自由短除数为 $u k,\ u\mid\operatorname{rad}(g),\ (k,g)=1$。通常倍数计数与受限 Mertens 前缀给
$$
 \Big|\sum_{j\in I,\ (j,s')=1}w_U(gj)\Big|
 \ll_\epsilon n^\epsilon\{J(U/g)^{-1/8}+U\}.
$$
对 $s'$ 的主角色权 $1/\varphi(s')$ 作调和和，对 $q$ 付 $P' n^\epsilon$，再对 $g\mid n$ 求和。因 $JP'\ll n/g$，第一项 $\ll n^{1+\epsilon}U^{-1/8}$，第二项 $\ll n^{2/3+1/16+\epsilon}$。

非主的本原导子 $f\le F_0=n^{1/64}$ 时，对 $q$ 用非主素数前缀界 $(P')^{7/8}n^\epsilon$，小导子总权 $\ll_\epsilon F_0 n^\epsilon$。可取 $P'\asymp n/C\gg n^{1/3}$。故该段逐 $g$ 的相对预算 $\ll_\epsilon n^{1/64-1/24+\epsilon}$。大导子用双线性乘法大筛及锐乘积前缀，逐 $g$ 的上界为
$$
 n^\epsilon\left(JP'/F_0+J\sqrt{P'}+P'\sqrt J+(S/g)\sqrt{JP'}\right).
$$
具体地，诱导单位条件在两列分别展开为 $d_1,d_2$ 的倍数，在 $f\asymp F$ 的导子层取 $n^\epsilon/(F[d_1,d_2])$ 为扩展模数权和。两列平方范数分别为 $n^\epsilon J/d_1,n^\epsilon P'/d_2$。半整数 Perron 后应用本原大筛，所得最弱的两除数权 $1/([d_1,d_2]\sqrt{d_1d_2})$ 可绝对求和。此处 $J\gg n^{1/3-1/32}$、$P'\gg n^{1/3}$，上述各项均在 (14) 预算内。盒数、$g\mid n$ 的个数及各次对数均已计入 $n^\epsilon$。[前次书面证明第 6 节的同一大筛预算](https://github.com/z1074797591-spec/goldbach-proofs/blob/a38934d2df4b32da0f7f44304a2a8f19c6de6fc3/research/notes/type2-b23-resumed/additive-energy-and-square-targets.md)

因 $P_s(\beta)$ 独立于分子，右侧的完整分子和带 $e(-nb/s)$ 时是 $\sum_k v_k e(k\beta)c_s(k-n)$。用 $c_s(l)=\sum_{d\mid(s,l)}d\mu(s/d)$ 和 Abel 求和，其模 $\le (1+2\pi n|\beta|)\sum_{d\mid s}dE_d$。再用 (11)、每弧宽度和 $\#\{s\asymp R:d\mid s\}\ll R/d$（$d\ll R$）得总贡献 $\ll_\epsilon n^\epsilon\sum_{d\ll R} E_d$。结合 (14) 得 (10)。此处使用的是原右权的符号；第 5 节右高步长权的下界和第 6 节对其均值的结算各有独立的适用范围。

**延伸与剩余。** 取 $0<\gamma<1/3-1/1024$。对 $n^{1/3+1/1024}<s\le n^{2/3-\gamma}$，在 $s\asymp R$ 的同半径弧上，两侧加性大筛直接给绝对积分 $\ll_{D,\epsilon} n^{1+\epsilon}B(1/R+R/n)$。整个弧并集也有此绝对上界的盒和。取 $D=2$，从原次弧中去掉 $B<s\le n^{2/3-\gamma}$ 的所有上述弧，余集记作 $\mathcal E_n$。它们与原冻结宽弧不交，因为半径和乘两分母为 $O(n^{-\gamma}\log^2 n)$。两次删弧的交叠部分由后段的绝对估计支付。遂有
$$
 I(n)=\int_{\mathcal E_n}S_{2,n}(\alpha)S_{3,n}(\alpha)e(-n\alpha)\,d\alpha
 +O_{\gamma,\epsilon}\!\left(n^{1-\min(\gamma,1/4096)+\epsilon}\right). \tag{15}
$$
对余集中每一点，以 $\lceil n/(B\log^2 n)\rceil$ 为阶作 Dirichlet 逼近。分母 $s\le B$ 被原冻结宽弧排除，$B<s\le n^{2/3-\gamma}$ 被本次删弧排除。因此该逼近的分母一定在 $(n^{2/3-\gamma},\,\lceil n/(B\log^2 n)\rceil]$。被删弧的总测度仅为 $O(n^{-\gamma}\log^2 n)$；(15) 解决的是这些有理中心对固定系数的贡献，余集仍需带符号估计。

有限复核覆盖短窗口相交长度、Möbius 调和恒等式、Ramanujan 投影以及约分后单位群主系数。式 (12)–(13) 在两端指数用有理数核算。这些计算只核对有限恒等式和指数算术。社区另已合入李–刘谱假设的核查，所讨论的全称谱假设及其反例属于另一算子；本证明使用的输入见第 3–4 节。[社区核查 #7363](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/7363)

**English summary.** The original moving B23 coefficient has a log-saving mean square in every interval of length at least $X^{4/9+\eta}$. OpenAI's Dirichlet zero-free half-plane upgrades that local bound to a power saving. On cube-root prime-denominator arcs the verified high-step remainder has substantial right-hand square mass for every target. Its numerator average can nevertheless be subtracted pointwise. For the complete original cell, a conductor estimate and the signed right-hand residue-class sums remove all cube-root shoulder denominators in (10), including composite denominators with small common factor with the target. The full frozen tail remains open.
