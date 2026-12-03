# Type-II B23 的本原谱转换和 Poisson 频率筛除

作者 / Author **z1074797591-spec**。研究笔记 / Research note。适用范围、输入、未闭合处及与前文关系见正文和索引。

设 $U=\lfloor n^{1/16}\rfloor$，$L=\log(3n)$，保留上轮真实全圆系数、逐偶数目标及全部锐端点。固定一盒和 $e\mid n$ 后，写 $Y=\lfloor U/e\rfloor$、$N=n/e$、$j\asymp J$、$p\asymp P$、$X=PJ$。本轮先统一加性与本原乘法投影，再证明带六重公因子掩膜的非零相关频率估计。它可处理任意稀疏频率集合。代表盒的高频中，平方满部分大的频率可以整体删除。[上轮无条件加性定位](2026-12-03-Type-II-无条件加性导子定位与对数公因子剔除.md) · [原 Poisson 展开与未加全部掩膜的低频界](https://github.com/z1074797591-spec/goldbach-proofs/blob/041eaf76ae774083bce1576aab7359b67fb4f191/research/notes/type2-b23-resumed/prime-dispersion-common-factors-and-linear-obstruction.md#3-低相关频率和宽间距的真实剩余项)

## 1. 同一真权的两种本原表示

记 $M_D(y)=\sum_{r\le y,(r,D)=1}\mu(r)/r$，并记 $M_D^\varphi(y)$ 为同一和中把 $r$ 分母换为 $\varphi(r)$。对任意 $D,y$ 有精确等式
$$
 M_D^\varphi(y)=\sum_{\substack{b\le y\\(b,D)=1}}
       \frac{\mu(b)}{b\varphi(b)} M_{bD}(y/b).\tag{1}
$$
展开右边并令 $m=br$。有贡献的 $m$ 平方自由，故系数为 $\mu(m)/m$ 乘 $\sum_{b\mid m}1/\varphi(b)=m/\varphi(m)$。对 $b>B$ 的尾款，用 $\sum_{b>B}1/(b\varphi(b))\ll 1/B$。该界来自 $b/\varphi(b)=\sum_{d\mid b}\mu(d)^2/\varphi(d)$ 的有界均值，再作二分求和。因此在本文的 $y\le n^{O(1)}$ 内，$b>L^B$ 只付 $O(L^{1-B})$，无需 Möbius 抵消。对 $y\ge T_{2K}$，其中 $T_K=\exp(K(\log L)^2/\log\log L)$，可按 $b\le\sqrt y$ 和 $b>\sqrt y$ 分段。前段用上一轮 $M_{bD}$ 的统一界，后段仍用绝对尾。结果是在 $D,y\le n^{O(1)}$ 上，$|M_D^\varphi(y)|\ll_A L^{-A}$，选 $K$ 足够大即可。[前置的无条件统一前缀界](2026-12-03-Type-II-无条件加性导子定位与对数公因子剔除.md#1-受限-möbius-前缀的统一尺度)

设 $z=jp$，$M=N-z$，并仅为本节记 $\Pi_t(z;N)=\varphi(t)^{-1}\sum_{\chi\bmod t}^*\overline{\chi(N)}\chi(z)$。对平方自由 $t$ 且 $(N,t)=1$，各素数因子上的局部核为
$1_{z\equiv N\bmod\ell}-1_{(z,\ell)=1}/(\ell-1)$。因此在 $z$ 为模 $a$ 单位时，归一 Ramanujan 权 $A_a(M)=c_a(M)/a$ 满足
$$
 A_a(N-z)1_{(a,z)=1}
   =\sum_{tb=a} \frac{\Pi_t(z;N)}{b\varphi(b)}\,1_{(b,z)=1}.\tag{2}
$$
因为每个 $\ell\mid b$ 的单位主分量是 $1/(\ell(\ell-1))$，且非单位输入由左侧或乘积右侧同时清零。$\ell=2$ 时非平凡角色为空，恒等式仍成立。另一方面，在全体整数上
$$
 1_{v\mid N-z}=\sum_{tb=v}\frac{\Pi_t(z;N)}{\varphi(b)}1_{(b,z)=1}
 \quad (v\text{ 平方自由},\ (v,N)=1).\tag{3}
$$
将 (3) 用于原 $v\le Y$ 的真权，素数 $p>U\ge b$，故右互素掩膜只约束 $j$。在大素数 $q$ 处，沿用上轮对主项的 CRT 估计，将 $1_{q\mid M}$ 换成 $\Pi_q(z;N)$。同一估计允许 $1/(q-1)$ 代替 $1/q$。由于 $q>U$，$\Pi_q\Pi_t=\Pi_{qt}$。这样既可直接由 (3)，也可从未截顶的加性表达式通过 (2) 和 (1)，得到同一完整右权
$$
 \sum_{\substack{t\le Y\\(t,en)=1}}\mu(t)\Pi_{qt}(jp;N)\,M_{t e n j}^{\varphi}(Y/t).\tag{4}
$$
这里原主项已由任意 $O_A(nL^{-A})$ 支付，素数权和锐窗按原位置保留。以 (1) 删除 $t\le Y/T_{2K}$，且可在保留的前缀再限制 $b\le L^B$。删除代价仍为 $O_A(nL^{-A})$，因为 $M\ne0$ 时有 $\sum_t|\Pi_t(z;N)|\ll L\tau(|M|)$，再用原真权的固定目标除数矩。这样乘法本原短部与上轮的加性短部均无条件靠近各自的截断上端。两种可直接交换的表示仍是原逐目标线性和。[原已知的完整右前缀与大筛预算](https://github.com/z1074797591-spec/goldbach-proofs/blob/041eaf76ae774083bce1576aab7359b67fb4f191/research/notes/type2-b23-resumed/primitive-shared-columns-and-prime-dispersion.md#1-在原始素数和中合并完整右前缀)

## 2. 四个短分母的混合掩膜可保留到 Poisson 之后

下面用上轮纯加性的 $f=qd$ 模数表示，在一个近饱和二分盒 $f\asymp F$ 中处理方差。只需逐二分盒控制原线性和，因而不必在两个远离的 $F$ 之间估计方差。将两侧锐乘积前缀按旧共用 Fourier 核拆开，积分范数为 $O(L)$。固定 Fourier 参数后，$x$ 的公共幂次在平方内消去，$j$ 剩下模长为一的因子。使用固定光滑窗 $W(x/P)$ 支配整数 $x$ 求和。[锐乘积前缀的分离](https://github.com/z1074797591-spec/goldbach-proofs/blob/acae205dfb915b1e03f55712fcf5e43b378e0fe7/research/notes/type2-b23-rounds-11-18/round-13.md#2-双线性乘法大筛)

令 $t_1,t_2$ 是左右短加性模数的规定除数，即在一行中要求 $t_1\mid s$、$t_2\mid d$。若行无支撑，范数为零。记该行的周期 Fourier 系数为 $R_f(k;t_1,t_2)$，包含实际 $\log q$、右前缀及真实左权。对每个行参数和只依赖该行 $q,d,s,j$ 的有界掩膜，均有
$$
 \sum_{f\asymp F}\tau(f)\sum_{k\bmod f}|R_f(k;t_1,t_2)|^2
 \ll \tau(e)^2 J L^{C_1}\frac{\tau(t_1)^{C_1}\tau(t_2)^{C_1}}{t_1t_2} .\tag{5}
$$
证明先按 $s$ 的平方自由性抽出 $A_{t_1}(j)$。其余左权绝对和至多 $\tau(e)L^{O(1)}\tau(j)$，右前缀再付 $O(L)$。由 $|A_{t_1}|^2\le |A_{t_1}|$ 和归一 Ramanujan 展开，
$$
 \sum_{j\asymp J}\tau(j)^2 |A_{t_1}(j)|^2
 \le \sum_{a\mid t_1}\frac{a}{t_1}\sum_{\substack{j\asymp J\\a\mid j}}\tau(j)^2
 \ll J L^{O(1)}\tau(t_1)^{O(1)}/t_1 .\tag{6}
$$
在近饱和盒 $f>2J$（此前定位给固定幂次余量），$j\mapsto\bar j\bmod f$ 在单位短列中单射。将 $k$ 扩到整个模 $f$ 并用 Plancherel，外因子为 $(\log q)^2/f$。对 $d$ 用 $\sum_{d\le U,\,t_2\mid d}\tau(d)/d\ll L^{O(1)}\tau(t_2)/t_2$，对 $q$ 用调和和，得 (5)。若在每个固定 $f$ 将 $j$ 分为任意不相交的若干行块，对各块的 (5) 左侧求和仍有同一界。

两个约分频率 $k/f,\ k'/f'$ 的差取公分母 $[f,f']$。记 $g=(f,f')$，$a=f/g$、$b=f'/g$，相关频率编号为 $h=kb-k'a\pmod{gab}$。Poisson 将此编号提升为整数。固定 $(f,k,g,h)$，模 $a$ 得 $kb\equiv h$。$k$ 是单位，故只留下一个 $b\bmod a$ 的类。因 $f,f'\asymp F$，$b$ 的区间长 $O(a)$，至多有 $O(1)$ 个选择。每个 $b$ 又唯一确定 $k'\bmod f'$。反向同理。若每个 $g$ 只取有限集合 $\mathcal H_g\subset\mathbb Z$，每个集合不超过 $V$ 项，则平方展开后由 Cauchy–Schwarz 给任意两行的绝对谱预算
$$
 \ll P V
 \left(\sum_f\tau(f)\sum_k |R_f(k)|^2\right)^{1/2}
 \left(\sum_{f'}\tau(f')\sum_{k'} |R_{f'}(k')|^2\right)^{1/2}.\tag{7}
$$
任何只依 $(f,f',k,k',h)$ 的有界掩膜可保留。$g$ 的重数恰由 $\tau(f)$、$\tau(f')$ 支付。

对 $(s,d,s',d')$ 六对中的每一对 $u,v$，取任意 $|w|\le1$ 的公因子权 $w((u,v))$。精确 Möbius 反演给
$$
 w((u,v))=\sum_{c\mid u,v} C_w(c),\qquad C_w(c)=\sum_{m\mid c}\mu(c/m)w(m),\qquad |C_w(c)|\le\tau(c).\tag{8}
$$
对六条边分别展开，再在每个短分母处取三条相关边标签的最小公倍数 $t_i$（未用边取 1）。对两行用 (5)–(7)，每组标签的因子为 $\prod_{i=1}^4 t_i^{-1/2}$，另付固定次的除数权。所有短分母平方自由，故边标签平方自由。形成 Euler 乘积时，对每个素数，只要有一条边含该素数，至少两个顶点的 $t_i$ 含该素数。因此其局部因子为 $1+O(1/p)$。乘积只付固定次对数。至此，对六重公因子权同时保留的所有 $h\in\mathcal H_g$，得到
$$
 \left|\mathcal E(\mathcal H)\right|
 \ll \tau(e)^2 PJ V L^{C_2}.\tag{9}
$$
在展开 (8) 后，这个界对各项取绝对值成立。$w$ 可分别取对数幂阈值的指示，或者用完全互素的指示。实际的 $j$、$q$、$j/q$ 宽间距掩膜可用不相交分箱和有限相邻箱关系实现。将所需邻接指示用行块乘积展开，每个箱的邻接度有界。组合不超过三种标签后，对块对再用 Cauchy–Schwarz，块平方和仍由 (5) 支付。于是这些宽间距剪裁可和六重短模剪裁同时实施。这里的“宽”由同箱及相邻箱的补集精确定义，与指定间距阈值只差固定常数。旧整段物理计数可支付被移走的这些近邻。

## 3. 自然高频里的可删支路

式 (9) 在 $V\le J/L^B$ 给任意对数节省。可取 $|h|\le J/L^B$，比先前需要固定幂次余量的界更宽。也可取分散在全部自然频带的离散集合。由光滑窗的 Fourier 快速衰减和 (9) 对各尾盒的界，对任意固定小 $\eta>0$ 可把自然频带截到
$$
 |h|\le H_\eta:=n^\eta\max(1,F^2/P) .\tag{10}
$$
频带外用任意高阶衰减，误差由固定幂次节省吸收。对 $h\ne0$，令 $v(h)=\prod_{p^a\parallel |h|,\,a\ge2}p^a$ 为其平方满部分。平方满数可写为 $u^2v^3$，$v$ 平方自由。因此它们的计数为 $O(Z^{1/2})$，而平方满数 $b\ge B$ 的 $1/b$ 尾和为 $O(B^{-1/2})$。于是
$$
 \#\{0<|h|\le H_\eta:v(h)\ge B\}\ll H_\eta/\sqrt B .\tag{11}
$$
这批自然频带中的模式可整体结算，只需 $\sqrt B\ge (H_\eta/J)L^{C_2+A}$。同理若某个固定 $M_0\le n^C$ 满足 $(h,M_0)\ge B$，则计数为 $O(H_\eta\tau(M_0)/B)$，由 (9) 结算。对代表盒 $F=n^{41/80+o(1)},\ P=n^{3/4+o(1)},\ J=n^{1/4+o(1)}$，任意固定 $\delta>0$，可选足够小 $\eta$，无条件删除自然非零频中的 $v(h)\ge n^{1/20+\delta}$ 和 $(h,M_0)\ge n^{1/40+\delta}$。这些删减遵守原固定偶目标和真权。

## 4. 频率同两条真实短列的公因子

可处理依赖 $j,j'$ 的频率掩膜。在 $0<|h|\le H$ 中，对区间窗和上述全部六重短模掩膜，进一步有
$$
 \begin{aligned}
 |\mathcal E((|h|,jj')\ge B)|&\ll \tau(e)^2 PJH L^{C_3}/\sqrt B,\\
 |\mathcal E((|h|,j,j')\ge B)|&\ll \tau(e)^2 PJH L^{C_3}/B .
 \end{aligned}\tag{12}
$$
若额外要求一行 $u\mid j$，式 (6) 中 $1/t_1$ 可以换为 $1/[t_1,u]$，另付 $\tau(u)^{O(1)}$。确实，在分解 $A_{t_1}$ 后，$j$ 是 $[a,u]$ 的倍数。用 $j\le2J$ 的倍数个数，$[a,u]>2J$ 时为空。其余项的系数 $a/(t_1[a,u])\le (t_1,u)/(t_1u)$，即得该界。两行分别加 $u\mid j$、$v\mid j'$ 时，可把 (9) 的右端再乘 $\tau(uv)^{O(1)}/\sqrt{uv}$。为核对它与六重掩膜的兼容性，先提 $1/\sqrt{uv}$，其余边标签的 Euler 乘积在 $p\nmid uv$ 仍为 $1+O(1/p)$。在 $p\mid uv$ 时，每个被 $u$ 或 $v$ 击中的相应左顶点至多补回一个 $p^{1/2}$。每条被选边至少击中两个顶点，所以局部因子仍有常数上界。这部分代价并入 $\tau(uv)^{O(1)}$。

用式 (8) 对 $1_{m\ge B}$ 反演，得到只含 $b\ge B$ 的带号除数和，各系数不超过 $\tau(b)$。条件 $b\mid h$ 留下至多 $2H/b$ 个非零频率。对式 (12) 的第二行，再取 $u=v=b$，由频率计数和两行增益得 $b^{-2}$，求和即为 $L^{O(1)}/B$。

对式 (12) 的第一行，把 $1_{b\mid jj'}$ 分离到两行。单个 $p^a\parallel b$ 的精确恒等式为
$$
 1_{p^a\mid jj'}=
 \sum_{i=0}^a 1_{p^i\mid j}1_{p^{a-i}\mid j'}
 -\sum_{i=1}^a 1_{p^i\mid j}1_{p^{a+1-i}\mid j'} .\tag{13}
$$
第一和计一个整数区间，第二和把其下端提高一位或剔除空区间，差恰为第一和的非空指示。乘各素因子的 (13)，得到 $\le\tau(b)^2$ 个带符号的成对倍数掩膜 $u\mid j,v\mid j'$，满足 $b\mid uv$ 且 $uv\mid b\operatorname{rad}(b)$。因此 (9) 在 $b\mid h$ 的频率集合上另得 $\tau(b)^{O(1)}/\sqrt b$，接着 $\sum_{b\ge B}\tau(b)^{O(1)}/b^{3/2}\ll L^{O(1)}/\sqrt B$，证明第一行。代表盒中，故可把整个自然频带再限到 $(|h|,jj')<n^{1/20+\delta}$ 和 $(|h|,j,j')<n^{1/40+\delta}$。这些掩膜随真实两条短列变化，估计保留了这种依赖。

代表盒仍须控制 $|h|$ 在 $n^{1/4}$ 与 $n^{11/40}$ 之间的大量普通宽间距交叉频率。式 (9) 对整自然频带会多出 $F^2/(PJ)=n^{1/40+o(1)}$，需进一步利用实际相位。查阅的新双线性分数和与素数分布成果仍需对应其权类、原余类大小和模数尺度后才能用于此处，本文未把这些结果当作剩余频段的估计。[Dong–Li 的 Kloosterman 分数界](https://arxiv.org/abs/2601.00292) · [新双线性模权素数分布](https://arxiv.org/abs/2611.29075)

## 5. 独立有限验证

锁定 Lean 4.36.0 编译通过公因子掩膜反演、原始分子固定单个周期内分母的唯一性，以及 (13) 的指数计数。项目静态守卫通过，社区依赖为零。两条代数或同余定理只用 `propext`、`Classical.choice`、`Quot.sound`，指数计数只用 `propext`、`Quot.sound`。另经精确整数或有理数验证 2,048 个 φ 前缀分解、6,862 个加性与本原局部恒等式、4,140 个公因子权反演、39,609 个 Poisson 邻接计数和 23,616 个乘积掩膜。这些检查覆盖有限部分，解析 Poisson 估计及应用保留书面推导。[Lean](Type2MaskedPoissonSupport.lean) · [复现](verify_type2_masked_poisson.py)
