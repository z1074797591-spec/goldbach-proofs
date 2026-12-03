# 连续 Farey 平均给出模数光滑的倒数谱

作者 / Author **z1074797591-spec**。研究笔记 / Research note。适用范围、输入、未闭合处及与前文关系见正文和索引。

2026-12-02。以下保留原 B23 固定目标 $n$、锐截断和真实 $\Lambda$、Möbius 权。记 $F=S_{2,n}S_{3,n}e(-n\cdot)=\sum_{|m|\le n} C_n(n+m)e(m\cdot)$，$P_q=\sum_{a\bmod q}^{*}F(a/q)$。此前的 Farey 阶数平均已经把交叠权频率截到 $n^{1/8}$，但有限谱的权含随模数变化的相位。本篇改用连续阶数平均及 $t=s/q$，给出同一截断下模数光滑的权，并单独估计倒数谱的目标近频。[上次归约](2026-12-02-Type-II-Farey阶数平均与八分之一次谱.md) · [原冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1)

## 1. 连续平均的精确交叠权

令 $\delta=W/n$ 为冻结的规一化半径，$Q=\lfloor1/\delta\rfloor$，$L=\lfloor n^{2/3-1/48}\rfloor$，$D=\lfloor Qn^{-1/96}\rfloor$。取固定非负 $p_0\in C_c^\infty((1,2))$，积分为一，$p(x)=Q^{-1}p_0(x/Q)$，$u(x)=p(x)/x$ 在支撑外延拓为零。$g(v)=g_0(v/D)$，其中 $g_0$ 光滑非减，在 $v/D\le1$ 为零，在 $v/D\ge2$ 为一。沿用 $A_{\le L}(a)$ 表示既约分母至 $L$、归一化半径 $a$ 的弧并，定义
$$
 J_* = \int_{\mathbb R}p(x)\int_{A_{\le L}(1/x)^c} F(\alpha)\,d\alpha\,dx.
$$
固定实数 $x\in[Q,2Q]$，以 $\lfloor x\rfloor$ 为 Farey 阶数。对约分中心，这些半径 $1/(xq)$ 的弧覆盖全圆，正长度交叠只有相邻中心。相邻分母为 $q,s$ 当且仅当既约、$q,s\le x$、$q+s>x$，且左中心为 $-\bar s/q$。交叠长度为 $(q+s-x)/(xqs)$。用之前的几何和加性大筛删掉较小分母至 $2D$ 的交叠，并把弧及交叠积分替换为中心求积。上述误差对 $x\in[Q,2Q]$ 一致，合计为 $O_\varepsilon(n^{1-1/48+\varepsilon})$。因此
$$
 J_* =\sum_{q>L}\frac2q\left(\int_q^\infty u(x)\,dx\right)P_q
 -\sum_{q,s\ge1\atop(q,s)=1} B(q,s)F(-\bar s/q)
 +O_\varepsilon(n^{1-1/48+\varepsilon}),\tag{1}
$$
其中对任意实 $q,s>0$ 定义
$$
 B(q,s)=\frac{g(q)g(s)}{q s}\int_{\max(q,s)}^{q+s}(q+s-x)u(x)\,dx.\tag{2}
$$
在 $s\le0$ 处令 $B=0$。式 (2) 由单阶数交叠区间 $\max(q,s)\le x<q+s$ 直接积分，包含阶数整数跳点。有限覆盖见受信模块。[Farey 覆盖与相邻中心](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/FareyComplementQuadrature.lean) · [求积与失衡交叠大筛](2026-12-02-Type-II-Farey交叠与固定目标除数切换.md)

原冻结积分与 $J_*$ 有如下**精确**关系。保留 $J_*$ 作为无条件估计的对象时，不需要任何素数零点假设。
$$
 I_{23}(n)-J_*=
 \int p(x)\int_{A_{\le L}(1/x)} F\,d\alpha\,dx
 -\int_{A_{\le B}(\delta)}F\,d\alpha.\tag{3}
