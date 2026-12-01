# Low frequencies after one Poisson completion

We keep the original signed linear term at a fixed even target and complete only the ordinary integer column. Given a left Möbius step of scale \(R=n^{\rho+o(1)}\), the benchmark box permits removal of all signed frequencies
\[
0<|h|\le n^{\min(3/16,\;79/480+2\rho/3)-\delta}.
\]
The Type-II estimate groups the frequency \(h\), left divisor \(c_*\), and one Vaughan factor \(m\) into the single residue \(h\overline{c_*m}\). The collision bound follows by counting integer products \(h c_*'m'\) in residue classes. The low-frequency estimate retains the genuine prime coefficients before Vaughan's identity and the complete primitive-conductor correction. The same proof applies to the ordinary completion and the single-label completion, including the branch in which the label divides the left divisor. Section 5 also gives a separate all-frequency Type-I budget and a shorter low-frequency cutoff for the ensuing two-factor remainder. Section 6 gives a power-saving zero-frequency bound for dispersion in the long Vaughan factor. The nonzero correlations and the frozen lemma remain open.

固定原目标 \(n\)，继承原高导子线性和及其单标签式。只完成左侧普通整数列，右侧仍为真素数 \(p\)。Vaughan 分拆后，将一个素数因子变量、左 Möbius 步长和未完成的频率合在同一个模分数中。下文给出直接从原线性和删除一段低频的幂次估计。该估计自身使用经典 Vaughan 恒等式、Weil 界及有限正交。从单标签式出发时，原单标签归约仍使用 OpenAI 已公开的 Dirichlet \(7/8\) 无零定理。[原线性和 (2)、单标签 (14)、联合 CRT (15)](prime-dispersion-near-ratio-transport.md) · [Vaughan 恒等式的标准形式及 Kloosterman 完成](https://arxiv.org/pdf/1301.6372) · [OpenAI 无零定理](https://github.com/openai/math/blob/main/lean/docs/003.md)

## 1. 线性频率截断的预算

沿用 \(N=n/e,\ J=A/e,\ X=JP,\ Y=U/e,\ q\asymp Q,\ f=qd\asymp F,\ s=qv,\ d\mid v\le Y\)。设 \(Q\gg U,\ q\nmid n,\ P/Q\ge n^\lambda\)（固定 \(\lambda>0\)），保留原 \(P>U\) 及 \(j<q\)。用单标签式时再设 \(b<q\) 在整个传输支持上成立，且 \(Z^2>U\)。这两项在代表盒成立。去掉 \(p\mid n\) 后，物理和可按原端点预算平滑化。

把左 Möbius 因子的有效步长分为二分区间 \(c\asymp R\)。单标签中 \(t\mid c\) 的独立支路用 \(c/t\asymp R\) 定义 \(R\)。设 \(B\ge1\)，保留有符号的 \(0<|h|\le B\)。对每一 \(R\) 带，原线性低频贡献在固定 \(e\) 下满足

$$
 \ll_\varepsilon n^\varepsilon X
 \left[
 \frac BQ+\frac{B K^2\sqrt F}{P}+\frac B{\sqrt P}
 +\left(\frac{FB}{RP}+\frac{B^2}{\sqrt P}
                     +\frac{B}{RK}+\frac{B^2}{Q}\right)^{1/2}
 \right] ,
 \tag{1}
$$

其中 \(1\le K\le \sqrt P/4\) 是 Vaughan 的两切点，所有尺度均为 \(n\) 的固定幂次以内。常数可吃掉平滑窗的归一变差，具体见第 4 节。允许取任意更短的单侧频率前缀或区间。式 (1) 同时适用于原一维完成和单标签联合完成。

## 2. 真实投影、互素掩膜和一维完成

在互素掩膜上，平方自由 \(f\) 的投影展开为
\(\sum_{g\mid f}\eta(f/g)A_g\)，其中
\(A_g(z)=c_g(z)/g\)，
\(\eta(k)=\mu(k)/(k\varphi(k))\)。
它来自局部式 \(\Pi_r=A_r-1/(r(r-1))\)。右端参数为 \(N-jp\)，或单标签时为 \(N-\bar t bp\)。可以先整体删除 \(q\nmid g\) 的项，代价 \(O_\varepsilon(n^\varepsilon X/Q)\)。确实，漏掉 \(q\) 付 \(1/(q(q-1))\)，而在 \(M=N-jp\) 或 \(M=tN-bp\ne0\) 上有 \(\sum_{a\le Y,\, a\ {\rm squarefree}} |A_a(M)|\ll \tau(|M|)\log(2Y)\)。对剩余的 \(f/g\) 付绝对收敛和，对 \(v/d\) 付调和和。单标签情形以共同概率权控制 \(\nu_s\)，并用 \(\sum_{b\asymp ZJ}|A_t(b)|\ll J+1\)；\(p\nmid n\) 且 \(p>t\) 保证上述整数非零。

在两式中将 \(a\mid ej\) 或 \(a\mid eb\) 改成步长 \(c=a/(a,e)\)。对固定 \(c\) 的合并系数大小至多 \(2\tau(e)\)，原截点及符号照留。先限制 \((c,s)=1\)，然后对其余互素掩膜以 \(l\mid s\) 容斥，令 \(j=clx\) 或 \(b=clx\)。因原整数列小于 \(q\)，\(q\mid l\) 的整项为空。记 \(r=(l,g),\ g_1=g/r\)；在 \(r\) 上 \(A_r(N-\bar t clxp)=\mu(r)/r\)，且 \(g_1\ge q\)。此处未搬运情形读作 \(t=1\)。保留的模满足 \((Ncl,g_1)=1\)。原盒的真 \(p\) 大于 \(s\) 的所有素因子，故它在 \(g_1\) 上为单位。

未搬运时，Poisson 直接在 \(x\asymp J/(cl)\) 上完成。单标签且 \(t\nmid c\) 时，用原式 (15) 在模 \(g_1t\) 完成 \(x\asymp ZJ/(cl)\)。两个情形都留下快速相位 \(e_{g_1}(-Nh\,\overline{clp})\)。单标签且 \(t\mid c\) 时，令 \(c=t c_0\)，有 \(A_t(b)=1-1/t\)，并在模 \(g_1\) 完成 \(x\asymp ZJ/(tc_0l)\)，相位改为 \(e_{g_1}(-Nh\,\overline{c_0lp})\)。三个表达式中 \(h\) 均与 \(g_1\) 互素，联合完成的一种另要求 \(t\nmid h\)。均无 \(h=0\) 项。以 \(c_*\) 统记实际入相位的 \(c\) 或 \(c_0\)，则每个固定 \(q,v,d,g,l,t\) 的截断和形如

$$
 \frac{J}{R l g_1}
 \sum_{\substack{0<|h|\le B\\(h,g_1)=1}}
 \sum_{\substack{c_*\asymp R\\(c_*,g_1)=1}}\sum_p
 (\log p)\,\alpha_{c_*}\,\mathcal W(c_*,h,p)
                 e_{g_1}(-N\bar l\,h\,\overline{c_*p}).
 \tag{2}
$$

省略的单位筛、标签筛、\(p\mid n\) 筛分别留在对应坐标。来自 \(t/Z\)、\(R/c_*\) 或 \(1-1/t\) 的因子进入 \(\mathcal W\)。式 (2) 尚未乘 \(r\) 的局部因子。边界和平滑完成权都允许依赖原固定模数。

## 3. Vaughan 的 Type-I 与 Type-II

先对分离的坐标前缀做估计。为展开 \(\Lambda\)，将真 \(p\) 改成素数及素幂列并补回 \(p\mid n\)。所有被新增的非零项至多 \(O(\sqrt P(\log n)^{O(1)})\) 加上整除 \(n\) 的素数，按绝对值代价 \(O_\varepsilon(n^\varepsilon J B\sqrt P/(l g_1))\)。原 \(p\)-区间 \(p\asymp P\) 已固定。所有整数因子都限制在 \(g_1\) 的单位上。

用两切点 \(K\) 的 Vaughan 恒等式
\(\Lambda=\mu_{\le K}*\log+\Lambda_{\le K}-\mu_{\le K}*\Lambda_{\le K}*1+\mu_{>K}*\Lambda_{>K}*1\)。
单独的 \(\Lambda_{\le K}\) 在 \(p\asymp P\) 不出现。Type-I 为 \(p=mu\)、\(m\le K^2\)，长变量 \(u\) 的权为 \(1\) 或 \(\log u\)。短系数以 \(n^\varepsilon\) 控制。对固定 \(m,c_*,h\)，用完整周期、Weil 界及余段完成，得到

$$
 \left|\sum_{u\in I,\ (u,g_1)=1}e_{g_1}(a\bar u)\right|
 \ll_\varepsilon n^\varepsilon\left(\frac{P}{m g_1}+\sqrt{g_1}\right)
 \quad ((a,g_1)=1,\ |I|\ll P/m).
 \tag{3}
$$

完整周期是平方自由模数的 Ramanujan 和，绝对值为一。余段的完成用 \(S(b,a;g_1)\ll \tau(g_1)\sqrt{g_1}\)，此处 \(a\) 为单位。由分部求和同样处理 \(\log u\)。因此 Type-I 的未归一预算为 \(n^\varepsilon R B(P/g_1+K^2\sqrt{g_1})\)。

Type-II 写为 \(p=mu\)，两因子 \(>K\)，短侧按 \(m\asymp M\) 重命名，\(M\ll\sqrt P\)，并有 \(u\asymp P/M\)。两系数均为 \(n^\varepsilon\) 量级。可先用两个二分带，令较短二分带为 \(m\)，交叠时只改变固定倍数。组合 \(a=c_*m\asymp RM\)，其绝对重数由 \(\tau(a)\) 支付。分数 \(h\bar a\bmod g_1\) 的二阶质量为

$$
 \ll_\varepsilon n^\varepsilon B R M
                       \left(1+\frac{BRM}{g_1}\right).
 \tag{4}
$$

证明是两份分数相等时 \(ha'\equiv h'a\bmod g_1\)。令 \(z=ha',\ z'=h'a\)，两者是绝对值 \(O(BRM)\) 的非零带符号整数，每个 \(z\) 的因式分解数至多 \(2\tau(|z|)\)。略去两边对分解的进一步限制，在每个 \(z\) 上数其同余的 \(z'\) 即得。单位变量 \(u\) 取逆是剩余类的置换，所以其二阶质量为 \(O_\varepsilon(n^\varepsilon (P/M)(1+P/(Mg_1)))\)。有限加性 Parseval 及 Cauchy–Schwarz 将 (2) 内部 Type-II 和控制在

$$
 \ll_\varepsilon n^\varepsilon
 \sqrt{g_1 B R P\left(1+\frac{BRM}{g_1}\right)
                         \left(1+\frac{P}{Mg_1}\right)} .
 \tag{5}
$$

积区间 \(mu\in I\) 可以按 \(\log m+\log u\) 作 Mellin 分离，截断成本为固定次对数。具体可把 \(p\) 前缀的端点选在半整数，取 Perron 高度 \(n^A\) 且 \(A\) 够大，整数 \(mu\) 离边界至少半个单位，误差小于任意预定负幂。分离引入的纯相位不改 (3) 所用对数型权（Type-I 在固定 \(m\) 时可直接用原区间），也不改 (4)–(5) 的系数绝对上界。乘 \(J/(Rl g_1)\) 后，Type-II 相对于 \(X/(l g_1)\) 的平方预算为

$$
 \frac{g_1B}{RP}+\frac{B^2 M}{P}+\frac B{RM}+\frac{B^2}{g_1}.
 \tag{6}
$$

这里已包括当 \(BRM>g_1\) 的模碰撞，不需要假设整数乘积小于模数。

## 4. 窗权和外参数

对物理窗先用宽 \(n^{-\kappa}\) 的归一过渡带，\(\kappa>0\) 固定且可任意小。沿用原锐窗预算 (7)，误差在 \(P/Q\) 有固定幂次余量的盒中为幂次节省。平滑窗支持在 \(x/(J/(cl))\) 或 \(x/(ZJ/(cl))\) 的固定紧区间上。完成后把 \(c_*\)、\(h\) 及 \(p\) 分二分带。对完成窗的混合归一导数作分部积分，用 \((\xi\partial_\xi)^a=\sum_{j\le a}d_{a,j}\xi^j\partial_\xi^j\) 并在原紧支撑积分中再作 \(j\) 次积分，得到一致的 \(n^{O(\kappa)}\) 变差界。这里 \(\xi\) 是完成后的实 Fourier 参数。故三坐标分部求和把估计转移到 (2)，任一固定节省均可用足够小的 \(\kappa\) 保留。此处理允许原随 \(q\) 移动的乘积窗。

由 \(g_1r=g\) 可将外参数用以下绝对和支付。记 \(a=g/q,\ k=f/g,\ m=v/d\)，则

$$
 \sum_{q,v,d,g:\,q\mid g}\frac{\log q}{rg_1\,\varphi(v/d)}
     \frac{\tau(s)}{(f/g)\varphi(f/g)}
 \ll_\varepsilon n^\varepsilon
 \sum_{q\asymp Q}\frac{\log q}{q}
 \sum_{a\le Y}\frac1a
 \sum_{k\le Y}\frac1{k\varphi(k)}
 \sum_{m\le Y}\frac1{\varphi(m)}
 \ll_\varepsilon n^\varepsilon .
 \tag{7}
$$

此处 \(rg_1\) 读作每个 \(l\) 层对应的不变积 \(g\)，\(\tau(s)\) 支付所有 \(l\)。已可丢掉归一中的 \(1/l\)。标签由 \(\sum_t\nu_s(t)=1\) 支付。用 \(K\le M\ll\sqrt P\)、\(q\le g_1\le F\) 于 (6)，并合并素幂及 Type-I，便得 (1)。对 \(e\) 累加使用 \(JP\ll nL^{O(1)}/e\) 和前阶段的除数预算。

## 5. 代表盒及保留频段

取 \(P=n^{3/4+o(1)},\ Q=n^{9/20+o(1)},\ F=n^{41/80+o(1)},\ J=n^{1/4+o(1)}\)。若 \(R=n^{\rho+o(1)}\)、\(0\le\rho\le1/16\)，取

$$
 K=n^{79/480-\rho/3+o(1)},\qquad
 1\le B\le n^{\,\min(3/16,\ 79/480+2\rho/3)-\delta},
 \tag{8}
$$

其中 \(\delta>0\) 固定，即可把整个截断段以 \(O_\delta(n^{1-\eta})\) 删除，某个 \(\eta>0\)。因为 \(3(79/480)=3/4-41/160\)，式 (1) 中 \(B K^2\sqrt F/P\) 和 \(B/(RK)\) 同时有余量，\(B^2/\sqrt P\) 给 \(3/16\) 的上限。其他条件在该盒均有固定余量。特别地，全部真实步长都有 \(79/480-\delta\) 的统一低频阈值，\(\rho\ge11/320\) 时达到 \(3/16-\delta\)。该截断直接作用于原线性和，且仅完成左侧一列，不依赖先前双列 Poisson 的乘积频率截断。

在 \(l=1,\ g_1\asymp F\) 的代表层，Poisson 自然上端约为 \(n^{21/80+\rho+o(1)}\)。高于 (8) 的频率仍需要新估计，尤其是分数碰撞主规模 \(1+BRM/g_1\) 与另一侧剩余类质量的积。冻结引理未闭合。

同一盒还可以采用独立的完整 Type-I 归约。直接在未完成的 (2) 前原本原和中作 Vaughan 分解，每个固定原 \(j,m\) 的 \(u\) 前缀在模 \(f\) 完整周期均值为零，因每个本原角色非主，且 \((jm,f)>1\) 时整项为零。单位延拓的 \(\sum_{x\bmod f}|\Pi_f(x;N)|\le 2^{\omega(f)}\)，来自局部投影的绝对和。如保留 \(u\) 对 \(v/d\) 及 \(n\) 的互素掩膜，先对相应除数容斥，重标步长仍与 \(f\) 互素。因此每个 \(u\) 前缀只付 \(n^\varepsilon\)，原锐 \(p\) 与乘积窗在固定 \(j,q\) 时只是区间。外族的绝对权质量为 \(\ll_\varepsilon n^\varepsilon F\)，因为 \(q,d\) 的数目为 \(O(F)\)，而 \(v/d\) 为调和和。用原 \(j\) 列权的绝对预算和原物理素幂误差，整个 Type-I 付 \(O_\varepsilon(n^\varepsilon J F K^2)\)，素幂另由物理和的除数界付 \(O_\varepsilon(n^\varepsilon J\sqrt P)\)。后者对固定素幂和 \(j\) 数 \(q\mid N-jp\)，并用投影常数项和小导子的绝对调和预算。这给 \(K<n^{19/160-\delta}\) 的另一选择，完整 Type-I 可移除。用同一未搬运的一维完成把 (5)–(7) 应用于 Type-II，可同时删除 \(B\le n^{19/160+\rho-\delta'}\) 的频率（取 \(0<\delta<\delta'\) 足够小）。这是较窄的低频截断，但剩余 \(p\) 权已是两条 \(>K\) 的卷积列。它与式 (8) 是两个各自完整的归约。

有限核验覆盖 1,920 个局部 CRT 与联合频率式、480 个分数与整数乘积的碰撞等式、101 组精确有理指数。解析预算由以上证明给出。

## 6. Type-II 长因子再分散的完整零频

在 §5 末尾的完整 Type-I 归约后，对剩余真权使用 \(p=mu\)、\(m\asymp M,\ u\asymp T=P/M\)，固定 \(R,B,M\) 三个二分尺度。这里 \(B\) 是 \(|h|\) 的上界，允许任意其内的频段。Vaughan 的 \(u\) 系数 \(\beta(u)\) 可在所有 \(q,v,d,g,l\) 行共用，因切点和因子方向已固定。其平方和 \(\ll_\varepsilon n^\varepsilon T\)。下文用于未搬运的原余项。同一计算适用于单标签形式中 (u) 系数共用的 Type-II 行。每行对 \(u\) 的快速核为
\(1_{(u,g_1)=1}e_{g_1}(a\bar u)\)，其中 \(a=-N h\,\overline{l c_* m}\) 为单位。窗的 \(u\) 依赖留在核外，原乘积窗也在其中。以下估计直接使用 §4 的光滑窗，无需在 \(u\) 上作一个依赖行的硬截断。

对 \(u\) 作 Cauchy–Schwarz，展开后在每对核上以 \(D=[g_1,g_1']\) 对 \(u\) 作 Poisson。快相位变成 \(e_D(A\bar u)\)，其中
\(A=(D/g_1)a-(D/g_1')a'\)。零频等于 \(c_D(A)/D\) 乘配对窗积分。积分在上述尺度上统一为 \(O_\varepsilon(n^\varepsilon T)\)。记总相关中的零频为 \(\mathcal Z\)，则

$$
 |\mathcal Z|\ll_\varepsilon n^\varepsilon T(JBM)^2
            \left(\frac1{Q^2}+\frac1{QBRM}\right).
 \tag{9}
$$

若 \(q\ne q'\)，则 \(A\) 在两个大素因子上都为单位。由 \(D\) 平方自由，零频均值的绝对值至多 \(1/(qq')\)。固定 \(q\) 时，式 (7) 的所有外权（含 \(1/g_1\) 和 \(1/r\)）总质量 \(\ll_\varepsilon n^\varepsilon/q\)，而每行内有 \(O(BRM)\) 个 \((h,c_*,m)\)，乘回 \(J/R\) 就给总质量 \(\ll_\varepsilon n^\varepsilon JBM\)。异 \(q\) 部分因此由 (9) 第一项控制。

若 \(q=q'\) 且 \(q\nmid A\)，均值至多 \(1/q\)，两行外权合并后再用 \(\sum_{q\asymp Q}q^{-2}\ll Q^{-1}\)。若 \(q\mid A\)，写 \(g_1=qd_1,\ g_1'=qd'_1\)，则相等条件是

$$
 h\,\overline{d_1 l c_* m}
     \equiv h'\,\overline{d'_1 l' c_*'m'}\pmod q .
 \tag{10}
$$

固定每行的 \(d_1,l\)，它们只是同一模分数族的单位重标。由 (4) 在模 \(q\) 下的计数及两行的 Cauchy–Schwarz，每对固定行满足 (10) 的绝对权质量至多 \(n^\varepsilon BRM(1+BRM/q)\)。此支路取零频均值绝对值至多一，除以全对数目量级 \((BRM)^2\) 后相当于 \(1/(BRM)+1/q\)。结合相同 \(q\) 的外权平方和即得 (9)。若使用标签权，行外 \(t,t'\) 仍由概率质量支付。

将 (9) 代回 Cauchy–Schwarz，可给零频分配线性误差预算

$$
 \ll_\varepsilon n^\varepsilon X
           \left(\frac BQ+\sqrt{\frac{B}{QRM}}\right).
 \tag{11}
$$

在代表盒，甚至包含 \(l\le Y\) 的自然第一完成上端 \(B\ll F RY/J\)（允许亚幂放大），其指数最多 \(31/80<9/20\)。式 (11) 给统一幂次节省。因此可把目标集中在第二次完成的非零相关，所需平方预算为 \(O_\eta(n^{-\eta}X^2/T)\)。二次完成中，最大约分模可达 \(F^2\)，平衡因子 \(M\asymp T\asymp \sqrt P\) 的自然频段可到 \(F^2/T=n^{13/20+o(1)}\)。

前面的逐导子估计在 \(l=1,\ B\asymp FR/J\) 时，即使把 (5) 的两个剩余类密度因子都取为一，(6) 的首项仍是 \(F^2/X=n^{1/40+o(1)}\)。因此还须证明跨模的有符号估计，或改换完成顺序。以上零频界已处理同 \(q\) 的模分数碰撞，且没有对目标 \(n\) 取平均。

§6 另有 5,184 组异模与同大素因子 CRT 关系核验，以及三组自然频段的精确有理指数核验。
