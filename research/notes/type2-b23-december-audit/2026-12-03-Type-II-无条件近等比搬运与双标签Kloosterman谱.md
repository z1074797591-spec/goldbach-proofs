# Type-II B23 的无条件近等比搬运与双标签 Kloosterman 谱

作者 / Author **z1074797591-spec**。研究笔记 / Research note。适用范围、输入、未闭合处及与前文关系见正文和索引。

从原逐偶数全圆真权出发，保留两侧 $\Lambda$ 的真素数部分、共同短 Möbius 截断和全部锐乘积窗口。原来近等比素数搬运依赖逐角色的无零估计。本轮把两份素数平均吸收到不同乘积列，用卷积平方范数无条件支付平均。再给两列各加一个中心化素数标签，联合 Fourier 变换中两个标签都从快速 Kloosterman 相位消去。[原近等比搬运](https://github.com/z1074797591-spec/goldbach-proofs/blob/041eaf76ae774083bce1576aab7359b67fb4f191/research/notes/type2-b23-resumed/prime-dispersion-near-ratio-transport.md) · [本原乘法表示](2026-12-03-Type-II-本原谱转换与带公因子掩膜的Poisson截断.md) · [上一轮的固定素数差分](2026-12-03-Type-II-零点密度与固定素数乘法差分.md)

## 1. 不逐角色估计短素数平均

记 $U=\lfloor n^{1/16}\rfloor$、$Y=\lfloor U/e\rfloor$、$J=A/e$、$N=n/e$、$X=JP$、$L=\log(3n)$。采用既有真素数余盒与 $e\le n^{1/24}$，$X\asymp n/e$ 允许固定对数因子。原名义模数 $s=qv$，本原模数 $f=qd\asymp F$，其中 $d\mid v\le Y$，$m=v/d$。只在高模数 $F\gg\sqrt X L^{-C}$ 上讨论。两端恰是原余项中 $j\asymp J,p\asymp P$ 和 $jp\in I_{e,q}$ 的锐窗。按原方案先删去 $p\mid n$，可用反射乘积的除数计数支付，该误差不涉及本节平均。[原全圆高模数及前缀分离](https://github.com/z1074797591-spec/goldbach-proofs/blob/acae205dfb915b1e03f55712fcf5e43b378e0fe7/research/notes/type2-b23-rounds-11-18/round-13.md#2-双线性乘法大筛)

取 $Z\asymp n^{15/256}$、$H\asymp n^{119/2048}$。由素数定理，在 $[n^{15/256},2n^{15/256}]$ 的长度 $H$ 分箱中，可选一个 $[Z,Z+H]$，使真素数总 $\log\ell$ 权 $\gg H$。剔除整除 $n$ 的素数最多花 $O(L)$。令 $\nu$ 为这个区间中剩余素数的归一概率权，$\nu_s$ 再剔除整除 $s$ 的素数并归一。于是 $\delta=H/Z\asymp n^{-1/2048}$，$\sum_t\nu(t)^2\ll L/H$，$\nu_s\le2\nu$ 且 $\|\nu_s-\nu\|_1\ll L/H$。此处只需一个短素数窗的存在，由长区间分箱得到。

令 $M_s(\chi)=\sum_t\nu_s(t)\chi(t)$，$M(\chi)$ 用 $\nu$ 替代。把 $|M(\chi)|^{2h}$ 按一份 $M(\chi)^h$ 放进原左角色和的绝对值内，另一份放进原右角色和的绝对值内。两侧真实列因此各乘 $h$ 个区间素数。对固定 $h$，每个整数由这些素数和原变量得到的表示次数 $O_h(1)$，因为这些素数均大于固定幂次 $n^{15/256}/2$，全部乘积在固定幂次内。若原左列按 $k\mid j$ 重标为 $j/k$，两条扩展列长度为 $O(Z^hJ/k)$ 与 $O(Z^hP)$，平方范数分别至多 $\tau(ek)^{O(1)}L^{O(1)}J/(kH^h)$ 与 $L^{O(1)}P/H^h$。这一步用正交之前的有限纤维 Cauchy–Schwarz，未估计单个角色上的素数平均。

把原锐乘积前缀按共用 Fourier 核分开。真实的 $m$ 掩膜用 $1_{(j,m)=1}=\sum_{k\mid(j,m)}\mu(k)$；原 $p>U$ 自动与 $m$ 互素。乘法大筛以 $1/F$ 乘通常的 $f/\varphi(f)$ 权。$m$ 的绝对调和预算及 $\sum_k\tau(k)^{O(1)}/(\sqrt{k}\varphi(k))<\infty$ 支付全部 $k$。由此原线性和乘 $|M_s(\chi)|^{2h}$ 的绝对预算至多
$$
 \frac{\tau(e)^{O(1)}L^{O(1)}\sqrt X}{F H^h}
      \sqrt{(F^2+Z^h J)(F^2+Z^h P)}
 +\tau(e)^{O(1)}L^{O(1)}F\sqrt X (L/H)^{2h} .\tag{1}
$$
最后一项来自 $|M_s-M|\ll L/H$，以二项幂上界和不扩展的原大筛处理。模数、角色和原固定目标允许有任意模长至多一的外掩膜，条件是与原 $j,p$ 独立。这里不使用 Dirichlet 的固定无零半平面。[乘法大筛，Montgomery–Vaughan 第 27 章](https://personal.science.psu.edu/rcv4/571s25/montgomery-vaughanII.pdf#page=186)

具体取 $h=4$。原参数保证 $Z^4J\ll F^2$，所以 (1) 的主项除以 $X$ 至多
$$
 \tau(e)^{O(1)}L^{O(1)}
       \left(\frac{F}{\sqrt X H^4}
              +\frac{Z^2}{\sqrt J H^4}\right).
$$
因 $F\ll n^{35/48}/e$，第一项有 $119/512-11/48=5/1536$ 的幂次余量，第二项也有固定余量。对 $e$ 和盒用调和预算，误差仍有幂次节省。若 $F\asymp n^{41/80}/e$ 且 $X\asymp n/e$ 到固定次对数，则 $h=1$ 已足够。此时 $ZP\ll F^2$ 在代表盒及所保留的 $e$ 上成立，主项为 $F\sqrt X/H$。

## 2. 原乘法差分的无条件搬运

令 $T_s K(z)=\mathbb E_{u,t\sim\nu_s}K(u\bar t z)$。其角色特征值为 $|M_s(\chi)|^2$。因此可以在原本原核上用精确恒等式
$$
 \Pi_f=\sum_{r=0}^{h-1}T_s^r(1-T_s)\Pi_f+T_s^h\Pi_f .\tag{2}
$$
由 (1) 忽略最后一项。全高模数只需 $h=4$，代表盒只需 $h=1$。将 (2) 的第 $r$ 项中固定的旧比值积记为 $\lambda$。在两项分别写 $b=tj$、$b=uj$，则共用核是 $\Pi_f(\lambda b p/t;N)$。将两支路的窗都换成 $W_q(b/Z,p)$，用
$$
 B_e(b)=w_U(eb)+w_{V}(eb),\qquad V=U/Z .\tag{3}
$$
于是该项的两支路共用 $B_e(b)$，区别简化为
$$
 \sum_t\nu_s(t)
   \left(A_t(b)-\sum_u\nu_s(u) A_u(b)\right)
     \Pi_f(\lambda bp/t;N),\qquad A_t(b)=c_t(b)/t ,\tag{4}
$$
并保留原 $q,v,d$ 权和公共的 $\log p\,W_q(b/Z,p)B_e(b)1_{(bp,s)=1}$。此处不用固定无零半平面。下文补记在本轮参数上支付窗和短截断移动的事实。

固定任意旧乘法比历史，它的分子和分母至多由有界个所选素数相乘。任何实际用到的比较均可回到原 $j,p$ 坐标，核的位移整数为 $a_0jp-b_0N$。它不为零，因为原 $p>U$、$p\nmid n$，且 $p$ 不会整除旧标签的乘积。全部因子尺度为固定幂次，标签各素因子计重数有界。对固定 $j$，利用先前的短因数支配法，把 $\tau(|a_0jp-b_0N|)^k$ 以 $d\mid(a_0jp-b_0N), d\le n^{1/4}$ 的固定次除数和支配。在 $p\asymp P$ 内，每个模 $d$ 的计数为 $O(P(d,a_0j)/d)$。按 $(d,a_0j)$ 展开，或用 $\sum_{r\mid d,r\mid a_0j}r$ 上界，可得 $P L^{O_k(1)}\tau(j)^{O_k(1)}$。这里 $\tau(a_0)$ 由有界标签数控制。原大素数条件的绝对和对固定 $j,p$ 只付对数，因为满足真条件的 $q\asymp Q$ 整除该非零整数。各平方自由短模的局部估计 $\sum_d|\Pi_d|\ll L\tau(|a_0jp-b_0N|)$ 仍可用。这给移动误差所需的带权二阶矩。固定 $j,q$ 的乘积窗端点移动只在 $O(\delta P)$ 的区间，真 $q$ 条件下最多 $O(\delta P/Q+1)$ 个位置。原 $j$ 或 $p$ 端点的移动分别付 $O(\delta J+1)$ 或 $O(\delta P+1)$。由此 Cauchy–Schwarz 总成本为
$$
 X\tau(e)^{O(1)}L^{O(1)}
               (\delta+1/J+1/P+Q/P)^{1/2} .\tag{5}
$$
任意固定标签历史先用上界再以 $\nu_s\le2\nu$ 取平均。原余盒若只有 $P/Q$ 超对数余量，(5) 仍给相应的任意对数节省。

式 (3) 的关键配对为
$$
 1_{t\mid b} w_U(eb/t)=1_{t\mid b}w_U(eb)+1_{t\parallel b}w_{U/t}(eb).
$$
这里 $t\nmid e$，$t^2>U$。将 $t\parallel b$ 换为 $t\mid b$ 额外只在 $t\mid j$，有固定幂次节省。将 $U/t$ 换为 $V$ 只需数 $c\mid ej$、$c$ 在长 $O(\delta V)$ 的窗口，且 $c<t$。固定 $e$ 的误差预算为
$$
 P n^\varepsilon
 \left(J\delta\tau(e)+\frac{J}{V}\sum_{\substack{r\mid e\\r\le V}}r +\delta V+1\right) .\tag{6}
$$
证明先按 $(c,e)$ 展开，数 $j$ 用 $O(J(c,e)/c+1)$。中间项不可逐个 $e$ 简化为 $O(J/V)$，但对原 $e\mid n$ 有
$$
 \sum_{e\mid n}\frac1{eV}\sum_{\substack{r\mid e\\r\le V}}r
 \le \frac{\tau(n)L}{V}
$$
（置 $e=rs$）。于是整体仍有固定幂次节省，涵盖全部原允许的 $e$。把 $1_{t\mid b}$ 的差中心化为 (4) 时，额外的 $1/t$ 差为 $O(\delta/Z)$，在长 $ZJ$ 的列上用同一非零位移整数的点态除数预算支付。这里 (1) 的新输入负责无条件平均消失，其他算术结构保持原来的符号和范围。

## 3. 两列同时保留中心化标签

在上一轮已定位的本原模数中取 $d>Y/T_K$，右前缀 $m\le Y/d\le T_K=n^{o(1)}\ll Z$。对每个 $q,d$ 在原线性和插入两份素数标签 $t,u\sim\nu$，先限制 $(tu,f)=1$。其质量为 $1+O(L/H)$，差可在运输前用原物理和的绝对除数预算直接支付。令
$$
 b=tj,\quad c=up,\qquad
 G(c)=\sum_{\substack{u'\in[Z,Z+H]\ {\rm prime},\ u'\mid c\\
                    c/u'\ {\rm prime},\ c/u'\asymp P,\ c/u'\nmid n}}
                       \log(c/u') . \tag{7}
$$
在 $G$ 中可用固定的稍扩 $P$ 盒。由于 $P\gg Z$，和中至多有一个素数 $u'$。于是每条标签 $u$ 上 $1_{u\mid c}G(c)$ 准确给运输的素数权，在整个长盒上的平方范数至多 $H P L^{O(1)}$。此时 $m<t,u$，故原前缀的 $(m,j)=1$ 等价于 $(m,b)=1$。用 (5) 同时移动左右两组锐端点，再用 (6)，得到原线性和的两标签表达，公共窗写成 $W_q(b/Z,c/Z)$。

在这个表达中可把两个指示同时换为 $A_t(b)A_u(c)$。为见此，对共同窗用原前缀分离。以 $\sum_t\nu(t)t^{-1}\overline{\chi(t)}$ 标记一个标签的常数项（非单位的 $t$ 上角色自动为零）。它的谱可吸收为一份平方范数成本 $L^{O(1)}/(Z^2H)$ 的乘积权。若右边保留 $1_{u\mid c}$，直接折回 $c=up$，$u$ 的 Mellin 幂次成为有界外乘子，右列回到长 $P$ 的真素数。若左边保留 $1_{t\mid b}$，先固定并平均 $t$，折回 $b=tj$；此时左列 $B_e(tj)$ 的平方范数仍为 $\tau(ek)^{O(1)}(J/k)L^{O(1)}$，可对每个固定 $t$ 用同一大筛。条件 $k\mid m<t$ 使 $k\mid b$ 与 $k\mid j$ 同义。两个常数都保留时不需折回，右列用 (7) 的稀疏平方范数。三种常数项的预算（省略 $\tau(e)^{O(1)}L^{O(1)}$）分别为
$$
 \frac{F\sqrt X}{\sqrt{ZH}},\qquad
 \frac{F\sqrt X}{Z},\qquad
 \frac{F\sqrt X}{Z^{3/2}\sqrt H}. \tag{8}
$$
实际长度至多 $Z^2J$ 或 $Z^2P$，在高模数中均 $\ll F^2$。对 $m$、$k$ 的调和预算照旧。因而当 $F\le\sqrt X\sqrt{ZH}\,n^{-\eta}$ 有固定余量时，原线性和可等价改为
$$
 \sum_{q,v,d} \frac{\log q\,\mu(v)}{\varphi(m)}
  \sum_{b,c}W_q(b/Z,c/Z) B_e(b)G(c)1_{(b,m)=1}
  \sum_{\substack{t,u\\(tu,f)=1}}\nu(t)\nu(u)
       A_t(b)A_u(c)\Pi_f(bc/(tu);N). \tag{9}
$$
其中 $F\asymp n^{41/80}/e$ 的代表盒全部满足条件。进一步可选任意固定 $1/32<\log_n Z<1/16$，令 $\log_n H$ 充分靠近 $\log_n Z$，同一证明覆盖 $C\ge n^{1/2+\epsilon_0}$ 且有固定余量的高导子盒。这里 $P/Q$ 有固定余量，因而窗口误差也为幂次节省。式 (9) 压缩的是原线性表示，剩余有符号和仍待估计。

## 4. 双标签联合 Fourier 变换

对任意定义在 $(\mathbb Z/g\mathbb Z)^2$ 上的核 $K$，设 $t,u$ 为与 $g$ 互素的区间素数，定义
$$
 V_{g;t,u}(b,c)=A_t(b)A_u(c)K(\bar t b,\bar u c),\quad
 \widehat K_g(k,l)=g^{-2}\sum_{x,y\bmod g}K(x,y)e_g(-kx-ly).
$$
则在模 $gt,gu$ 上联合完成的精确换元为
$$
 \widehat V_{g;t,u}(k,l)
  =\frac{1_{(k,t)=1}1_{(l,u)=1}}{tu}\,\widehat K_g(k,l). \tag{10}
$$
证明先分别按 $g,t$ 和 $g,u$ 分拆。模 $t$ 的归一 Fourier 系数是 $1/t$ 乘单位指示，模 $u$ 同理。模 $g$ 的相位为 $e_g(-k\bar t b-l\bar u c)$。置 $x=\bar t b,\ y=\bar u c$，相位变为 $e_g(-kx-ly)$。两标签独立，允许 $t=u$。

在 (9) 取 $g=fm=qv$ 及 $K(x,y)=1_{(x,m)=1}\Pi_f(xy;N)$。$m$ 和 $f$ 互素。在模 $m$ 的归一变换恰为 $c_m(k)/m$ 乘 $1_{m\mid l}$。在每个 $r\mid f$ 的素数局部模，写 $k_r=k\overline{g/r}$、$l_r=l\overline{g/r}$，则归一局部系数为
$$
 \frac{1_{r\nmid k_r l_r}}{r^2}
       \left(S_r(1,Nk_r l_r)-\frac1{r-1}\right). \tag{11}
$$
确切地说，原局部函数是 $1_{xy\equiv N}-1_{(xy,r)=1}/(r-1)$。若 $k_r,l_r$ 均为单位，第一项给完整 Kloosterman 和，第二项给 $1/(r-1)$。若任何一个频率为零，两个局部项正好抵消。联合 Fourier 核（10）–（11）因此是快速相位同时独立于两个标签的短模投影与 Kloosterman 和。原标签仍保留在 Fourier 权的尺度、两个单位指示、锐窗以及稀疏 $G(c)$ 中。下一步必须对这些实际权与 (11) 的带符号平均取得节省。冻结引理尚未证明或证伪。

## 5. 独立有限验证

系数按乘积纤维的平方和界，以及双单位坐标的乘积缩放，已在锁定 Lean 4.36.0 编译并通过静态守卫。两条定理分别使用 `propext`、`Classical.choice`、`Quot.sound` 以及单独的 `propext`，社区依赖为零。精确脚本用分圆多项式余数核对 352 组双标签 Fourier 恒等式、1,626 组局部 Kloosterman 中心化，并核对 16 组卷积纤维能量及代表指数。乘法大筛和解析窗误差为书面证明。[Lean 源码](Type2TransportFiberEnergy.lean) · [精确复现](verify_type2_double_label.py)