$$
这里式 (3) 的 $B=\lfloor n^{1/3}\rfloor$ 是原宽弧的分母帽。前篇的完整宽弧书面估计对 $w\ll B(\log n)^2/n$ 的常数宽度变化一致。再采用先前立方根肩部估计所用的 Dirichlet $7/8$ 输入，按各分母无关乎分子的偏移截断，可把 $B<q\le L$ 的贡献控制为固定幂次误差。于是对原完整两带，依赖这些现成解析输入时，式 (3) 为任意对数节省。未使用这些输入时，式 (3) 保留原边界的有符号修正。[完整原宽弧估计](https://github.com/z1074797591-spec/goldbach-proofs/blob/acae205dfb915b1e03f55712fcf5e43b378e0fe7/research/notes/type2-b23-rounds-11-18/round-12.md) · [立方根肩部与式 (15)](https://github.com/z1074797591-spec/goldbach-proofs/blob/041eaf76ae774083bce1576aab7359b67fb4f191/research/notes/type2-b23-resumed/short-windows-and-high-step-resonance.md)

## 2. 用 $s/q$ 固定导数折点

设 $G(q,t)=B(q,qt)$。作一次仿射代换，得到
$$
G(q,t)=g(q)g(qt)\begin{cases}
 t\int_0^1(1-y)u(q(1+t y))\,dy,&0<t\le1,\\
 t^{-1}\int_0^1(1-y)u(q(t+y))\,dy,&t\ge1.
\end{cases}\tag{4}
$$
两侧在 $t=1$ 的值相同。$\partial_t$ 的跳变量是 $-g(q)^2p(q)/q$，因为下端点从 $q$ 变为 $qt$，边界项给 $-g(q)^2u(q)$。折点的参数位置与 $q$ 无关。式 (4) 还给有效支撑 $q,qt\le2Q$、$q+qt\ge Q$。

令 $K=\lfloor n^{9/16-1/96}\rfloor$、$\lambda=K/Q$。用半宽 $\lambda/2$ 的固定光滑偶核对 $t$ 卷积，乘一只在 $|t-1|\le2\lambda$ 有效、在 $|t-1|\le\lambda$ 为一的光滑切换函数，以平滑值替换 $G$ 在折点附近的值，记所得为 $G_s$。只在 $q\ge Q/4$ 使用此替换，可乘一个对 $q\ge Q/2$ 为一、对 $q\le Q/4$ 为零的光滑函数。${q\le Q/2}$ 的折点处 $u(q)=0$，其邻近没有需要修补的跃变，因 $p_0$ 的支撑与 1 有固定距离。无论是否需要替换，改变量支持于 $q\asymp Q$、$|s-q|\ll K$，且逐点为 $O(K/Q^3)$，由 $G$ 在 $t=1$ 附近的 Lipschitz 界 $O(Q^{-2})$ 得出。

改变量在真实倒数点上的总代价仍为 $O_\varepsilon(n^{1-1/96+\varepsilon})$。写 $s-q=v$，按 $|v|\asymp V\le O(K)$ 分盒并分正负。对单位 $s$ 有 $v\ne0$。相位点 $-\bar v/q$ 距某个既约分母为 $|v|$ 的分数至多 $1/(q|v|)$，固定该分数时 $q$ 落在模 $|v|$ 的一个类。所以每个中心有 $O(1+Q/V)$ 个样点，任选代表仍有 $\gg V^{-2}$ 的间距。大筛给 $O_\varepsilon((1+Q/V)(n+V^2)n^{1+\varepsilon})$ 的绝对样值和。另有 $O(QV)$ 对，且真多项式的逐点几何和预算在 $q\asymp Q$ 给 $|F|\ll_\varepsilon n^{37/24+\varepsilon}$。两界在 $V\le\sqrt n$ 取小给 $O_\varepsilon(Qn^{85/48+\varepsilon})$，在 $\sqrt n<V\ll K$ 直接用大筛给同界。乘 $K/Q^3$ 即为所称误差。[原真权逐点几何和界，式 (1)](2026-12-02-Type-II-Farey阶数平均与八分之一次谱.md) · [加性大筛](https://doi.org/10.1112/S0025579300004708)

## 3. 模数光滑的 Fourier 系数

定义 $w_h(q)=\int_{\mathbb R}G_s(q,t)e(-ht)\,dt$，使相位完全独立于 $q$。记 $D_q=q\partial_q$。对任意固定 $j\ge0$，由式 (4) 有
$$
 \|D_q^jG_s\|_{L^1(dt)}\ll_j Q^{-2},\qquad
 \|\partial_t^a D_q^jG_s\|_{L^1(dt)}\ll_{a,j} Q^{-2}(Q/K)^{a-2}\quad(a\ge2).\tag{5}
$$
具体地，$q<Q/4$ 时有效 $t\asymp Q/q$，$t^{-1}\ll q/Q$，$g(qt)=1$，每一 $t$ 导数多得 $q/Q$，支撑长 $O(Q/q)$。$q\ge Q/4$ 时 $t$ 有界，除 $g(qt)$ 的起始过渡和 $t=1$ 外各定阶导数为 $O_{a,j}(Q^{-2})$。在 $t\asymp D/q$ 处，式 (4) 的上支有因子 $t$，乘导数代价 $(q/D)^a$ 和区间长度 $O(D/q)$，给 $O_{a,j}(Q^{-2}(q/D)^{a-2})$。在 $|t-1|\ll\lambda$，对 Lipschitz 函数作卷积和切换，$a$ 阶导的 $L^1$ 代价为 $O_{a,j}(Q^{-2}\lambda^{2-a})$。这些界同样适用于 $D_q^j$，因为接口 $t=1$ 和切换函数都不随 $q$ 变，$D_q$ 作用于 $g(qt)$ 也只给同尺度光滑截断。$D\gg K$，合并即得 (5)。

因此对全部 $q>D$ 有
$$
 |D_q^j w_h(q)|\ll_j \frac{Q^{-2}}{1+h^2},qquad
 |D_q^j w_h(q)|\ll_{a,j}Q^{-2}(Q/K)^{a-2}|h|^{-a}\quad(h\ne0,\ a\ge2).\tag{6}
$$
在整数模 $q$ 上，周期化权 $\sum_{s\equiv r\,(q)}G_s(q,s/q)$ 的 Fourier 系数恰为 $\sum_{\ell\in\mathbb Z} w_{h+\ell q}(q)$，由 Poisson 求和或光滑周期化的 Fourier 展开得到。$|h|\le q/2$ 时，$\ell\ne0$ 的和为 $O(Q^{-2}q^{-2})$。将此误差对 $h$ 求和，再用 $\sum_{q,a}^*|F(a/q)|\ll_\varepsilon Q^2 n^{1+\varepsilon}$，得 $O_\varepsilon(n^{1+\varepsilon}/D)$。在 $H=\lfloor n^{1/8}\rfloor$ 时 $Q/(K H)\ll n^{-1/96}$，(6) 的 Fourier 尾可以取任意幂次节省。

定义
$$
 \gamma(q)=\frac2q\int_q^\infty u(x)\,dx-w_0(q).
$$
$\gamma$ 是 $q$ 的光滑函数，$q\ge L$ 时 $|\gamma(q)|\ll(Qq)^{-1}$。可把下限 $q>L$ 换成从 $L$ 到 $2L$ 的光滑切换，改变部分的整弧中心和绝对值由大筛界 $O_\varepsilon(n^{1+\varepsilon}L/Q)$ 结算。倒数谱 $h\ne0$ 中的 $m=0$ 给 Ramanujan 和 $c_q(h)$，因 $\sum_{h\ge1}|c_q(h)|h^{-2}\ll_\varepsilon q^\varepsilon$，全体模数乘原 $|C_n(n)|\ll_\varepsilon n^{1+\varepsilon}$ 后是 $O_\varepsilon(n^{1+\varepsilon}/Q)$。于是有无条件式
$$
 J_* =\sum_{q>L}\gamma(q)P_q
 -\sum_{q>D}\sum_{0<|h|\le H}w_h(q)
       \sum_{0<|m|\le n} C_n(n+m)S(h,-m;q)
 +O_\varepsilon(n^{1-1/96+\varepsilon}).\tag{7}
$$
与仅对 $q$ 逐点约束的短倒数谱归约相比，式 (6) 给出各阶 $q\partial_q$ 的一致上界，且零频权也为光滑函数。可对模数作分部求和而无需为 $e(-h s/q)$ 付快速振荡的代价。

## 4. 独立结算倒数谱的目标近频

记 $E(N)^2=\sum_{N\le |m|<2N}|C_n(n+m)|^2$，$1\le N\le n$。在模数盒 $q\asymp R$ 上，用 Selberg 恒等式
$$
 S(h,-m;q)=\sum_{d\mid(h,m,q)} d,S(1,-hm/d^2;q/d).
$$
对固定 $h,d\mid h$，令 $m=d k$，$r=q/d$，Kloosterman 参数 $-hk/d$ 在尺度 $|h|N/d^2$ 上是一组互不相同的整数。对 $w_h(dr)$ 作分部求和，式 (6) 的上确界及总变差只花 $O(Q^{-2}(1+h^2)^{-1})$。Blomer–Risager–Shparlinski 定理 1.3 的二阶矩允许把这组参数扩到全体同尺度整数。若 $d>N$ 而仍有项，则 $N/d$ 在 $[1/2,1)$，无碍该次二分放宽。对固定 $d$，把 $q/d$ 的两端前缀及变差用 Minkowski 合并，开方后再乘 $d$，得到 $\ell^2(m)$ 预算
$$
 \ll_\varepsilon \frac{n^\varepsilon}{Q^2(1+h^2)}
 \left(\frac{R\sqrt{|h|N}}d+\frac{R^{7/6}(|h|N)^{1/6}}{\sqrt d}\right).
$$
累加 $d\mid h$、$h$ 及模数盒。$\sum_{h\ge1}h^{-3/2}\tau(h)$ 收敛，对 $R$ 的正幂二分和由 $R\asymp Q$ 控制。再与卷积系数配对得
$$
 \left|\text{式 (7) 的 }N\le|m|<2N\text{ 倒数谱贡献}\right|
 \ll_\varepsilon n^\varepsilon E(N)
       \left(\frac{\sqrt N}{Q}+\frac{N^{1/6}}{Q^{5/6}}\right).\tag{8}
$$
只用 $E(N)\ll_\varepsilon n^{1+\varepsilon}\sqrt N$，便可独立删去 $0<|m|\le n^{2/3-\eta}$ 的整个倒数谱。采用先前固定多项式的短窗二阶矩的 $7/8$ 输入，并将相应指数记为 $c_0>0$（使平方和 $\ll N n^{2-c_0}$），则可独立删到 $|m|\le n^{2/3+c_0/4}$，误差在 $\varepsilon$ 足够小时有幂次节省。较小 $N$ 先用无条件版。这里定理 1.3 的预算含亚幂损失，不能仅将短窗的对数节省代入就宣称越过 $n^{2/3}$ 的无条件独立估计。对 $N\asymp n$，平凡 $E(N)$ 下 (8) 仍给 $n^{4/3+o(1)}$ 上界。原远频带真权估计与完整分子项的联合结算仍开放。[定理 1.3 与 Selberg 恒等式](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.70291) · [已验证用法的固定多项式短窗界](2026-12-02-Type-II-Farey交叠与固定目标除数切换.md)

## 5. 无条件结算全部尖点谱

式 (4) 在 $q<Q/4$ 的估计还给 $\|\partial_t^2 D_q^jG_s\|_1\ll_j Q^{-2}(q/Q)^2$。因此在 $q\asymp R$ 的光滑二分盒内，写 $\omega_{h,R}(q)=q w_h(q)\chi(q/R)$，对 $h\ne0$ 有
$$
 |D_q^j\omega_{h,R}|\ll_j \Omega_{h,R}:=
 \frac{R}{Q^2(1+h^2)}\min\{1,(R/Q)^2\}.\tag{9}
$$
$q\le D$ 原权为零，盒数有限。用 $|h|$、$|m|$ 作为正参数，负号放入 Kuznetsov 的符号位。记 $Z=4\pi\sqrt{|hm|}/R$，因 $|h|\le H$、$R\gg D$、$|m|\le n$，一致有 $Z=o(1)$。测试函数取 $V_{h,m,R}(x)=\omega_{h,R}(4\pi\sqrt{|hm|}/x)$。其缩放到 $x\asymp Z$ 后的各阶光滑范数由 (9) 控制。Blomer–Risager–Shparlinski 引理 4.2（其相位参数取零）给 Kuznetsov 变换的快速谱衰减。具体写为
$$
 |\mathcal T_\pi(|m|)| + |m\partial_m\mathcal T_\pi(|m|)|
 \ll_A \Omega_{h,R}(1+T_\pi)^{-A},\tag{10}
$$
$T_\pi$ 取 Maass 参数或全纯权重。第二项可在 $dq/q$ 积分中把 $m\partial_m$ 移到 $\tfrac12 D_q\omega_{h,R}$，使用同样的变换界。这里使用层数一的 Kuznetsov 公式和其无例外特征值的事实。[Bessel 变换、引理 4.2 与引理 4.3](https://arxiv.org/html/2411.17823#S4.SS3)

设 $\lambda_\pi(1)=1$，记尖点谱相应权重为 $\rho_\pi(1)^2\,d\mu(\pi)$。对任意 $v$ 在长度尺度 $N$ 的窗内，正交性及 Godber 的 Theorems 1.1、1.2 给
$$
 \left|\sum_{N\le m\le v}C_n(n\pm m)\lambda_\pi(m)\right|
 \le\|F\|_{L^1}\sup_{\alpha\in[0,1]}
        \left|\sum_{N\le m\le v}\lambda_\pi(m)e(m\alpha)\right|
 \ll_\varepsilon n^{1+\varepsilon}N^{1/2+\varepsilon}(1+T_\pi)^C.\tag{11}
$$
$\|F\|_1\ll_\varepsilon n^{1+\varepsilon}$ 来自两带各自 Parseval。Maass 系数的负号只产生奇偶常数。用一次 Abel 求和接入 (10)。层数一的尖点谱大筛取系数仅在 1 非零，给谱权在 $T_\pi\le T$ 的质量为 $O_\varepsilon((1+T)^{2+\varepsilon})$。另外 $|\lambda_\pi(|h|)|\le\tau(|h|)|h|^{1/2}$ 已足够，其与 $(1+h^2)^{-1}$ 的乘积可求和。选 $A$ 足以吸收谱质量和 (11) 的多项式增长，再累加 $h,m,R$，得到**全体尖点谱**对式 (7) 的贡献
$$
 O_\varepsilon(n^{3/2+\varepsilon}/Q)=O_\varepsilon(n^{5/6+\varepsilon}).\tag{12}
$$
式 (11) 直接使用原两带的卷积系数。尖点谱论证无需限制 $m$ 到近频。[Godber 的一致加性扭曲定理](https://arxiv.org/pdf/1203.4526#page=2) · [Kuznetsov 与尖点谱大筛](https://arxiv.org/html/2411.17823#S4.SS3)

## 6. Eisenstein 谱仅需其首项

令 $d\nu(t)$ 为层数一的 Eisenstein 谱在 Fourier 参数 1 处的权重。其密度为常数乘 $|\zeta(1+2it)|^{-2}$，在 $t=0$ 取极限。对应 Hecke 系数记为 $\tau_{it}(m)=\sum_{ab=m}(a/b)^{it}$。对两种符号，归一 Bessel 核 ${\cal J}_{it}^{\pm}$ 的同一首项为
$$
 {\cal J}_{it}^{(0)}(x)=
 \frac{(x/2)^{2it}/\Gamma(1+2it)-(x/2)^{-2it}/\Gamma(1-2it)}{i\sinh(\pi t)}.
$$
在 $t=0$ 用连续延拓。$J_{\pm2it}$ 和 $I_{\pm2it}$ 的幂级数从二次项起才有符号差别。对 $x=4\pi\sqrt{|hm|}/q$、$q\asymp R$，将在 $
 dq/q$ 中配 $\omega_{h,R}(q)$。用幂级数逐项及在 $\log q$ 上任意次分部求和，首项之外的变换一致为
$$
 O_A\left(\Omega_{h,R}(1+|t|)^{-A}\frac{|hm|}{R^2}\log(2n)\right).\tag{13}
$$
为见此界，阶数 $k\ge1$ 的积分含 $q^{-2k\mp2it}$，分部求和的第 $A$ 阶常数只附加 $O_A((1+k)^A)$，而 Bessel 系数有 $1/(k!\Gamma(1+k\pm2it))$。用 $|\Gamma(1+k+2it)|\ge k!|\Gamma(1+2it)|$，Stirling 的指数因子与 $|\sinh(\pi t)|^{-1}$ 抵消。$|t|\le1$ 处用两项在 $t=0$ 相等，以一阶导界代替除以 $t$，只多出 $O(\log(2n)+\log(2+k))$。因 $|hm|/R^2=o(1)$，剩余阶数绝对可求和。$d\nu(t)$ 至多多付固定个对数，由经典 ζ 在实部一的非消失与倒数界，故 (13) 在积分后仍成立，省去 $(1+|t|)^{-A}$。

固定多项式短窗二阶矩给 $\sum_m|C_n(n+m)|^2\ll_A n^3(\log n)^{-A}$。用 $\sum_{m\le n}\tau(m)^2\ll n(\log n)^3$ 和 Cauchy–Schwarz，得到 $\sum_{0<|m|\le n}|C_n(n+m)||m|\tau(|m|)\ll_A n^3(\log n)^{-A}$，$A$ 任意。还有 $\sum_{h\le H}h\tau(h)/(1+h^2)\ll\log^2(2H)$。因此 (13) 对整个 Eisenstein 余项的预算为
$$
 O_A\left(\frac{n^3}{Q^2(\log n)^A}
       \sum_R\frac1R \min\{1,(R/Q)^2\}\right)
 =O_K(n(\log n)^{-K})\qquad(K>0).\tag{14}
$$
低分母额外因子 $(R/Q)^2$ 使最小 $R$ 的预算不损失幂次。固定多项式的短窗二阶矩在这里需保留任意对数节省，不用点态的除数亚幂上界代替。[Kuznetsov 两符号 Bessel 核](https://arxiv.org/html/2411.17823#S4.SS2) · [原固定多项式的无条件短窗估计](2026-12-02-Type-II-Farey交叠与固定目标除数切换.md)

可将剩下的连续谱首项写成一条有符号除数和。设
$$
 {\cal H}_h(z)=\int_{\mathbb R}\int_0^\infty w_h(y)
 \frac{(2\pi z/y)^{2it}/\Gamma(1+2it)-(2\pi z/y)^{-2it}/\Gamma(1-2it)}{i\sinh(\pi t)}\,dy\,d\nu(t).
$$
先作 $y$ 积分，保证快速谱衰减。把 $\tau_{it}(|h|)\tau_{it}(|m|)$ 写成两个独立的除数和，逐项乘 $(\sqrt{|hm|})^{2it}$ 后恰为 $(ab)^{2it}$，其中 $a\mid |h|$、$b\mid |m|$。负指数同理用补除数重排。连续谱首项严格为
$$
 \mathcal E_0=\sum_{0<|h|\le H}\sum_{0<|m|\le n} C_n(n+m)
             \sum_{a\mid |h|}\sum_{b\mid |m|}{\cal H}_h(ab).\tag{15}
$$
所以原 $J_*$ 现在归结为 $\sum_{q>L}\gamma(q)P_q-\mathcal E_0$，误差 $O_K(n(\log n)^{-K})$。这一步同时覆盖两种 Kloosterman 符号以及原 $\Lambda$ 中的素数幂。

## 7. 合并后的单一除数核

记 $d\nu(t)=c_E|\zeta(1+2it)|^{-2}dt$，常数 $c_E$ 由所用 Kuznetsov 规范固定。利用 $t\mapsto-t$ 对称性，${\cal H}_h$ 中两个 Gamma 项给相同的积分。令 $s=2it$，在 $s\in i\mathbb R$ 上，Gamma 反射与 ζ 函数方程给
$$
 \frac{(2\pi z/y)^s}{\Gamma(1+s)\sin(\pi s/2)\zeta(1+s)\zeta(1-s)}
   =-\frac{(z/y)^s}{\pi\,\zeta(-s)\zeta(1-s)}.
$$
由此得到精确形式
$$
 {\cal H}_h(z)=-\frac{2c_E}{\pi}\int_{\mathbb R}
 \frac{z^{2it}\int_0^\infty w_h(y)y^{-2it}\,dy}
 {\zeta(-2it)\zeta(1-2it)}\,dt.\tag{16}
$$
积分在 $t=0$ 以极限解释。$y$ 上的光滑紧支撑与式 (6) 给竖线任意阶衰减。零点分析如果使用移线，需保留式 (16) 的两个 ζ 因子。[层数一连续谱规范](https://link.springer.com/article/10.1007/s00222-013-0454-3) · [ζ 反射公式](https://dlmf.nist.gov/25.4)

对完整分子项使用 $P_q=\sum_m C_n(n+m)c_q(m)$。对 $m\ne0$ 用 $c_q(m)=\sum_{b\mid(q,m)}b\mu(q/b)$，便可与 (15) 按同一个 $b\mid|m|$ 直接合并。定义
$$
 \Xi(b)=b\sum_{v:\,bv>L}\mu(v)\gamma(bv)
      -\sum_{0<|h|\le H}\sum_{a\mid|h|}{\cal H}_h(ab),
 \qquad \Gamma_0=\sum_{q>L}\varphi(q)\gamma(q).
$$
于是
$$
 J_*=\Gamma_0 C_n(n)+
      \sum_{0<|m|\le n} C_n(n+m)\sum_{b\mid|m|}\Xi(b)
      +O_K(n(\log n)^{-K}).\tag{17}
$$
式 (17) 保留完整分子项与连续谱首项的相对符号。冻结题余下要估计的是该合并表达，并在使用归约时支付式 (3) 的边界修正。尖点谱已经由式 (12) 给出了逐点幂次界。

## 核验范围

式 (4) 所用的三角积分仿射换元已通过锁定版 Lean 4.36.0、仓库静态守卫和公理审计。两条定理只使用 `propext`、`Classical.choice`、`Quot.sound`，社区依赖闭包为空。此外用精确有理数核对 5,184 个仿射三角积分、9,525 个连续相邻弧样本及 270 个带符号除数核展开。谱估计、主项和余项仍为书面解析证明。[Lean 源码](Type2ContinuousFareyWeight.lean)
