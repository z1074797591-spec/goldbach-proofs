# Type-II 第（2，3）格的本原共用列与宽间距能量下界

冻结题为 [L-goldbach-cut-0b24030c66e5ac8d8507eca1](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1)。在原始本原导子余项中合并右侧 Möbius 前缀，可以把近平方根处的整层估计放在任何 Poisson 完成以前。对剩余导子，两次大筛之间保留本原投影，可去掉低光滑体积导致的剩余类占用损失。另可对原 \(p\) 变量直接做分散，留下完整的 \(w_U(ej)\) 和线性 Poisson 扭相。逐导子独立赋值的二频模型在宽间距配对上仍能达到此前的长频能量量级，即使每条短权都避开整个导子族的素因子。以下为书面解析证明。[原始式 (4)–(5)](../type2-b23-rounds-19-25/rounds-21-25.md) · [共用权 (A) 与 Mertens 界 (C)](moebius-and-long-frequency.md)

## 1. 在原始素数和中合并完整右前缀

置 \(L=\log n\)、\(U=\lfloor n^{1/16}\rfloor\)。保留原近饱和盒。固定 \(e\mid n\)，记 \(J=A/e,\ X=JP,\ N=n/e\)，取高导子 \(f=qd\asymp F\) 且 \(d\asymp D\)。设 \(Y_d=U/(ed)\) 及 \(Y_*=\inf_{d\text{ 在盒内}}Y_d\ge3\)。沿用右侧名义模数 \(qv\) 和本原导子的分解 \(v=dm\)。由于 \(p\) 是原真素数且 \(p>U\)，有 \((p,m)=1\)。可在本原截断之前保留真素数权。第十三轮的乘积前缀分离适用于该权，而此前换成 \(\Lambda\) 只用于进一步分解。[锐端点的共用 Fourier 核](../type2-b23-rounds-11-18/round-13.md#2-双线性乘法大筛)

对固定的 \(f,j\)，从原式 (4) 提取右前缀。除去 \(\mu(d)/\varphi(f)\) 及只依 \(e,q,f\) 的外权，所得精确系数为

$$
\sum_{\substack{m\le Y_d\\(m,den)=1}}\frac{\mu(m)}{\varphi(m)}1_{(m,j)=1}
=\sum_{k\mid j} c_{d,k},\qquad
c_{d,k}=
\frac{1_{(k,den)=1}\mu(k)^2}{\varphi(k)}
\sum_{\substack{u\le Y_d/k\\(u,kden)=1}}\frac{\mu(u)}{\varphi(u)} .
\tag{1}
$$

证明是展开 \(1_{(m,j)=1}=\sum_{k\mid (m,j)}\mu(k)\) 再置 \(m=ku\)。仅平方自由且互素的 \(k,u\) 有贡献。\(\chi\bmod f\) 的零延拓已经处理 \(j,p\) 与 \(f\) 的互素条件。原 \(c\) 盒提供的乘积前缀依赖 \(q\) 而与 \(m\) 无关，故 (1) 直接适用于锐端点。用第十三轮 §2 的共用 Fourier 核分开这个前缀，将其 \(O(L)\) 范数付在外层。于是对每个 Fourier 参数、每个 \(k\)，左侧只含两条共用列

$$
A_k(\chi)=\sum_{\substack{j\asymp J\\k\mid j}}\alpha_j\chi(j),\qquad
P_0(\chi)=\sum_{p\asymp P}\beta_p\chi(p),
$$

其中 \(\alpha_j=w_U(ej)\) 乘模长至多一的盒权和相位，\(\beta_p=\log p\) 乘同类权。原先的导子截断可留在外权。重标 \(j=k j_0\)，对 \((k,f)>1\) 的项 \(A_k=0\)，对其余项 \(\chi(k)\) 模长为一。平方范数预算为 \(\ll\tau(e k)^2(J/k)L^{O(1)}\) 及 \(\ll PL^{O(1)}\)。原参数中 \(k\le Y_d\le U\ll J\)，而 \(F\ge\sqrt X L^{-B}\) 使 \(J,P\ll F^2\)。本原乘法大筛与 Cauchy–Schwarz 给

$$
\sum_{f\asymp F}\frac1{\varphi(f)}
  \sum_{\chi\bmod f}^{*}|A_k(\chi)P_0(\chi)|
\ll \tau(e k)L^{O(1)}F\sqrt{X/k}.
\tag{2}
$$

设 \({\cal D}(y)\) 为旧式 (C) 的量，
\[
 {\cal D}(y)=\min\!\left\{\frac{(\log y)^{3/5}}{(\log(2+\log y))^{1/5}},
                               \frac{\log y}{\log L}\right\}.
\]
在 \(k\le\sqrt{Y_*}\) 时，(1) 中的前缀至少为 \(\sqrt{Y_*}\)，故由 (C) 取
\(\sup_d|c_{d,k}|\ll L^{O(1)}e^{-c{\cal D}(Y_*)}/\varphi(k)\)。上一式利用了 \({\cal D}(\sqrt{Y_*})\gg{\cal D}(Y_*)\)。在 \(k>\sqrt{Y_*}\) 时，用 \(\sup_d|c_{d,k}|\ll L/\varphi(k)\)。级数 \(\sum_k\tau(k)/(\sqrt{k}\varphi(k))\) 收敛，其 \(k>R\) 尾为 \(O(R^{-1/4})\)，由 \(\tau(k)k/\varphi(k)\ll k^{1/4}\) 即得。合计 (2)，原盒整层满足

$$
 |\mathcal R_{e,F,D}|
 \ll \tau(e)L^{O(1)}F\sqrt X\exp\bigl(-c_1{\cal D}(Y_*)\bigr).
\tag{3}
$$

只要 \(Y_*\ge\exp(C_K(\log L)^2)\) 且 \(F/\sqrt X\le\exp(c_1{\cal D}(Y_*)/2)\)，则 (3) 为 \(O_K(X\tau(e)L^{-K})\)。选 \(K\) 支付各盒及截断层，最后用 \(\sum_{e\mid n}\tau(e)/e\ll(1+\log L)^{O(1)}\)。保留的是完整右前缀，故把 (3) 直接用于原式 (4) 的导子层。在代表原盒 \(C\asymp n^{11/20}\) 内，\(Q\asymp n^{9/20}\)。取 \(e=1\) 且 \(D\asymp n^{1/20}\exp(c_2(\log n)^{3/5}/(\log\log n)^{1/5})\)，小 \(c_2>0\) 时 \(Y_*\) 仍有固定正幂长度。这个整层不受后续分解中的 \(T/F\) 或 \(V\) 限制。到 \(D\asymp U\)、\(F\asymp n^{41/80}\) 的模型盒时，(3) 的长前缀及导子距离条件均已超出适用范围。

## 2. 共用列在所有高导子上的本原谱预算

对原二频式 (5)，使用删局部修正以前的完整本原秩二核。令 \(e_1,e_2\) 为两列诱导互素筛的除数，\(\ell_0=[e_1,e_2]\)。在固定容斥、Mellin 和公共前缀层，取

$$
G_f(z)=\sum_{(t,f)=1} C_{f,t}\mathcal K_f^{(2)}(B_f\overline t\,z),\qquad
C_{f,t}=\omega_f\varphi(\ell_0)\!
\sum_{\substack{\ell_0\mid m,\ m\le U/(ed)\\ (m,den)=1}}
\frac{\mu(m)}{\varphi(m)}\,B(t)1_{(t,m)=1}.
$$

此式把 \(1/\varphi(\ell_0)\) 提到原线性和的外因子中。\(\omega_f\) 汇集 \(\mu(d)\) 与只依导子和外参数的权。可按各外权的统一上界归一为 \(|\omega_f|\le1\)，把固定次对数或光滑化代价还给原线性和。若保留未经归一的短权，下述谱平方范数的上界乘以 \(1/\varphi(\ell_0)^2\)。[共用权 (A) 与原频率归一](moebius-and-long-frequency.md)

对于固定 \(m\)，记 \(B_m(t)=B(t)1_{(t,m)=1}\)，将 \(m\) 的限制并入有界导子掩膜 \(a_{f,m}\)。由本原 Gauss 和公式和乘法正交精确得到

$$
\sum_{h\bmod f}|\widehat G_f^{[m]}(h)|^2
=\frac{|a_{f,m}|^2}{\varphi(f)}
  \sum_{\chi\bmod f}^{*}\left|\sum_t B_m(t)\chi(t)\right|^2 ,
\qquad \widehat G_f^{[m]}(h)=0\quad\text{当 }(h,f)>1.
\tag{4}
$$

这里 \(G_f^{[m]}(z)=a_{f,m}\sum_{(t,f)=1}B_m(t)\mathcal K_f^{(2)}(B_f\bar t z)\)。归一核是 \(\tau_f(\chi)^2/(\sqrt f\,\varphi(f))\) 的本原 Fourier 展开，故由 \(|\tau_f(\chi)|=\sqrt f\) 得等式前半，由本原 Gauss 变换得后半。使用 (4) 后才对 \(f\) 求和。乘法大筛在 \(t\) 的同一长度 \(O(T)\) 的区间上给 \((F^2+T)\|B_m\|_2^2/F\)，因为 \(f\asymp F\)。所有 \(m\) 均有 \(\|B_m\|_2^2\ll_\varepsilon n^\varepsilon T\)。以 Minkowski 在全体 \((f,h)\) 上合并 \(m\)，再用 \(\varphi(\ell_0)\sum_{\ell_0\mid m\le U/e}1/\varphi(m)\ll L\)，得到

$$
\sum_f\sum_{h\bmod f}|\widehat G_f(h)|^2
 \ll_\varepsilon n^\varepsilon FT(1+T/F^2).
\tag{5}
$$

原盒有 \(VT\ll XL^{O(1)}\)、\(F\ge\sqrt X L^{-B}\) 和 \(V\gg n^{1/16-o(1)}D^2\)。于是 \(T/F^2\ll n^{-1/16+o(1)}\)。从逐导子的剩余类占用上界得到的是 \(1+T/F\)，在低光滑体积时可能损失固定幂。式 (5) 使用 \(B_m\) 的共用性，把 \(m\) 求和移到谱范数之外，并保留所有局部本原投影。[本原核 Parseval 与加性支撑](../type2-b23-rounds-19-25/round-19.md#1-本原核的加性-fourier-支撑)

两个推论都容许实际 \(T\gg F\)。

1. 取非零乘积频率 \(0<|z|\le Z\ll F^2\)。对约分频率做对偶加性大筛，再用乘积系数的 \(\ell^2\) 界 \(n^\varepsilon\sqrt Z\)。式 (5) 与线性归一 \(V/F^{3/2}\) 给 \(O_\varepsilon(n^\varepsilon V\sqrt{ZT})\)。故旧式 (E) 的截断 \(Z\le(X/V)n^{-\delta}\) 统一适用于原低光滑体积盒，覆盖任意 \(T/F\)。
2. 以 \(H\asymp F^2/V\) 表示自然频长。在平方能量中对所有 \(q=q'\) 的对先按 \(q\) 分族，再加各族能量。每族约分频率间距 \(\gg Q/F^2\)，故由 (5) 得 \(O_\varepsilon(n^\varepsilon(H+F^2/Q)FT)\)。对 \(d=d'\) 同理换成 \(D\)。把这两项各放回原 Cauchy–Schwarz，其线性预算分别由 \(n^\varepsilon(F\sqrt{X/V}+F\sqrt{X/Q})\) 和 \(n^\varepsilon(F\sqrt{X/V}+F\sqrt{X/D})\) 控制。平滑尾部沿用原频率部分求和。因 \(V\gg n^{1/16-o(1)}D^2\)，共同 \(q\) 的部分在 \(C\ge n^{15/32+\delta}\) 的原盒有幂次余量。共同 \(d\) 的部分在 \(C\ge n^{17/32+\delta}\) 有幂次余量。两类交集是同导子，可由同一个预算去重。这里的删去发生在平方能量中。

同样可结算平方展开中满足 \((d,d')\ge B_0\) 的配对。置 \(\lambda_a=\sum_{k\mid a,\ k\ge B_0}\mu(a/k)\)，则 \(\sum_{a\mid(d,d')}\lambda_a=1_{(d,d')\ge B_0}\)。以 \(a\mid d\) 分族做加性大筛后，把 \(\sum_{a\mid d,\ a\ge B_0}|\lambda_a|(H+F^2/a)\) 放回每个导子的谱平方和内。该和 \(\ll_\varepsilon n^\varepsilon(H+F^2/B_0)\)，故 (5) 给线性预算 \(O_\varepsilon(n^\varepsilon(F\sqrt{X/V}+F\sqrt{X/B_0}))\)。只要 \(V,B_0\ge (F^2/X)n^\delta\)，这类配对就有幂次余量。此处保留复合小导子。

在 \(Q\asymp n^{9/20},D\asymp n^{1/16}\) 的代表盒，允许 \(V\asymp n^{3/16}\)，对应 \(T\asymp n^{13/16}\)。共享 \(q\) 和共享 \(d\) 的线性预算分别为 \(O_\varepsilon(n^{147/160+\varepsilon})\) 与 \(O_\varepsilon(n^{157/160+\varepsilon})\)，且 \(B_0\ge n^{1/40+\delta}\) 可结算相应大公因子配对。对全部导子一次用加性大筛仍只得到 \(O_\varepsilon(n^\varepsilon F\sqrt X)\) 的线性预算。不同 \(q,d\) 的长频混合仍需额外的有符号估计。

## 3. 在原素数变量上做分散

对原式 (4) 保留 \(p\) 的真素数权。先按 \(v=dm\) 汇总右侧名义模数，再如 §1 用共用 Fourier 核处理依赖 \(q\) 的乘积端点。固定外参数及 \(m\)，设 \(b_m(j)=\alpha_j1_{(j,m)=1}\)，其中 \(\alpha_j\) 含完整的 \(w_U(ej)\)。

$$
 \Pi_f(u;N)=\frac1{\varphi(f)}
       \sum_{\chi\bmod f}^{*}\bar\chi(N)\chi(u),\qquad
 R_{f,m}(x)=a_{f,m}\sum_{j\asymp J} b_m(j)\Pi_f(jx;N).
\tag{8}
$$

这里 \(a_{f,m}\) 包含导子及右除数的外掩膜和模长至多一的相位，\(\mu(m)/\varphi(m)\) 和 \(\log q\) 可在原外权中按原预算支付。因为 \(f\) 平方自由且 \(N\) 为单位，\(\Pi_f(u;N)\) 在每个 \(r\mid f\) 的局部因子为
\(1_{u\equiv N\bmod r}-1_{(u,r)=1}/(r-1)\)。这同时支持真实余类计数的表示。原线性和现为 \(\sum_p\beta_p\sum_f R_{f,m}(p)\) 再对 \(m\) 加权。对 \(p\) 作 Cauchy–Schwarz，以固定非负光滑 \(W(x/P)\) 主宰原 \(p\) 盒，再将第二个平方和扩大到全部整数 \(x\)，其线性代价为 \(P^{1/2}L^{O(1)}\)。这一步保留了原 \(j\) 的短列，从而无需选择两列光滑体积。

乘法 Parseval 给

$$
 \sum_{a\bmod f}|\widehat R_{f,m}(a)|^2
 =\frac{|a_{f,m}|^2}{f\varphi(f)}
     \sum_{\chi\bmod f}^{*}\left|\sum_j b_m(j)\chi(j)\right|^2 .
\tag{9}
$$

且仅单位 \(a\) 有谱。由 \(J\ll F^2\) 及共用 \(b_m\)，本原乘法大筛对 (9) 在全体 \(f\) 上给 \(\ll \tau(e)^2 JL^{O(1)}\)。Minkowski 允许对 \(m\) 用原 \(O(L)\) 的调和预算合并。因而全分散能量可由对偶加性大筛控制在 \(\ll \tau(e)^2 L^{O(1)}(P+F^2)J\)。对 \(q=q'\) 的配对，可以改用各族间距 \(Q/F^2\)。对 \(d=d'\) 的配对换成 \(D/F^2\)。相应开方后的线性预算为

$$
 \ll \tau(e)L^{O(1)}\sqrt X
     \left(\sqrt P+F/\sqrt Q\right),
 \qquad
 \ll \tau(e)L^{O(1)}\sqrt X
     \left(\sqrt P+F/\sqrt D\right).
\tag{10}
$$

由 \(P\ll n^{3/4}\)、\(Q\ll n^{2/3}\)、\(D\le U\)，式 (10) 的共同 \(q\) 预算对全部原余盒给 \(\tau(e)L^{O(1)}n^{43/48}\)。共同 \(d\) 在 \(C\ge n^{17/32+\delta}\) 给幂次节省。和 §2 一样，用除数反演可用 \(B_0\) 代替 (10) 中第二项的 \(D\)，适用 \((d,d')\ge B_0\)。这些是在本节的 \(p\) 分散能量中吸收的配对。

### 异常列和短列近邻

先从原线性式剔除 \(j\mid N\)。取 \(\Pi_f\) 的局部因子绝对值并展开。若 \((j,f)>1\)，此列对 \(f\) 恒为零。对其余 \(j\)，单个 \(a\mid f\) 的同余条件 \(jx\equiv N\bmod a\) 给至多 \(O(P/a+1)\) 个原 \(p\)。因此

$$
 \sum_{p\asymp P}|\Pi_f(jp;N)|
 \ll \sum_{a\mid f}\frac{P/a+1}{\varphi(f/a)}
 \ll_\varepsilon n^\varepsilon(P/F+1).
$$

可在原锐端点下直接取绝对值支付。对 \(f\)、右前缀、\(j\mid N\)、\(e\mid n\) 及各盒相加，原异常项为 \(O_\varepsilon(n^{3/4+\varepsilon})\)，因 \(P\ll n^{3/4}\)、\(F\ll n^{35/48}\)。此后 \(N-jx\ne0\) 对全部整数 \(x\) 成立，包括 Cauchy–Schwarz 后扩大到合数的支撑。

对任意剩余 \(j,x\)，由同一个局部展开，放大到全部 \(f\asymp F\)，有

$$
 \sum_f|\Pi_f(jx;N)|
 \le\sum_{a\mid |N-jx|}\ \sum_{b\le2F}\frac1{\varphi(b)}
 \ll_\varepsilon n^\varepsilon .
\tag{10a}
$$

这里 \(|N-jx|\ll n\)，且 \(1/\varphi\) 的调和预算为 \(O(L)\)。式 (10a) 对每个 \(m\) 的外导子掩膜一致。逐个 \(x,j,j'\) 先合计 \(f,f'\) 的绝对值，再用 \(|b_m(j)|\ll_\varepsilon n^\varepsilon\) 及右前缀预算，可在同一个方差中划出任意 \(|j-j'|\le\Delta\) 的近邻配对。其贡献绝对值至多

$$
 O_\varepsilon\bigl(n^\varepsilon PJ(1+\Delta)\bigr).
\tag{10b}
$$

当 \(\Delta\le Jn^{-\delta}\) 时，(10b) 相对目标 \(X^2/P=PJ^2\) 有固定幂次节省。这对所有原余盒成立，并允许同时加导子或右除数掩膜。放宽 \(\Delta\) 到全 \(j\) 区间，得到 \(O_\varepsilon(n^\varepsilon X^2/P)\) 的无符号能量上界。于是通过真实物理变量的除数上界，可以在全尺度把加性大筛的固定幂次损失降到 \(n^\varepsilon\)。要达到冻结结论，还需宽间距配对的定量抵消。

### 宽间距的 Poisson 表达式

对 \((f,f')=1\) 给出显式混合项。令
\[
 S_{f,m}(a)=a_{f,m}\sum_{(j,f)=1} b_m(j)\mathcal K_f^{(1)}(-Na\bar j)
 \quad ((a,f)=1),
\]
在非单位上取零，则 \(\widehat R_{f,m}(a)=S_{f,m}(a)/f\)。设 \(h=af'-a'f\bmod ff'\)。Poisson 及 CRT 给

$$
 \sum_x W(x/P)R_{f,m}(x)\overline{R_{f',m'}(x)}
 =\frac{P}{ff'}\sum_{h\in\mathbb Z}
  \widehat W\!\left(-\frac{Ph}{ff'}\right)
   S_{f,m}(h\overline{f'})\,\overline{S_{f',m'}(-h\bar f)} .
\tag{11}
$$

其中 \(h=0\) 自动消失。两个主指数合起来是

$$
 e_f\!\left(-Nh\,\overline{jf'}\right)
    e_{f'}\!\left(-Nh\,\overline{j'f}\right).
\tag{12}
$$

各素因子上的 \(1/(r-1)\) 修正可保留在 (11) 的完整本原核中。式 (12) 中 \(h\) 线性出现。在代表盒 \(A\asymp n^{1/4}, C\asymp n^{11/20}, D\asymp U, e=1\)，短列 \(j,j'\asymp n^{1/4}\)，自然 \(h\) 长度 \(F^2/P\asymp n^{11/40}\)，两条短列都自动避开 \(q,q'\) 的交叉整除。此时充分的分散能量输入为 \(O(n^{-\delta}X^2/P)\)（可含原公因子权及固定次对数）。全部导子的加性大筛预算在这层仍相差约 \(F^2/X=n^{1/40}\)，而物理计数 (10a) 降到了 \(n^\varepsilon\) 的差距。可先用 (10b) 删去 \(|j-j'|\le Jn^{-\delta_0}\) 的配对。其余项可在 (11) 中按这段较短的线性 \(h\) 和两条真实 \(w_U(ej)\) 求有符号平均。

## 4. 去除全部导子素因子后的宽间距模型下界

采用代表尺度 \(Q\asymp n^{9/20}\)、\(D\asymp n^{1/16}\)、\(F=QD\)、\(V\asymp n^{39/80}\)、\(T=\lceil2F\rceil\)、\(H\asymp F^2/V\)。选择不交的 \(q,d\) 素数区间 \([Q,1.2Q]\)、\([D,1.2D]\)，删去整除 \(N\) 的素数。小区间可取在 \(D\) 的固定倍数以内，使 \(d\le U\)。令 \(\mathcal P\) 为两个区间中取到的全部素数，\(\mathcal F\) 为这些导子 \(qd\)，总单位分数数为 \(M_*\asymp F^2/L^2\)。取固定光滑 \(W\ge0\)，支撑在 \([1,2]\)，且 \(\int W>0\)。以下能量只使用长正频 \(H\le z\le2H\)。

令 \(M_f\) 为旧档案的单位矩阵

$$
 M_f(a,t)=f^{-1/2}e_q(B_f\bar d\,\overline{ta})
      \left(e_d(B_f\bar q\,\overline{ta})+\frac1{d-1}\right),
$$

其中 \(B_f\) 可固定为 \(N\bmod f\)。在共同区间 \([T,2T)\) 的前 \(f\) 个整数中取单位代表。只保留其中与 \(\prod_{p\in\mathcal P}p\) 互素的坐标，所得矩阵记为 \(\widetilde M_f\)。在每段长度 \(f\) 内，移除的整数至多
\(\sum_{p\in\mathcal P}(f/p+1)\ll f/L\)。素数定理也保证 \(|\mathcal F|\asymp F/L^2\)。因所有矩阵元的模长介于 \((1-1/(d-1))/\sqrt f\) 与 \((1+1/(d-1))/\sqrt f\)，矩阵 \(P_f=\widetilde M_f\widetilde M_f^*\) 的对角元一致地 \(\gg1\)。又由旧局部 Gram 公式，删列后仍有 \(\|\widetilde M_f\|\le1\)。[原单位矩阵及算子范数](moebius-and-long-frequency.md#长频下界的独立核验)

写 \(x_i=a/f\) 枚举单位分数。令 \(\mathcal A\) 的第 \(i\) 列为 \((\sqrt{W(z/H)}e(zx_i))_z\)。把 \([0,1)\) 分成 \(\lceil100H\rceil\) 个等宽区间，\(m_b\) 记其中分数的个数。给每个区间一个独立标准复高斯变量，\(\xi_i\) 取本区间的变量。设 \(P=\bigoplus_f P_f\)。直接展开

$$
\mathbb E\left\langle\mathcal A P\xi,\mathcal A\xi\right\rangle
=\sum_{\substack{i,j,k\\ x_j,\ x_k\ \mathrm{同一区间}}}
       P_{ik}\langle\mathcal A_i,\mathcal A_j\rangle ,
 \tag{13}
$$

其中内积对第一槽线性。若 \(i\ne k\) 且 \(P_{ik}\ne0\)，则 \(x_i,x_k\) 同导子，距离至少 \(1/(2F)\)，故 \(x_i,x_j\) 圆周距离 \(\gg1/F\)。由平滑 Poisson，
\[
 \big|\langle\mathcal A_i,\mathcal A_j\rangle\big|
 \ll_s H(1+H\|x_i-x_j\|_{\mathbb R/\mathbb Z})^{-s}.
\]
因 \(H/F\asymp n^{1/40}\) 且最多 \(M_*^3\) 个三元组，任取足够大的固定 \(s\) 后，(13) 的 \(i\ne k\) 部分为 \(O(n^{-10})\)。在 \(i=k\) 时，\(x_i,x_j\) 同区间。对 \(W(z/H)\ne0\)，其指数相位差至多 \(4\pi/100\)。故实部至少为 \(cH\sum_b m_b^2-O(n^{-10})\)。另外 \(\mathbb E\|\mathcal A\xi\|^2\le C H\sum_b m_b^2\)。对 (13) 用 Cauchy–Schwarz，得到

$$
 \mathbb E\|\mathcal A P\xi\|^2\gg H\sum_bm_b^2\gg M_*^2.
 \tag{14}
$$

这一步只需 \(P_f\) 的对角元有正下界，删去短权坐标不会引进总谱质量的对数损失。

令 \(\widetilde M=\bigoplus_f\widetilde M_f\) 及 \(y=\widetilde M^*\xi\)。每个 \(f\) 内的分数在不同区间，故每个 \(y_i\) 的方差至多一。添独立复高斯噪声把每个方差补为一，得 \(Z_i\)。置 \(u_i=Z_i/|Z_i|\)。投影到原及新增高斯变量的线性张成给 \((\sqrt{\pi}/2)Z_i\)，从而

$$
 \mathbb E\|\mathcal A\widetilde M u\|^2
 \ge \frac{\pi}{4}\mathbb E\|\mathcal A P\xi\|^2 .
$$

可以进一步要求每个保留坐标恰取实数 \(\pm1\)。对某个达到下界的 \(u\)，由三角不等式，\(\Re u,\Im u\) 至少一个的输出范数达到 \(\|\mathcal A\widetilde M u\|/2\)。该实向量位于 \([-1,1]\) 立方体内，写成顶点的凸组合。范数平方的凸性给一个顶点也达到该实向量的范数平方。把未选的坐标置零，所得权的总能量 \(\gg F^4/L^4\)。[复高斯相位舍入](https://doi.org/10.1137/04061341X)

同 \(q\) 或同 \(d\) 两类能量的上界为 \(O(F^4(1/V+1/Q+1/D))\)，用各族约分分数间距和 \(\|\widetilde M_f\|\le1\) 得出，交集同导子也在此预算内。对余下 \(q\ne q'\)、\(d\ne d'\) 的配对，旧式 (B) 对任意逐导子有界短权也成立。其证明先固定 \(f,f',t,t'\) 做 \(h\) 的模数差分，随后只需 \(\sum_{|t-t'|\le\Delta}|C_{f,t}C_{f',t'}|\ll T(1+\Delta)\)，这里可直接计数。当前 \(W\) 的 Fourier 衰减与变差满足同一证明。在代表尺度，\(|t-t'|\le n^\eta\) 的配对总有符号贡献绝对值至多
\[
 O_\varepsilon\!\left(F^4 n^{\,\eta-3/160+\varepsilon}\right)
 \quad (0<\eta<3/160).
\]
从总能量扣掉这些部分，仍有 \(\gg F^4/L^4\) 落在 \(q\ne q',d\ne d',|t-t'|> n^\eta\) 的配对上。所有入选 \(t,t'\) 都与 \(ff'\) 互素，因为短权从一开始就避开了整个 \(\mathcal P\)。同一证明也可把 \(M_f\) 中 \(1/(d-1)\) 置零，此时两处均为主倒数相位，与旧式 (H) 对应。[近邻式 (B)](moebius-and-long-frequency.md#跨不同大小素因子的短列近邻配对) · [双倒数相位 (H)](product-frequency-and-cross-divisibility.md#3-剩余相位)

## 5. 余下的固定目标与文献范围

第 4 节的下界高于二频模型目标 \(X^2F/V\asymp F^3V\) 一个 \(n^{1/40}/L^4\) 因子。它在该模型的长频段上，隔离了已经排除所有导子交叉整除和短列近邻的有符号配对。适用对象允许每个导子独立取实短权。独立学术价值来自这些同时成立的支撑约束，以及证明中通过频率间距只保留同导子块对角元的步骤。Schlage-Puchta 与 Ramaré 处理正向 Farey 大筛。Baier 等人在平方分母大筛中通过相近分数得到下界。Xu–Sang 对 Eisenstein 整数上的六次特征矩阵证明了受平方自由限制的范数下界，并比较了结构化素数权的二阶矩。这些工作提供了大筛锐性、支撑限制和结构化权的比较对象。此处的逆元矩阵、半素数导子族和宽间距配对合在一起，给出了原研究路线的具体方法障碍。确立独立文献优先权仍需进一步查证。[Schlage-Puchta](https://arxiv.org/abs/1105.1307) · [Ramaré](https://smf.emath.fr/system/files/filepdf/RAMARE.pdf) · [平方分母大筛下界](https://arxiv.org/abs/1812.05844) · [Xu–Sang](https://arxiv.org/abs/2610.17675)

固定幂次超平方根的代表层 \(D\asymp U\) 仍需跨不同大素因子的抵消。第 3 节的 (11) 可直接保留两条原 \(w_U(ej)\) 及线性相关频率。二频备选路线需使用实际 \(B_m(t)\) 共用权，或保留 \(D_z\) 与两条短列的联系。第 2 节虽控制了一片低光滑体积下的共享因子配对，二频混合项还存在于这些低体积层中。Pascadi 近期卷积定理 5.2 的余类与短列条件、近期多线性模数权定理 1.1 的固定余类条件、Lichtman 定理 1.7 的三重良好可分条件，都需对原权逐项核对。特别是原余类 \(N=n/e\asymp X\) 到固定次对数，左边是带 \(w_U(ej)\) 的 \(jp\) 卷积，\(q\) 的素数权和原锐 \(d\) 截断也保留在本原求和中。Blomer–Pascadi 的固定模数双线性式可比较局部核，其定理 1.1 的量词尚未给出这里的跨导子固定目标估计。[Pascadi 定理 5.2](https://arxiv.org/html/2611.34917v1#S5.SS2) · [多线性模数权定理 1.1](https://arxiv.org/html/2611.29075v1) · [Lichtman](https://arxiv.org/html/2309.08522) · [Blomer–Pascadi](https://arxiv.org/html/2607.24311v1)

式 (1) 已用整数精确核验 31,500 组有限前缀，代表参数用分母 160 的有理指数核对。另对式 (4) 数值核验 126 组秩二谱等式与 1,638 项非单位频率消失，对 §3 数值核验 4,584 项本原投影谱与 384 组 CRT 重构，并检查 12,950 组式 (10a) 所用的局部绝对展开。解析结论依据以上书面推导。

2026-12-01（北京时间）回读研究台和 GitHub。冻结尾段、父格及实部仍开放，虚部已验收。#6618 和 #6873 各有一条既有独立复核及一条跟进，#6873 的书面解析部分尚无独立确认。其余九个工具审核贴和 #7029 仍无评论，先前五个工具仍待加入受信索引，短步长提案 #6931 仍开放。以上新增证明保存在本地档案。[冻结尾段](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [#6618](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6618) · [#6873](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6873) · [#7029](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/7029) · [#6931](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/6931)
