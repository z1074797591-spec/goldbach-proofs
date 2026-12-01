# Type-II 第（2，3）格的原素数分散与线性模型下界

冻结题为 [L-goldbach-cut-0b24030c66e5ac8d8507eca1](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1)。原素数 \(p\) 分散中，共因子、交叉公因子和低相关频率可以在全部原余盒中吸收。真实左 Möbius 权还允许去掉大素因子处的约分平均项，留下带符号的小导子投影和两个真除数条件。固定无零半平面给完整右 Möbius 前缀一个固定幂次的节省。在另一条二频路线中，允许逐导子独立取实短权的模型即使保留原双 Poisson 的线性测试，也可有 \(\Omega(n)\) 余项。均为书面解析推导。[上次的原素数分散式 (8)–(12)](primitive-shared-columns-and-prime-dispersion.md#3-在原素数变量上做分散)

## 1. 原素数分散的共因子估计

记 \(J=A/e,\ X=JP,\ N=n/e,\ L=\log n\)。保留 \(j\asymp J,\ x\asymp P,\ j\nmid N\)，其中 \(x\) 是对 \(p\) 作 Cauchy–Schwarz 后的整数变量。设 \(M_j(x)=N-jx\)。对平方自由 \(f=qd\) 且 \((N,f)=1\)，原投影分解为

$$
 \Pi_f(jx;N)=\prod_{r\mid f,\ r\ \mathrm{prime}}
       \left(1_{jx\equiv N\bmod r}-\frac{1_{(jx,r)=1}}{r-1}\right).
\tag{1}
$$

右除数 \(v=dm\) 的外权和对 \(m,m'\) 的调和预算沿用原式。以下记 \(j\) 列的算术权为 \(b_m(j)=w_U(ej)1_{(j,m)=1}\) 乘有界外相位和盒权。固定 \(m\) 后，同一个 \(b_m\) 用于全部导子。右 \(c\) 原端点可留在逐项有界掩膜中。只有在使用加性 Fourier 或 Poisson 时才先分离乘积前缀。

对于任意平方自由 \(a\) 且 \((a,N)=1\)，以 \(\Pi_1=1\)，由 (1) 有

$$
 \sum_{j'\asymp J}|\Pi_a(j'x;N)|
 \ll_\varepsilon n^\varepsilon(1+J/a).
\tag{2}
$$

若 \((a,x)>1\) 则每项为零。否则，展开约分平均项的绝对上界，对每个 \(r\mid a\) 在 \(j'\) 上计单一模 \(r\) 的类。于是左侧至多 \(\sum_{r\mid a}(J/r+1)/\varphi(a/r)\)，分开 \(J/r\) 和端点项即得 (2)。固定 \(x,j'\)，由 \(M_{j'}(x)\ne0\) 还有

$$
 \sum_{g\le n^{O(1)}}|\Pi_g(j'x;N)|
 \ll L\tau(|M_{j'}(x)|)\ll_\varepsilon n^\varepsilon ,
\tag{3}
$$

其中只对与 \(N\) 互素的平方自由 \(g\) 求和，可纳入 \(g=1\)。将 (1) 展开后，先对 \(r\mid M_{j'}(x)\) 求和，再用 \(\sum_{b\le n^{O(1)}}1/\varphi(b)\ll L\)。因此 (3) 对全导子及抽去一个因者后的导子均适用。

现在保留满足 \((f,f')\ge B\) 的配对。固定 \(x,j,f\)，再选 \(a\mid f,\ a\ge B\) 并令 \(a\mid f'\)。平方自由性给 \(\Pi_{f'}=\Pi_a\Pi_{f'/a}\)。先对 \(f'/a\) 用 (3)，再对 \(j'\) 用 (2)。用 \(n^\varepsilon\) 支付 \(f\) 的因子数、短列点态界和外权。剩下 \(f\) 的和再用一次 (3)。由 \(x,j\) 数目，混合能量的绝对质量至多

$$
 \ll_\varepsilon n^\varepsilon PJ(1+J/B).
\tag{4}
$$

同式适用于 \((j,f')\ge B\) 或 \((j',f)\ge B\)。证明固定 \(x,j,f\) 后从 \(j\) 取 \(a\mid j,\ a\ge B\)，其余顺序不变。三类取并集时可先加去重掩膜再取绝对值。故 \(B=n^\delta\) 时可删去全部大共因子和大交叉公因子，即使 \(C\) 降至原第三带下界附近。共享 \(q\) 用 \(a=q>J\)，全范围的能量为 \(O_\varepsilon(n^\varepsilon PJ)\)，代回原线性和为 \(O_\varepsilon(n^\varepsilon P\sqrt J)\)，累计为 \(O_\varepsilon(n^{7/8+\varepsilon})\)。共享 \(d\) 在任何固定正幂 \(D\) 上均可吸收。各结论在整数域中成立，和双频光滑体积无关。

### 对数级的总能量基线

将 (3) 的除数上界留到最后。令 \(g_j=(j,N)\)。整数 \(|M_j(x)|/g_j\) 分成至多两个互素余类，模数 \(j/g_j\)，上界 \(O(N/g_j)\)。由 \(j\ll n^{1/3}/e\)，此模数 \(\ll (N/g_j)^{1/3}\)。对 \((N/g_j)^{3/4}\) 以上的二分段，对 \(\tau^2\) 使用 Shiu 估计。每段的模数至多为该段长度的 \(4/9\) 次幂。更小的取值用 \(\tau(k)^2\ll_\varepsilon k^\varepsilon\) 和余类计数，成本仍低于同一预算。由 \(N\ll JP L^{O(1)}\) 和 \(j/g_j\) 对 \(\varphi(j/g_j)\) 的比值上界，得到

$$
 \sum_{x\asymp P}\tau(|M_j(x)|)^2
 \ll P\tau(g_j)^2L^{O(1)} .
\tag{5}
$$

由 \(|w_U(ej)|\le\tau(e)\tau(j)\)、\(\tau(g_j)\le\tau(j)\)，再对 \(j\) 使用固定阶除数矩。对每个 \(x\) 使用 Cauchy–Schwarz 合并 \(J\) 个短列，得到

$$
\sum_{x\asymp P}
 \left(\sum_{j\asymp J}|b_m(j)|\sum_f|\Pi_f(jx;N)|\right)^2
 \ll \tau(e)^2 P J^2 L^{O(1)} .
\tag{6}
$$

实际原盒权、导子截断和 \(m\) 前缀可按原固定次对数预算带入 (6)。若只取 \(|j-j'|\le\Delta\)，逐 \(x\) 对称计邻居后用 \(2uv\le u^2+v^2\)，可把 (6) 的 \(J^2\) 换成 \(J(1+\Delta)\)。这允许在全部原盒按任意所需对数节省结算近邻。用 (6) 交叉估计 \(L^{-K}\) 小的误差时，任意对数节省也足以支付另一个因子的范数。[Shiu 定理原始文献](https://geodesic.mathdoc.fr/item/JRAM_1980__313_152201/) · [现代用法，引理 2.17](https://arxiv.org/html/2204.03754#S2)

## 2. 用真实左权移去大素数处的约分平均项

对所有原余盒有 \(q/J\gg n^\kappa\)，其中 \(\kappa>0\) 可固定。故在 (1) 中可把 \(q\) 局部因子直接写成

$$
 1_{q\mid M_j(x)}-\frac{1_{q\nmid x}}{q-1}.
\tag{7}
$$

固定 \(x,q,d,m\)，第二项所乘的 \(j\) 区间可保留原 \(c\) 的锐端点。对任意这类子区间，有

$$
 \sum_{\substack{j\in I,\ (j,m)=1\\j\nmid N}}
       w_U(ej)\Pi_d(jx;N)
 \ll_\varepsilon n^\varepsilon U\tau(m)\tau(d)^2
 \qquad(d>1).
\tag{8}
$$

证明是展开 \(w_U(ej)=-\sum_{b\le U,\ b\mid ej}\mu(b)\) 和 \(1_{(j,m)=1}\)，仅平方自由 \(b\) 入和。写 \(k=b/(b,e)\)，再对每个 \(r\mid m\) 把 \(j\) 重标为 \([k,r]u\)。若 \(x[k,r]\) 非模 \(d\) 单位，则 \(\Pi_d\) 为零。否则 \(u\bmod d\) 上的完整平均为零，因为 \(d>1\) 的全部本原特征非主。对不完整区间，不用周期长度 \(d\) 支付末端。将 \(\Pi_d\) 按 (1) 展开，每项为一个余类和一个互素条件。后者容斥后，每个子项的计数为区间长度乘局部密度加 \(O(1)\)。主项之和等于已消失的周期平均。误差至多 \(\sum_{a\mid d}\tau(d/a)/\varphi(d/a)\le \tau(d)^2\)。最后用 \(U\tau(m)\) 个展开项，并对先前剔除的 \(j\mid N\) 支付 \(n^\varepsilon\) 的个数及点态权。若 \(j\) 有平滑相位，可以在此区间估计后按总变差作分部求和。

对于 \(d=1\) 的层，直接计 \(j\) 的倍数。保留 \(j\mid N\) 的去除误差，其主项为

$$
 -|I|\frac{\varphi(m)}m \sum_{u\mid \mathrm{rad}(e)}\mu(u)
        \sum_{\substack{k\le U/u\\(k,em)=1}}\frac{\mu(k)}k .
\tag{9}
$$

端点成本 \(O(U\tau(m)+n^\varepsilon)\)。由于之前已截 \(e\le\exp(C_K(\log L)^2)\)，完整前缀的受限 Mertens 界给任意对数节省。式 (8) 对 \(d>1\) 则用的是精确的本原均值消失。按 \(\sum_{q\asymp Q}\log q/(q-1)\ll1\) 和 \(m\) 的调和因子相加，式 (7) 的第二项在 \(d>1\) 上对每个 \(x\) 的成本为 \(O_\varepsilon(U^2n^\varepsilon)\)。原线性和代价至多 \(O_\varepsilon(n^{7/8+\varepsilon})\)。\(d=1\) 为任意对数节省。可先在原线性和剔除这些项，也可用 (6) 结算它们在分散能量中的混合项。

剔除后每个 \(q\) 都是真除数。若 \(q>R_e\)，同一 \(q\) 的 \(d\mid v\) 范围完整。保留 \((jx,v)=1\) 时有
\[
 \sum_{d\mid v}\frac{\Pi_d(jx;N)}{\varphi(v/d)}
 =\frac1{\varphi(v)}\sum_{d\mid v}\varphi(d)\Pi_d(jx;N)
 =1_{v\mid M_j(x)}.
\]
权 \(1/\varphi(v/d)\) 来自原 \(1/\varphi(m)\)，第二步按本原导子恢复模 \(v\) 的完整角色正交。低于 \(R_e\) 的 \(q\) 仍须在 \(d\) 层保留本原截断。这里可在真实素数 \(x=p>U\) 上恒等地恢复，因为 \((p,m)=1\)。若要在整数分散中保留这一恒等式，先选取带 \(1_{(x,m)=1}\) 的整数延拓，再放宽 \(p\)；(2)–(9) 都允许这个有界掩膜。下节的约分频谱界采用此前的共用列延拓，未额外插入这一 \(x\) 掩膜。[完整左权的受限平均](../type2-b23-rounds-11-18/round-13.md#3-主特征仍有-möbius-符号节省)

## 3. 低相关频率和宽间距的真实剩余项

本节用完整本原投影的 Fourier 支撑保持所有频率约分。§2 对 \(q\) 平均项的剔除可作为另一条物理归约，也可用 (6) 控制其整段误差。记 \(g=(f,f')\)，\(f=ga,\ f'=gb\)，相关频率为
\(h=h_f b-h_{f'}a\bmod gab\)。对给定 \(g,h,f,h_f\)，\(b\asymp F/g\) 满足 \(h_f b\equiv h\bmod a\)，所以最多 \(O(1)\) 个 \(f'\)。对每个这样的 \(f'\)，\(h_{f'}\bmod f'\) 唯一确定。这条计数反向也成立。Poisson 后用 Cauchy–Schwarz，\(\widehat W\) 的有界性给全部 \(|h|\le H_1\) 配对的绝对预算

$$
 \ll_\varepsilon n^\varepsilon P(1+H_1)
 \sum_f\sum_{h_f\bmod f}|\widehat R_f(h_f)|^2
 \ll_\varepsilon n^\varepsilon P J(1+H_1).
\tag{10}
$$

第一式只付每个 \(f\) 的 \(g\mid f\) 重数。第二式用原本原谱的乘法 Parseval 与固定 \(m\) 的共用 \(j\) 权，再合并 \(m,m'\)。因此 \(|h|\le Jn^{-\delta}\) 可以从全尺度相关 Poisson 展开中吸收。若要同时去除短列近邻，将 \(j\) 区间分成长度 \(\lceil\Delta\rceil\) 的相邻块，以同块和相邻块的矩形并集作为近邻掩膜。这覆盖 \(|j-j'|\le\Delta\)，且只到 \(|j-j'|\le3\lceil\Delta\rceil\)，可直接用 (6) 处理。对每个矩形作第一式的两边 Cauchy–Schwarz，再按块对求和。每块至多有三个邻块，乘法大筛的输入平方范数对各块相加恰为完整 \(j\) 序列的平方范数，故近邻掩膜的低频部分也满足 (10)。从全低频段扣掉这一部分，就能在远距离块上保留相同的低频估计。该论证允许只依 \(f,f'\) 的掩膜；式 (4) 的 \(j\) 与另一导子的交叉公因子条件可单独在整数域使用。

对两套导子互素且 \((jj',ff')=1\) 的主相位，先倒换 \(f'\) 的模，再按 \(j'f\) 的 CRT 分拆，可把上次式 (12) 写成

$$
 e_f\!\left(Nh(j-j')\overline{jj'f'}\right)\,
 e_{j'}\!\left(Nh\overline{ff'}\right)\,
 e\!\left(-\frac{Nh}{j'ff'}\right).
\tag{11}
$$

符号由 \(\overline{j'f}/f'+\overline{f'}/(j'f)\equiv1/(j'ff')\pmod1\) 决定。第二项在给定 \(j'\) 后只涉及小模 \(j'\)；第三项在自然 \(h\asymp F^2/P\) 频段的实参数为 \(O(L^{O(1)})\)。第一项的整数乘子为 \(Nh(j-j')\)，在宽间距上仍大，且 \(j'\) 同时进入原短权与逆元。Pascadi 的卷积定理的短列条件和大余类条件没有覆盖这个替换。其证明中相应分数的乘子同样含短列差，因而不能把 (11) 的慢相位当成小乘子。[Pascadi 定理 5.2 及其证明 (5.2)](https://arxiv.org/html/2611.34917v1#S5.SS2)

在代表盒中需处理 \(j,j'\asymp n^{1/4}\)、\(|h|\asymp n^{11/40}\) 的自然段，真实 \(b_m(j)\overline{b_{m'}(j')}\) 仍在式内。物理转移 (4)、(6) 统一处理此前低光滑体积盒的共因子及近邻，即使 \(C\) 贴近 \(n^{1/3}\)。这些盒的宽间距混合仍开放。小交叉公因子与复合 \(d\) 的局部修正可留在 (1) 中。把 \(d\) 的主余类项进一步换到右余因子 \(k=M_j(x)/q\)，会给 \(q=(N-jx)/k,\ q'=(N-j'x)/k'\) 的两条素数线性形式。即使 \(kk'\ll P\)，这个换元也仍需两条素数形式的相关输入。Xiao–Li 的同整数光滑筛权相关定理是可比较的局部输入，量词没有覆盖这里随 \(x,j,j'\) 变化的两条形式及锐 Möbius 截断。[Xiao–Li 定理 1.1](https://arxiv.org/html/2609.24248v2#Thmtheorem1)

## 4. 固定无零半平面对完整右前缀的幂次推进

公开的 \(7/8\) 无零半平面结果可作为单独列出的外部输入。官方 Lean 范围说明涵盖 \(\zeta\) 的这个结论。这里只使用 \(\zeta\) 无零，后面的转移为书面证明。[OpenAI 无零半平面及 Lean 范围](https://github.com/openai/math/blob/main/lean/docs/003.md)

固定 \(0<\eta<1/8\)。由无零区域、\(\zeta\) 在所需竖直带的多项式增长及 Borel–Carathéodory 与三圆定理，在距边界固定正距离的半平面内有 \(1/\zeta(\sigma+it)\ll_\varepsilon(2+|t|)^\varepsilon\)，倒数在 \(s=1\) 处解析延拓为零。具体地，在大 \(|t|\) 的 \(2+it\) 圆盘内取解析对数，用 Borel–Carathéodory 在较大中间圆上控制它为 \(O(\log(2+|t|))\)。内圆留在绝对收敛区，解析对数有界。三圆定理给所需中间圆的 \(O((\log(2+|t|))^\kappa)\)，其中 \(\kappa<1\)。在半整数截点作截断 Perron，将 \(1/\zeta\) 的积分线移到 \(1-\eta_1\)，其中 \(\eta<\eta_1<1/8\)，高度可取 \(y^3\)。积分用更小的竖直增长指数，得 \(M(y)\ll_\eta y^{1-\eta}\)。部分求和与 \(1/\zeta(1+s)\) 在 \(s\downarrow0\) 的极限给 \(\sum_{u\le y}\mu(u)/u\ll_\eta y^{-\eta}\)。[固定半平面内的同类解析对数估计](https://arxiv.org/html/2609.24248v2#S3.SS1)

对任意 \(B\ge1\)，右前缀的两种系数都可写成 \((\mu(u)/u)*r_B\)。对 \(\mu(u)/\varphi(u)\,1_{(u,B)=1}\)，素数幂系数为 \(r_B(p^j)=p^{-j}\) 当 \(p\mid B\)，否则为 \(-1/(p^j(p-1))\)。对 \(\mu(u)/u\,1_{(u,B)=1}\)，在 \(p\nmid B\) 处改为零。两者的 \(\eta\) 阶绝对卷积矩都为 \(O_{\eta,\varepsilon}(B^\varepsilon)\)，因为在 \(p\nmid B\) 的局部因子组成绝对收敛积，而 \(\prod_{p\mid B}(1-p^{-1+\eta})^{-1}\ll_{\eta,\varepsilon}B^\varepsilon\)。因此一致得到

$$
 \left|\sum_{\substack{u\le y\\(u,B)=1}}\frac{\mu(u)}{\varphi(u)}\right|
 +\left|\sum_{\substack{u\le y\\(u,B)=1}}\frac{\mu(u)}u\right|
 \ll_{\eta,\varepsilon} B^\varepsilon y^{-\eta}\qquad(y\ge1).
\tag{12}
$$

回到上次完整右前缀的容斥系数 \(c_{d,k}\)，在 \(k\le Y_d=U/(ed)\) 时以 \(B=kden\) 及 \(y=Y_d/k\) 直接使用 (12)，令 \(Y_*=\inf_d Y_d\ge1\)。在 \(k>Y_d\) 时该项为零。于是 \(\sup_d|c_{d,k}|\ll n^\varepsilon Y_*^{-\eta}k^\eta/\varphi(k)\)。带入两条原始列的乘法大筛，不把 \(k\) 切到 \(\sqrt{Y_*}\)。级数 \(\sum_k\tau(k)k^{\eta-1/2}/\varphi(k)\) 收敛，得到整层

$$
 |\mathcal R_{e,F,D}|\ll_{\eta,\varepsilon}
           n^\varepsilon F\sqrt X\,Y_*^{-\eta}.
\tag{13}
$$

这把此前次指数的导子余量扩大到固定幂次。在 \(Q=n^\beta,D=n^\rho\) 到次幂、\(X\asymp n\) 到次幂时，有固定余量的充分条件为 \(8\beta+9\rho<65/16\)。例如 \(\beta=9/20\) 时，可在高本原导子上处理 \(1/20<\rho<37/720\)。\(\rho=1/16\) 的短前缀代表层仍在外。式 (12) 也使 §2 的 \(d=1\) 主项在全余区有幂次节省。对固定半平面的依赖与 §1–3 及下节的无条件结果分别标明，以便社区按受信依赖核对。[上次完整右前缀的式 (1)–(3)](primitive-shared-columns-and-prime-dispersion.md#1-在原始素数和中合并完整右前缀)

## 5. 原双 Poisson 线性模型的 \(\Omega(n)\) 下界

取代表尺度 \(V_1\asymp n^{3/16}, V_2\asymp n^{3/10}, V=V_1V_2\asymp n^{39/80}\)、\(Q\asymp n^{9/20}\)、\(U\asymp n^{1/16}\)、\(F\asymp QU\asymp n^{41/80}\)、\(T\asymp F\)。设 \(T\ge\max f\)，只取 \(q\asymp Q\) 的真素数与 \(U/2<d\le U\) 的奇平方自由整数。于是 \(m=1\) 是唯一的右辅因子分支。沿无穷多个 \(n=2^k\)，取 \(N=n\)，所以全部这些导子与 \(N\) 互素。固定两个非负光滑函数 \(H_i(y)\)，各支撑在 \(y\asymp V_i\)，有一个长度 \(\gg V_i\) 的子区间使 \(H_i\gg1\)。记 \(u\) 的实乘积权为 \(g(u)=\sum_{y_1y_2=u}H_1(y_1)H_2(y_2)\)。有 \(\operatorname{supp}g\subset[1,C_0V]\) 和 \(g(u)\ll_\varepsilon n^\varepsilon\)。各盒的固定比例可选，使 \(tu\) 位于 \(n\) 的两个固定正比例之间且远离 \(n\)，例如取 \(q\) 的较窄固定比例区间、\(t\) 的区间长度大于 \(\max f\) 且相对宽度小，再选择 \(V_i\) 的固定比例。此时 \(N-tu\) 也落在原近饱和尺度。固定 \(f\) 后令

$$
 L_f(t)=\sum_{u}g(u)\Pi_f(tu;N),\qquad
 S_f=\{a:\ g(a)>0,\ (a,f)=1\}.
\tag{14}
$$

取 \(a\in S_f\)，设 \(t\equiv N\bar a\bmod f\)。在单位 \(u\) 上展开 (1)，把被替换为平均项的素因子乘积记为 \(r\mid f\)。当 \(r\le f/(2C_0V)\) 时，条件 \(u\equiv a\bmod f/r\) 在 \(g\) 的支撑上强制 \(u=a\)。当 \(r\) 更大时，解数至多 \(1+C_0Vr/f\)。因 \(f\asymp F\) 且 \(F/V\asymp n^{1/40}\)，用 \(1/\varphi(r)\le n^\varepsilon/r\) 和 \(\tau(f)\ll_\varepsilon n^\varepsilon\)，所有大 \(r\) 的项及小 \(r\) 对角常数延到完整因子积的误差，合计为 \(O_\varepsilon(n^\varepsilon V/f)\)。重新选小 \(\varepsilon\)，得到逐点式

$$
 L_f(N\bar a)=g(a)\prod_{r\mid f,\ r\ \mathrm{prime}}
      \left(1-\frac1{r-1}\right)+O_\varepsilon(n^\varepsilon V/f).
\tag{15}
$$

因 \(f\) 为奇数，积 \(\gg\varphi(f)/f\)，局部比值为 \(1-1/(r-1)^2\)。每个 \(H_i\) 的正子区间内，单位整数的数目为主量 \(V_i\varphi(f)/f\) 加 \(O(\tau(f))\)，故 \(\sum_{a\in S_f}g(a)\gg V(\varphi(f)/f)^2\)。又 \(C_0V<f\)，因此各 \(a\in S_f\) 给不同的单位 \(t\bmod f\)，所选公共 \(t\) 区间可以取到所有单位类。直接把 (15) 在 \(S_f\) 上相加，得到

$$
 \sum_{\substack{t\asymp T\\(t,f)=1}}|L_f(t)|
 \ \gg\ V(\varphi(f)/f)^3 .
\tag{16}
$$

误差至多 \(n^\varepsilon V^2/f\)，比主量小一个固定幂，因为 \(\varphi(f)/f\gg1/\log\log(3f)\)。对 \(U/2<d\le U\) 的奇平方自由整数，有正比例可取 \(\varphi(d)/d\ge c>0\)。例如其奇平方自由数有正密度，而 \(\sum_d\sum_{p\mid d}1/p\ll U\)，由 Markov 得在同一子集中 \(\sum_{p\mid d}1/p\) 有统一上界。又 \(\sum_{q\asymp Q}\log q\asymp Q\)。现在逐 \(f\) 取实短权 \(C_{f,t}=\mathrm{sgn}(\mu(d)L_f(t))\)，在单位上的零值任取符号，在非单位上置零。由 (16) 得

$$
 \sum_{q,d}(\log q)\mu(d)\sum_{t}C_{f,t}L_f(t)
       \gg QUV\asymp n .
\tag{17}
$$

式 (17) 的下界也适用于将 \(q\) 局部因子替成 \(1_{q\mid N-tu}\) 的模型。该替换只删掉 (15) 的展开中 \(q\mid r\) 的项，而这些项都满足 \(r>f/(2C_0V)\)，已在逐点误差内。按替换后的实核选符号即可。这个版本对应 §2 真除数归约的局部形状。保留完整本原核时，式 (17) 的测试是原模型中的两列光滑乘积。固定 \(f\) 在 (14) 作两次 Poisson，得到精确线性式

$$
 \frac1{f^{3/2}}\sum_{k_1,k_2\in\mathbb Z}
      \widehat H_1(k_1/f)\widehat H_2(k_2/f)
      \sum_t C_{f,t}\mathcal K_f^{(2)}(N\bar t\,k_1k_2).
\tag{18}
$$

零坐标由本原特征 Gauss 和消失。傅里叶权按实际 \(f\) 缩放，两处乘积频率保留。以光滑衰减可将 \(k_i\) 截到 \(n^\varepsilon f/V_i\)，支付任意幂次尾部。式 (17) 是对原线性模型中逐导子任意有界短权的障碍，连统一的 \(o(n)\) 也会失败。它与先前宽间距能量下界互补，后者隔离了异导子宽间距和全族互素支持，本节则固定实际 Poisson 测试和 \(\log q\,\mu(d)\) 外权。本节的符号 \(C_{f,t}\) 含有对各个模 \(f\) 分别选权的自由。原算术权由所有导子共用的短卷积产生。一般大筛范数与结构化权之间的区别也见 Xu–Sang 的六次特征结果。此处更直接的独立价值是给出一个带有规定线性测试的明确定量障碍，其适用范围大于任意全频能量下界能单独推出的范围。[上次的宽间距能量下界](primitive-shared-columns-and-prime-dispersion.md#4-去除全部导子素因子后的宽间距模型下界) · [Xu–Sang 定理 1.1–1.2](https://arxiv.org/html/2610.17675v2#S1)

## 6. 审核状态

有限核验包括 7,275 组式 (11) 的倒数换模、98,062 项式 (10) 的相关频率重构、12,600 组完整小导子投影重组、32 组式 (15) 的线性模型展开。代表盒的 \(37/720\) 临界指数已作有理数核对。解析上界及下界依据各节书面推导。

2026-12-01（北京时间）回读，冻结尾段、父格和实部仍未证，虚部已验收。#6618 和 #6873 各保留原有一条顶级复核，#6873 的独立意见仍限于 Lean 工具。#7029 无顶级评论，#6931 开放且无评审。上述推导保存在本地，待实质性成果合并后再集中投稿。[冻结尾段](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [#6618](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6618) · [#6873](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6873) · [#7029](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/7029) · [#6931](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/6931)
