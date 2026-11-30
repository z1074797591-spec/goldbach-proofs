# 第十五轮 · 双平滑因子与行列式主项

本轮得到一个逐偶数的有符号行列式估计。对
\[
 s x+t y=n,\qquad s\asymp S,\quad t\asymp T,\quad x\asymp X,\quad y\asymp Y,
\]
当 \(SX,TY\asymp n\) 到对数因子，且 \(S^{17/20}T^{17/20}(S+T)^{1/4}\le n^{1-\delta}\) 时，两列长变量平滑即可控制非零频率。零频主项只需 s、t 中一列含原截断 Möbius 权 \(w_U\) 的整除前缀。由此删除第十四轮直接展开中的一族子和，并用 Heath–Brown 恒等式给出一个替代归约，其中两边都含足够长平滑因子的盒也可删除。原冻结题仍有剩余。[第十四轮档案](round-14.md)

## 1. 公开回读

2026-11-30 17:09（北京时间），冻结题和父格均为未证、未解决，无待核验提交。受信索引有 6,228 个模块，主分支读到 \(\texttt{da00c4e59}\)。核对了已验收的 \(\texttt{FactorLineFiberDeterminant}\) 和 \(\texttt{FactorBoxDeterminantEnergy}\)：前者给同一固定目标纤维的行列式恒等式，后者给纤维内的近行列式平方能量上界。本轮处理的是不同系数间的有符号求和。既有审核入口继续保留。[冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [父格](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3) · [受信索引](https://www.goldbach.tech/verified-imports.json)

## 2. 行列式的非零频率

记 \(L=\log n\)，\(U=\lfloor n^{1/16}\rfloor\)，\(w_U(a)=\sum_{d\mid a,\ d>U}\mu(d)\)。令 \(F,G\) 分别支撑于 x、y 的盒，归一导数在任意固定阶至多 \(L^{O(1)}\)。设 \(\alpha_s,\beta_t\) 由固定阶除数函数乘固定次对数所界，保留任意 s、t 区间端点。假设 \(X,Y\gg n^\xi\)，\(\xi>0\) 固定，且
\[
            nL^{-D}\ll S X,\,T Y\ll n L^D
\tag{1}
\]
对某固定 D 成立。若 \(S X\) 或 \(T Y\) 在允许范围之外，本节不使用该结论。

对 \(h=(s,t)\mid n\) 写 \(s=hu,\ t=hv\)，则 \(x\equiv (n/h)\bar u\bmod v\)。Poisson 展开给
\[
 I_0(s,t)+
 \sum_{k\ne0}e\!\left(\frac{k(n/h)\bar u}{v}\right) K_k(s,t),
\]
\[
 I_0(s,t)=\frac h{st}\int_{\mathbb R}F(m/s)G((n-m)/t)\,dm,\qquad
 K_k(s,t)=\frac ht\int_{\mathbb R} F(x)G((n-sx)/t)e(-khx/t)\,dx .
\tag{2}
\]
采用 Fourier 变换符号相反时两处指数符号同时反向，不影响估计。在 \(|k|hX/T>n^\varepsilon\) 上反复对 x 积分分部，给出任意固定幂次的节省，足以支付系数与 h 的总和。具体包络为 \((hX/T)L^{O_j(1)}(1+|k|hX/T)^{-j}\)，对任意固定 j 可用；其尾部求和 \(\ll_j L^{O_j(1)}\,n^{-(j-1)\varepsilon}\)，也涵盖 \(hX/T\) 本身高于阈值的情形。在留下的频段，\(K_k\) 关于 \(s/S,t/T\) 的阶数各至多一的偏导界 \(\ll (hX/T)n^{O(\varepsilon)}L^{O(1)}\)，由 (1) 和 \(|k|hX/T\le n^\varepsilon\) 得到。\((s,t)\) 的二维分部求和只需控制相同尺度的矩形内和。

对这些矩形应用 Bettin–Chandee 定理 1，取分子序列只支撑在 1，固定乘数为 \(k n/h\)。其大分子因子
\[
     \left(1+\frac{|k|n h}{ST}\right)^{1/2}
         \ll n^{O(\varepsilon)}L^{O(1)}
\]
由 (1) 与频率截断控制。在有非零频率的 h 上，\(T/h\ge Xn^{-\varepsilon}\)，\(S/h\gg Yn^{-\varepsilon}L^{-O(1)}\)，故定理所用尺度不退化。对受限系数用 \(\|\alpha_{h\cdot}\|_2\ll (S/h)^{1/2}\tau_j(h)L^{O(1)}\)，\(\beta\) 同理。定理第二项 \((UV)^{3/8}(U+V)^{1/8}\) 不超过第一项 \((UV)^{7/20}(U+V)^{1/4}\)（此处 \(U,V\) 表示两个模数尺度）。对每个 h，频数 \(\ll n^\varepsilon T/(hX)\)，抵消核前的 \(hX/T\)。最后 h 的权带 \(h^{-39/20}\) 及固定阶除数因子，可绝对求和。因此所有非零频率为
\[
 O_\varepsilon\!\left(n^\varepsilon (ST)^{17/20}(S+T)^{1/4}\right),
\tag{3}
\]
其中中间各处的小幂可按最终的 \(\varepsilon\) 取得足够小。[Bettin–Chandee 定理 1 与行列式推论](https://arxiv.org/pdf/1502.00769)

记 \(X=n^x,Y=n^y\)。条件 (1) 下，(3) 在
\[
              17(x+y)+5\min(x,y)>19
\tag{4}
\]
有固定余量时给严格幂次节省。特别 \(x,y\ge49/100\) 时，(3) 的基本指数至多 \(1989/2000\)。当一侧 \(x=1/2\) 时，另一侧 \(y>21/44\) 且有固定余量即可。这里不要求四个长度相同。

## 3. 原 Möbius 权消掉行列式主项

只要求一个整数系数列形如
\[
    \alpha_s=\sum_{\substack{a b=s\\a\in I_A}}\!
           w_U(a)\lambda_b\,1_{s\in I_S},
    \qquad |\lambda_b|\ll\tau_j(b)L^{O(1)} ,
\tag{5}
\]
其中 \(I_A\subset[A,2A]\) 是原第二带或第三带的任意子区间，\(A\gg n^{1/4}\)，\(I_S\subset[S,2S]\)。允许把固定因子、其他原盒、以及其他展开变量的权归入 \(\lambda_b\)。\(\beta_t\) 只需固定阶除数上界。

取小常数 \(\kappa>0\) 使 \(U n^\kappa/A\ll n^{-\kappa}\)。对 \(k\le n^\kappa\) 以及 s 盒的任意区间 \(I\)，有
\[
     \sum_{s\in I,k\mid s}\alpha_s
          \ll_H (S/k)\tau(k)^{O(1)} L^{-H}.
\tag{6}
\]
证明时固定 b，a 是 \(d=k/(k,b)\) 的倍数，并受区间 \(I/b\) 限制。展开 \(w_U(a)=-\sum_{j\mid a,j\le U}\mu(j)\)，其 a 前缀主项为
\[
  -\frac{|I_a|}{d}\sum_{j\le U}\frac{\mu(j)(d,j)}{j}.
\]
按照 \((d,j)\) 分组，平方自由 j 可写为 \(j=e f\)，\(e\mid\operatorname{rad}(d),(f,d)=1\)，故主项含的内和正是
\(\sum_{e\mid\operatorname{rad}(d)}\mu(e)\sum_{f\le U/e,(f,d)=1}\mu(f)/f\)，其每份都有正幂长度。用受限 Mertens 得 \(L^{-H}\) 任意节省。区间计数的端点 \(O(U)\) 由 \(A/d\) 的幂次余量吸收。再用
\(\sum_{b\asymp S/A}(b,k)\tau_j(b)\ll (S/A)\tau(k)^{O(1)}L^{O(1)}\)，由 \((b,k)=\sum_{e\mid (b,k)}\varphi(e)\) 和倍数类除数矩得出。这证明 (6)。若 \(\alpha_s\) 再乘上 \(s^{i\omega}\) 且 \(|\omega|\le L^{O(1)}\)，一次分部求和延续该任意对数节省。

把 (2) 的零频 \(h=(s,t)\mid n\) 精确展开为
\[
 \sum_{h\mid n}h \sum_{d\ge1}\mu(d)
 \sum_{\substack{h d\mid s\\h d\mid t}}
     \frac{\alpha_s\beta_t}{s t}\int_{\mathbb R} F(m/s)G((n-m)/t)\,dm .
\tag{7}
\]
当 \(hd>n^\kappa\)，两列用倍数类除数上界，预算至多
\[
 nL^{O(1)}
 \sum_{\substack{h\mid n,d\ge1\\hd>n^\kappa}}\frac{\tau(hd)^{O(1)}}{h d^2}
       \ll_\varepsilon n^{1-\kappa/2+\varepsilon}.
\]
最后按 \(h>n^{\kappa/2}\) 或 \(d>n^{\kappa/2}\) 分开。余下固定 t，在 s 上用 (6) 和部分求和。积分的大小 \(\ll nL^{O(1)}\)，归一于 s 的一阶导数也在同一界内，得到 \(O_K(n L^{-K})\)。因 \(\sum_{h\mid n}\tau(h)^{O(1)}/h\) 只长 \(\log\log n\) 的固定次幂，不会耗掉对数预算。这一步只需要一侧有 \(w_U\) 符号。

原端点的处理为：先从原素数乘积用 Parseval 去掉 \(ap\) 或 \(cq\ll n L^{-D_0}\)，在剩余乘积加光滑权 \(H(ap/n)H(cq/n)\)，H 在 \([L^{-D_0},1]\) 等于 1，向下平滑过渡。a、c 带端点保留在系数列中。局部盒上用 \(\log(sx)\)、\(\log(ty)\) 的 Fourier 分离把 H 分入两列，保留 \(|\omega|\le L^E\)，其 \(L^1\) 范数为固定次对数。截断尾在任意次数积分分部后给 \(L^{-K}\)，而固定系数总绝对和至多 \(nL^{O(1)}\)（将两侧各乘积的带权分解数界为固定阶除数函数，以 Cauchy–Schwarz 及除数矩结算）。故尾部不需要用 \(n^\varepsilon\) 支付纯对数节省。长变量用支撑在宽二分比例区间的光滑分割归并。这样 (3)–(7) 可统一取到原乘积端点与对数多个盒。

## 4. 直接删除第十四轮余项的一个子区

沿用第十四轮 (7) 的对数截断版本，b、d 本身无需与 n 互素。切点 \(X_2,X_3\) 在 a、c 盒确定后与 p、q 的原二分箱无关，故可先合并那些临时箱，保留近饱和乘积掩膜后再分割 x、y。在两侧都分拆时，再展开
\[
       w_{X_2}(b)=-\sum_{v\mid b,v\le X_2}\mu(v),\qquad
       w_{X_3}(d)=-\sum_{z\mid d,z\le X_3}\mu(z)
\]
并写 \(b=v x,\ d=z y\)。\(b=1\) 或 \(d=1\) 在原 Vaughan 余项支撑之外，完整展开仍保留 \(b,d>1\)；在本节长 x、y 的子区内自动满足。现在 \(s=a v\ell,\ t=c z r\)，且 x、y 状态为普通整数，两侧 \(\mu(v)\theta_\ell\)、\(\mu(z)\theta_r\) 进入系数。有效素数 \((\ell r,n)=1\) 的原筛选也仅在系数中。因 \(s\) 的前缀有 (5) 的结构，若
\[
 17(\log_n X+\log_n Y)+5\min(\log_n X,\log_n Y)>19
\]
有固定余量，则该展开盒为 \(O_K(nL^{-K})\)。可累计所有这类对数多个盒。不必先限制两个有效素数的乘积接近 \(n^{o(1)}\)。例如原盒 \(A=n^{13/48}, C=n^{3/8}\)，若 \(\ell,r,v,z\) 的指数分别是 \(7/40,1/12,1/16,1/20\)，则 x、y 的指数均为 \(59/120\)，而 \(\ell r\) 的指数为 \(31/120\)，远超第十四轮极小有效素数区的上限。这里删除的是再次展开后满足明确长因子条件的有符号子和。

若右侧未分拆，则在原 c 上展开 \(w_U(c)\)，写 \(c=z y,\ z\le U\)，取 \(t=z q\) 并保留原 c 带。这时 c 带不能只用 t 的盒来表达，但固定 z 后，y 的端点可直接作为函数 \(G(y)\) 的截断。若需光滑这些额外锐端点，可用下述做法保持统一性：先对 c 分带使用对数宽过渡，边界代价由原盒的 Parseval 控制，再做两边 Vaughan 传递。对光滑 c 带，Mellin 变换把 \(G_0(z y/C)\) 分到 z 列和 y 列，成本如第 3 节。这也允许同一长因子判据用于部分右侧未分拆盒。若要单独处理原 c 锐端点，不宜先在已经挑出的人工展开项上套用原真素数边界界。

## 5. 一条替代归约

可以回到第十二轮已经归约好的原全圆系数，对 p、q 各施行两层或任意固定层数的 Heath–Brown 恒等式。以两层为例，令 \(Z_2=\lceil\sqrt{2n/A}\rceil\)。对 \(p\le n/a\) 有
\[
       \Lambda(p)=2(\mu_{\le Z_2}*\log)(p)
          -(\mu_{\le Z_2}*\mu_{\le Z_2}*1*\log)(p).
\]
右侧同取 \(Z_3=\lceil\sqrt{2n/C}\rceil\)。恒等式因为
\(\bigl(\delta_1-1*\mu_{\le Z_2}\bigr)^{*2} *\Lambda\) 仅支撑在 \(p>Z_2^2\) 得到。用第 3 节相同的光滑二分分割，至少一侧存在光滑因子长度 \(\gg \sqrt n L^{D_1}\) 的盒可按第十四轮 Type-I 交换删除：该侧其余因子的总乘积 \(\ll n/(A X)\)，乘 A 后远低于原另一乘积的联合平方根。若两侧都属于这一 Type-I 类，按第十四轮恒等式扣一次交集。交集的另一侧是短因子长光滑权的卷积，需核对其小导子 Siegel–Walfisz，由短因子固定后对长光滑变量作完整周期和及部分求和得到。其余盒中，只要两侧各有一个光滑因子并满足 (4)，用第 2、3 节直接删除。这样余下的全圆系数可以选用一个没有任何真素数列、且缺少符合 (4) 的成对长光滑因子的精确分解；\(\mu\) 权和原 \(w_U\) 符号仍在。

目前不能把 (4) 推广到所有这种 Heath–Brown 盒。例如最小原盒的 \(p\asymp n^{3/4},q\asymp n^{2/3}\) 中，两层恒等式允许每侧的两个光滑因素分别约 \(n^{3/8},n^{1/3}\)，四个 μ 因子取常数尺度。这些是允许的真实尺度，既未通过 Type-I 判据，也未通过 (4)。若把中等光滑因子成对合并，得到的是截断除数列；不能直接把合并列的系数当成光滑函数。此处可转到带截断区间的移位除数估计，或直接在第 4 节保留的非零格频上利用两条 Möbius 列的抵消。[Heath–Brown 原论文](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/D6C21FF61C1489E5856AA5ED276CB0A9/S0008414X00033307a.pdf/prime-numbers-in-short-intervals-and-a-generalized-vaughan-identity.pdf)

## 6. 一列长平滑因子对两列中等平滑因子

还有一片不能由 (4) 删除的盒，可改用二维 Poisson。考虑
\[
       s x+t u v=n,\qquad
       s\asymp S,\ t\asymp T,\ x\asymp X,\ u\asymp M,\ v\asymp N.
\]
三列 \(x,u,v\) 平滑，\(\alpha_s\) 保留 (5)，\(\beta_t\) 除数有界。乘积 \(SX,TMN\) 同样接近 n 到固定次对数，\(M,N\gg n^\xi\)。若
\[
                         S^{3/2}T\le n^{1-\delta}
\tag{8}
\]
有固定余量，则此盒为 \(O_K(nL^{-K})\)。证明无需把 \(u v\) 的除数系数当成平滑函数。

先在绝对预算中剔除 \((s,n)>G=n^\rho\)，其中 \(\rho>0\) 固定且远小于 \(\delta,\xi\)。将 \(m=sx,n-m=tuv\) 分别按整数归组，每个 m 的带权分解数至多 \(n^\varepsilon\)。若 \(g\mid (s,n),g>G\)，则 \(g\mid m\)，所以这部分 \(\ll_\varepsilon n^{1+\varepsilon}/G\)。余下固定 \(h=(s,t)\mid n\)，记 \(s_0=s/h,\ b_0=n/h\)。对 \(u v\equiv b_0\overline{(t/h)}\pmod{s_0}\) 完成 u、v 两个变量。令 \(b\) 为该余类，\(W(u,v)=F((n-tuv)/s)G_1(u)G_2(v)\)。其二维 Fourier 变换满足
\[
 |\widehat W(j/s_0,k/s_0)|
   \ll_J MN L^{O_J(1)}(1+|j|M/s_0)^{-J}(1+|k|N/s_0)^{-J}.
\]
这由两个变量的归一偏导和乘积近饱和假设直接得出。完全和的精确式为
\[
 \sum_{\substack{u,v\bmod s_0\\uv\equiv b\bmod s_0}}
       e((j u+k v)/s_0)
    =\sum_{a\mid(s_0,b,k)}a\,
       S\!\left(j,\frac{k}{a}\frac{b}{a};\,\frac{s_0}{a}\right),
\tag{9}
\]
其中右边 \(S\) 是普通 Kloosterman 和。固定 \(a=(u,s_0)\) 后，\(u/a\) 为单位，v 的 a 个提升恰在 \(a\mid k\) 时留下。取 b 的任一整数代表均可。

尾频在上述 Fourier 界下可截去到 \(|j|\le n^\varepsilon s_0/M,\ |k|\le n^\varepsilon s_0/N\)。当 \(j k\ne0\)，由 Weil 界和 \(a\le(s_0,b)\le(s,n)\le G\)，(9) 为
\[
       \ll_\varepsilon n^\varepsilon\sqrt{s_0 G}\,(j,s_0)^{1/2}.
\]
在任意 \(H\ge1\) 上，\(\sum_{1\le|j|\le H}(j,s_0)^{1/2}\ll H\tau(s_0)\)。若频段上端小于 1，该非零段为空。乘二维归一 \(MN/s_0^2\)，得到每个 s、t 的非零双频预算 \(\ll_\varepsilon n^\varepsilon\sqrt{s_0 G}\)。在 \(j=0,k\ne0\) 时，(9) 中 Kloosterman 和退为 Ramanujan 和；\(\bigl((k/a)(b/a),s_0/a\bigr)\le(k,s_0)(b/a,s_0/a)\)，且 \(a(b/a,s_0/a)=(b,s_0)\le G\)。故该轴贡献 \(\ll_\varepsilon n^\varepsilon G M/s_0\)。另一轴同理 \(\ll_\varepsilon n^\varepsilon G N/s_0\)，用 \(\sum_{1\le|k|\le H}(k,s_0)\ll H\tau(s_0)\)。对 \(h\mid n\) 求和，每层 s、t 数目至多 \(O(ST/h^2)\)。所有非零频率连同两列权的预算于是为
\[
       O_\varepsilon\bigl(n^\varepsilon G\,(S^{3/2}T+T(M+N))\bigr).
\tag{10}
\]
因 \(T(M+N)\ll n L^D(1/M+1/N)\)，(8) 和 \(M,N\) 的正幂长度有足够余量。只需经典复合模数 Weil 界，不要求 \(s_0\) 是素数。[Weil 界的复合模数形式，Bettin–Chandee 附录 A](https://arxiv.org/pdf/1502.00769)

二维零频带权为
\[
 \frac hs\sum_{\substack{a\mid s/h\\a\mid n/h}}\;\sum_{e\mid s/(ha)}
       \frac{\mu(e)}e
       \iint W(u,v)\,du\,dv .
\tag{11}
\]
这是 (9) 在 \(j=k=0\) 的 \(\sum_{a\mid(s_0,b)} a\varphi(s_0/a)\) 除以 \(s_0^2\)。固定 t，积分和归一于 s 的一阶变化至多 \(MN L^{O(1)}\ll (n/t)L^{O(1)}\)。恢复所有 s 上的零频只付 \(O_\varepsilon(n^{1+\varepsilon}/G)\)：由 (11) 的粗界 \(n^{1+\varepsilon}h/(s t)\)，对 \(h\mid n\) 与 \(g\mid n,g>G,[h,g]\mid s,h\mid t\) 求和即可。

对恢复后的零频，取 \(d\) 来容斥 \((s/h,t/h)=1\)。对 s、t 的倍数约束成为 \(h[a e,d]\mid s,\ h d\mid t\)。绝对预算归一后为
\[
 \frac{\tau(h a e d)^{O(1)}}{h\, e\,d\,[a e,d]},\qquad h a\mid n .
\]
这可累计：\(\sum_d\tau(d)^O/(d[a e,d])\ll \tau(ae)^{O(1)}/(a e)\)，展开 \((a e,d)\) 后用 \(\sum_m\tau(m)^{O(1)}/m^2<\infty\)。因此 \(\sum_{h,a:\ h a\mid n}\) 只付带除数权的调和和，e 的权至多 \(e^{-2}\) 乘固定阶除数函数。若 \(h[a e,d]>n^\kappa\)，则 h、a、e、d 中至少一个大于 \(n^{\kappa/4}\)。前三个的大值由上述和直接给出幂次尾差；大 d 使用 \([a e,d]\ge \sqrt{a e d}\)，把 d 的 \(d^{-3/2}\) 尾差提出，其余对 \(h a\mid n\) 的和至多 \(n^\varepsilon\)。在剩余模数 \(h[a e,d]\le n^\kappa\) 上，由 (6) 化掉 s 列，给出任意对数节省。结合 (10) 即证明 (8)。

这一结算可接入第 4 或第 5 节：把 s 写成 \(a\) 乘左侧的其余算术因子，右侧保留两列平滑变量。例如 \(A\asymp n^{27/100}\)、\(C\asymp n^{19/50}\)，左侧选一个长 \(n^{49/100}\) 的平滑因子，右侧展开 \(w_U(c)\) 的因子在 \(n^{1/200}\) 附近，留下 \(n^{3/8}\) 的 c 余因子，再从右侧 von Mangoldt 展开选一列 \(n^{2/5}\) 的光滑因子。此时 \(S\asymp n^{51/100}\)、\(T\asymp n^{9/40}\)，(8) 左端约为 \(n^{99/100}\)。右侧两列分别在 \(3/8,2/5\)，均达不到第 2 节的双平滑判据。乘积截断的 Mellin 分离可沿用第 3 节；在右侧给 t、u、v 同时乘同一个 Mellin 角色即可。

## 7. 任意固定列数的零频统一消去

第 6 节的零频论证可以统一到 Heath–Brown 展开的每一个盒。左边固定选一列光滑 \(x\)，其余归入仍含 (5) 的 s 列；右边保留任意固定数目 \(j\ge1\) 的光滑 \(u_i\)，其余归入 t 列。取
\[
                  s x+t\prod_{i=1}^j u_i=n,\qquad u_i\asymp M_i.
\]
对 \(h=(s,t)\mid n\)，\(m=s/h\)，\(b=(n/h)\overline{t/h}\bmod m\)，在右边 j 个变量上 Poisson。写 \(R_{j,m}(b)\) 为模 m 的完全乘积同余 \(\prod u_i\equiv b\) 的解数，\(D_{j,m}=R_{j,m}/m^{j-1}\)。固定第一个变量与 m 的 gcd，有
\[
 D_{1,m}(b)=1,\qquad
 D_{j,m}(b)=\sum_{g\mid(m,b)}\frac{\varphi(m/g)}{m/g}\,
                          D_{j-1,m/g}(b/g).
\tag{12}
\]
这里 \(g^{j-1}\) 个提升已包含在归一化中，右端不因 b 乘单位而改变。递推展开，令 \(G_i=g_1\cdots g_i,\ A_*=G_{j-1}\mid(m,n/h)\)，每个链的系数为
\[
           \prod_{i=1}^{j-1}\ \sum_{e_i\mid m/G_i}\frac{\mu(e_i)}{e_i}.
\tag{13}
\]
空积对应 \(j=1\) 的原行列式零频。

Poisson 零项为 \(h D_{j,m}(b)/s\) 乘光滑积分；积分及其归一 s 导数均 \(\ll (\prod_i M_i)L^{O(1)}\ll (n/t)L^{O(1)}\)。在 (13) 中置 \(Q_*=[G_1 e_1,\ldots,G_{j-1}e_{j-1}]\)，并用 \(d\) 容斥 \((s/h,t/h)=1\)。接下来两个倍数条件是 \(h[Q_*,d]\mid s\)、\(h d\mid t\)，且 \(h A_*\mid n\)。归一绝对基数预算因而为
\[
 \frac{\tau(h Q_*d)^C}{h\,d[Q_*,d]\prod_i e_i}
\tag{14}
\]
乘固定次 L。先对 d 求和，得到 \(\ll \tau(h Q_*)^{O(1)}/(h Q_*\prod_i e_i)\)。又 \(Q_*\) 是 \([A_*,e_1,\ldots,e_{j-1}]\) 的倍数。各 \(e_i\) 平方自由，故 p 不整除 \(A_*\) 时 Euler 因子为 \(1+O_j(p^{-2})\)，因为有选择时最少支付一个 \(e_i\) 中的 p 和最小公倍数中的 p。p 整除 \(A_*\) 时，在提出 \(p^{-v_p(A_*)}\) 后只付 \(1+O_j(p^{-1})\) 及除数因子。因此对 e 的和 \(\ll_j\tau(A_*)^{O(1)}/A_*\)，分组后的 \(g_i\) 链数也只有固定阶除数因子。对 \(hA_*\mid n\) 的和为调和预算。

若 \(h[Q_*,d]>n^\kappa\)，在 (14) 乘 \((h[Q_*,d])^\lambda n^{-\kappa\lambda}\)，固定 \(0<\lambda<1/4\)。用 \([Q_*,d]\le Q_* d\) 及 \(Q_*\le A_*\prod_i e_i\)。d 的和仍绝对收敛：展开 \((Q_*,d)=\sum_{u\mid(Q_*,d)}\varphi(u)\)，得到 \(\sum_{u\mid Q_*}\tau(u)^C/u^{1-\lambda}\ll\tau(Q_*)^{O(1)}\)。Euler 因子在 \(p\nmid A_*\) 变为 \(1+O_j(p^{-2+\lambda})\)，仍可乘。最后对 \(h,A_*\) 只损失 \(n^\varepsilon\)，给出幂次尾差。在低倍数 \(h[Q_*,d]\le n^\kappa\) 使用 (6) 和分部求和，得到任意对数节省。故所有这些盒的完全零频均可删去，含第 6 节未覆盖的中央尺度。余项准确是右侧 Poisson 向量中至少一个分量非零的部分。

## 8. 接续时仍需覆盖的形状

两条行列式估计都逐点保留 n，并且都通过原 \(w_U\) 的倍数前缀使主项消失。具体未覆盖的盒包括：两边各有两列接近 \(n^{1/3}\) 的平滑因子，但没有接近平方根的单列，且 \(S^{3/2}T\) 和交换两侧后的对应值都超过 n。对这样的盒，二维 Poisson 留下的 Kloosterman 和需要在模数或频率上进一步平均。单纯把相近的两列合并会得到截断除数函数。对第十四轮的另一条归约，若两个有效素数都在平方根的对数邻域内，原 b、d 只有约 \(n^{1/4}\) 和 \(n^{1/6}\) 或更短；第 4 节的直接打开法无法在左侧产生接近平方根的光滑因子。Pascadi 的超平方根卷积定理 5.2 也不能直接代换，因为其余类大小限于 \(x/12\)，此处逐点目标与左右乘积同阶。[Pascadi 定理 5.2](https://arxiv.org/html/2611.34917v1)

复核了 53,361 个二维完全和的整数分圆多项式恒等式、3,456 个带最大公因子的受限 Möbius 前缀恒等式和 7,056 个高维局部密度递推实例，并用有理数核对指数阈值。以上为书面解析证明。17:25（北京时间）再次回读，冻结题和父格仍未证、未解决；十个既有工具审核仍开放且暂无评论，本轮未投稿。
