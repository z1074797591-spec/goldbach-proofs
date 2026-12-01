# Type-II 原高导子线性和的一致角色扭曲与低阶谱

固定冻结目标 L-goldbach-cut-0b24030c66e5ac8d8507eca1。本篇在原线性余项上删去一族角色，无须先平方或完成光滑因子。主结果用 OpenAI 定理 1.1 对全部 Dirichlet \(L\) 函数的 \(7/8\) 无零半平面。另给出同一证明在 \(1/2\) 无零半平面下的预算，后者有独立公开的 Lean 核验材料。全文以无零边界参数 \(\vartheta\in[1/2,1)\) 书写，移线保留固定正距离。[OpenAI 定理 1.1](https://github.com/openai/math/tree/main/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026) · [形式化范围](https://github.com/openai/math/blob/main/lean/docs/003.md) · [Dirichlet \(1/2\) 无零半平面核验记录，第 3 项](https://math.mit.edu/~drew/grh/)

## 1. 一致的尖截断角色前缀

令 \(\chi\) 为模 \(r\) 的角色，允许非本原，\(B\ge1\)，\(y\ge2\)，\(\tau\in\mathbb R\)。设 \(\Re s>\vartheta\) 内无零，允许主角色在 1 处的极点。对任意 \(\varepsilon>0\)，

$$
 \left|\sum_{m\le y}\mu(m)\chi(m)1_{(m,B)=1}m^{-i\tau}\right|
 \ll_{\vartheta,\varepsilon} y^{\vartheta+\varepsilon}
      (rB(2+|\tau|))^\varepsilon . \tag{1}
$$

对非主 \(\chi\)，(1) 的右端还控制以 \(\chi(m)m^{-i\tau}\) 或 \(\Lambda(m)\chi(m)m^{-i\tau}\) 为被加项的和，此时取 \(B=1\)。若在 \(\Lambda\) 和中只取素数，由 \(\sum_{p^a\le y,\ a\ge2}\log p\ll \sqrt y(\log(2y))^2\) 吸收差。

固定 \(\sigma_0>\vartheta\) 和 \(\epsilon_0>0\)。对非主 \(\chi\) 设 \(F_\chi(s)=L(s,\chi)\)，对主 \(\chi\) 设 \(F_\chi(s)=(s-1)L(s,\chi)/(s+1)\)，在 \(s=1\) 解析延拓。\(F_\chi\) 在所需半平面内非零。非主角色由周期和为零以及 Abel 求和，给在任意固定 \(\sigma>0\) 以上的多项式粗界。主角色使用 \((s-1)\zeta(s)/(s+1)\) 和有限 Euler 因子，也有关于 \(r(3+|\Im s|)\) 的多项式粗界。在以 \(2+it\) 为圆心、完全落在 \(\Re s>\vartheta\) 的圆盘上取解析对数。在 \(\Re s\ge3/2\) 的小圆上，由绝对收敛的 Euler 对数控制它，主角色额外的有理因子也有有界对数。Borel–Carathéodory 给较大中间圆上的 \(O(\log(r(3+|t|)))\) 界。三圆定理对所需更内侧的圆给 \(O((\log(r(3+|t|)))^a)\)，其中 \(a<1\)。选半径覆盖从 \(\sigma_0+it\) 到 \(2+it\) 的线段，略留正余量以用 Cauchy 估计对数导数。由此一致得到

$$
 |F_\chi(\sigma+it)|+|F_\chi(\sigma+it)^{-1}|
     +|F_\chi'(\sigma+it)/F_\chi(\sigma+it)|
 \ll_{\sigma_0,\vartheta,\epsilon_0}
       (r(3+|t|))^{\epsilon_0},\qquad \sigma\ge \sigma_0. \tag{2}
$$

在 \(\Re s\ge2\) 可直接用 Euler 乘积。非主角色的 (2) 给三种 Dirichlet 级数所需的界。主角色只用 \(1/L=(s-1)/((s+1)F_\chi)\)，其在 1 处为零。\(1_{(m,B)=1}\) 可吸收入诱导至 \([r,B]\) 的角色。在截点 \(\lfloor y\rfloor+1/2\) 用截断 Perron，右线 \(1+1/\log(2y)\)、高度 \(T=y^3\)，并对扭曲级数的 \(s+i\tau\) 用 (2)。移到严格介于 \(\vartheta\) 与 \(\vartheta+\varepsilon\) 的竖线，取 \(\epsilon_0\) 足够小。竖边只多 \(O(\log(2y))\)，水平边有 \(T^{-1}\)。尖截断误差的近区由 \(\min(1,y/(T|m-\lfloor y\rfloor-\tfrac12|))\) 求和，远区按绝对收敛级数估计。所得误差小于 (1) 的右端。扭曲不改变系数的绝对值。

定义 \(w_U(m)=-\sum_{b\mid m,\,b\le U}\mu(b)\)，在原带 \(m>1\) 与原权相等。给定整数 \(g\ge1\)，在非零 \(\mu(b)\) 上写 \(b=uk\)，\(u=(b,g)\mid\operatorname{rad}(g)\)。对非主 \(\chi\)，

$$
 \sum_{j\ge1}\frac{w_U(gj)\chi(j)}{j^s}
 =-L(s,\chi)\sum_{u\mid\operatorname{rad}(g)}\mu(u)
       \sum_{\substack{k\le U/u\\(k,g)=1}}\frac{\mu(k)\chi(k)}{k^s}. \tag{3}
$$

在绝对收敛区内，这由 \(b\mid gj\iff k\mid j\) 得到。固定 \(\sigma>\vartheta\) 留正余量，用 (1) 与部分求和控制内层，取前缀的指数损失小于 \(\sigma-\vartheta\)，得到一致于 \(U/u\) 的 \(O_\epsilon((rg(2+|t|))^\epsilon)\)。部分求和只作用在实权 \(k^{-\sigma}\)。结合 (2) 和除数界，(3) 在内侧竖带有同类界。再用半整数 Perron 得

$$
 \left|\sum_{j\le y}w_U(gj)\chi(j)j^{-i\tau}\right|
 \ll_{\vartheta,\varepsilon}y^{\vartheta+\varepsilon}
          (rg(2+|\tau|))^\varepsilon. \tag{4}
$$

Perron 近截点的误差用 \(|w_U(gj)|\le\tau(g)\tau(j)\)，远端绝对级数用 \(\tau(g)\zeta(\Re s)^2\)。式 (4) 保留了短 Möbius 截断的抵消，预算中没有 \(U^{1-\vartheta}\) 的展开因子。

## 2. 原高导子上的稀疏角色掩膜

沿用 \(e\mid n\)、\(J=A/e\)、\(X=JP\)、\(N=n/e\)、\(Y=U/e\)。原高本原导子为 \(f=qd\)，其中 \(d\mid v\le Y\)、\((v,en)=1\)，\(q>U\) 为素数，\(q\nmid n\)。真素数 \(p>U\) 可从初始归约直接保留。每个 \(e,q,d\) 的本原 \(\chi\bmod qd\) 可乘以任意模长至多 1 的系数 \(\omega_{e,q,d}(\chi)\)，且该系数在合并 \(v/d\) 的完整前缀时与 \(v/d\) 无关。记 \(K_{e,q,d}=\sum_\chi|\omega_{e,q,d}(\chi)|\)。[原高本原线性余项，式 (4)](../type2-b23-rounds-19-25/rounds-21-25.md#第二十二轮--把截断移到真正的本原导子)

固定 \(e,q,d\)，令 \(Y_d=Y/d\)。合并 \(v=dm\) 的完整右前缀。展开 \(1_{(m,j)=1}\) 后，\(k\mid j\) 的系数为

$$
 c_{d,k}=\frac{1_{(k,den)=1}\mu(k)^2}{\varphi(k)}
        \sum_{\substack{u\le Y_d/k\\(u,kden)=1}}\frac{\mu(u)}{\varphi(u)}
        \quad (k\le Y_d). \tag{5}
$$

真素数 \(p>U\) 自动与 \(m\) 互素，\(\chi\) 的零延拓处理 \(qd\) 的掩膜。对任意 \(0<\eta<1-\vartheta\)，(1) 的主角色情形给出

$$
 |c_{d,k}|\ll_{\eta,\varepsilon} n^\varepsilon
          Y_d^{-\eta} k^\eta/\varphi(k). \tag{6}
$$

细节是先用部分求和得到 \(\mu(u)/u\) 互素前缀，其无穷和因 \(1/L(1+s,\chi_0)\) 在 \(s=0\) 的零而为零。再用乘法卷积转至 \(\mu(u)/\varphi(u)\)。以未受限 \(\mu(u)/u\) 作基时，校正的素幂值在 \(\ell\nmid kden\) 为 \(-1/(\ell^a(\ell-1))\)，在 \(\ell\mid kden\) 为 \(+\ell^{-a}\)。校正的 \(\eta\) 阶绝对矩为 \(O_{\eta,\varepsilon}(n^\varepsilon)\)。前一种素数的 Euler 积绝对收敛，后一种只付 \(n^\varepsilon\) 的有限 Euler 积。[完整右截断合并](primitive-shared-columns-and-prime-dispersion.md)

对 \(k\mid j\) 写 \(j=k\ell\)，\((k,f)>1\) 的支路为空，其余由 (4) 给 \(n^\varepsilon(J/k)^\vartheta\) 的带相位左前缀。右素数前缀由 (1) 的素数版本给 \(n^\varepsilon P^\vartheta\)。原 \(j,p\) 锐区间取前缀差。固定 \(q\) 的尖锐乘积条件 \(jp\in I_{e,q}\) 用上、下两次有限 Perron 分离。取半整数端点、实部 \(1/\log(2n)\)、高度 \(n^{10}\)，支撑 \(jp\ll n\) 上逐项误差 \(O(n^{-9})\)，核的绝对 \(L^1\) 只付固定次对数。(1)、(4) 在整个高度内以 \(n^\varepsilon\) 一致，缩小其中所用指数即可。原盒各端点仍保留。因 \(\eta<1-\vartheta\le\vartheta\)，\(\sum_{k\ge1}k^{\eta-\vartheta}/\varphi(k)\) 收敛。代入原线性余项得

$$
 |\mathcal R_e(\omega)|
 \ll_{\vartheta,\eta,\varepsilon}
 n^\varepsilon X^\vartheta
 \sum_{q\asymp Q}\frac{\log q}{\varphi(q)}
            \sum_{d\le Y}\frac{Y_d^{-\eta}K_{e,q,d}}{\varphi(d)}. \tag{7}
$$

原本原阈值 \(qd>R_e\) 及任何导子掩膜都可放在 \(K_{e,q,d}\) 中。若角色掩膜可依赖 \(v/d\)，则仍有 \(O_\varepsilon(n^\varepsilon X^\vartheta K_0)\) 界，其中 \(K_0\) 是每个名义模数和每个本原导子上系数的统一绝对和。此时把 \(\chi\) 诱导为模 \(qv\) 的非主角色，用 (1)、(4) 和同一个乘积前缀分离。对 \(q,v,d\mid v\) 付 \(\sum_q(\log q)/\varphi(q)\) 和 \(\sum_{v\le Y}\tau(v)/\varphi(v)\) 的调和预算。

## 3. 大素数处的低阶分量与子群陪集

写 \(\chi=\chi_q\chi_d\)。模 \(q\) 的角色群是 \(q-1\) 阶循环群，阶至多 \(R\) 的角色个数为

$$
 \sum_{\substack{m\mid q-1\\m\le R}}\varphi(m)\le R\tau(q-1). \tag{8}
$$

保留全部本原 \(\chi_d\)。于是 \(K_{e,q,d}\le \varphi(d)R\tau(q-1)\)。对 \(d\asymp D\) 得

$$
 \big|\mathcal R_{e,D}(\operatorname{ord}\chi_q\le R)\big|
  \ll_{\vartheta,\eta,\varepsilon}
    n^\varepsilon X^\vartheta R D(D/Y)^\eta. \tag{9}
$$

对全部 \(d\le Y\)，同理为 \(O(n^\varepsilon X^\vartheta RY)\)。按 OpenAI 的 \(\vartheta=7/8\) 取 \(R=n^{1/16-\delta}\)，全族相对 \(n\) 有 \(\delta\) 的固定幂次余量，原盒数和 \(e\mid n\) 的求和至多花 \(n^\varepsilon\)。这包括固定阶角色、阶增长的角色以及全部允许的小导子分量，低 \(C\) 余盒也适用。

选任意子群 \(H_q\le(\mathbb Z/q)^\times\) 和其上的角色 \(\nu_q\)。满足 \(\chi_q|_{H_q}=\nu_q\) 的角色构成湮灭子群的陪集，基数为 \([(\mathbb Z/q)^\times:H_q]\)。用这个指数替换 \(R\tau(q-1)\)，(9) 仍成立，并允许随 \(q\) 选群。若 \(\nu_q\) 平凡，点质量向这部分角色的投影恰给一个乘法陪集上的均匀平均。若 \(\nu_q\) 非平凡，则给同一陪集上的带角色平均。

在独立的 \(\vartheta=1/2\) 输入下，全 \(d\) 的低阶阈值可放为 \(R=n^{7/16-\delta}\)。同一输入还将此前完整右前缀大筛 \(F\sqrt X\,Y_*^{-\eta}\) 的整导子充分条件推进到 \(2\beta+3\rho<17/16\) 有固定余量，其中 \(Q=n^{\beta+o(1)},D=n^{\rho+o(1)}\)。代表盒 \(\beta=9/20\) 对应 \(\rho<13/240\)，右除数上端仍为 \(\rho=1/16\)。[先前整导子结算及受限前缀](prime-dispersion-common-factors-and-linear-obstruction.md#4-固定无零半平面对完整右前缀的幂次推进)

## 4. 由固定小素数生成的陪集投影

固定 \(r_0\) 个不同的小素数 \(\ell_1,\dots,\ell_{r_0}\)，令 \(H_q\) 为它们在 \((\mathbb Z/q)^\times\) 中生成的子群，略去 \(q\) 等于其中一个生成元的情形。对 \(B\ge2\)，有

$$
 \#\{q\asymp Q:\ q\ {\rm prime},\ |H_q|<B\}
 \ll_{r_0,\ell_i}\frac{B^{1+1/r_0}}{\log(2Q)}. \tag{10}
$$

取 \(L_0=\lceil B^{1/r_0}\rceil\)。若 \(|H_q|<B\)，指数盒 \(\{0,\ldots,L_0\}^{r_0}\) 中两项在模 \(q\) 相同。取非零指数差 \(z\in[-L_0,L_0]^{r_0}\)，则 \(q\mid M_z\)，其中 \(M_z=\prod_{z_i>0}\ell_i^{z_i}-\prod_{z_i<0}\ell_i^{-z_i}\)。唯一分解给 \(M_z\ne0\)，且 \(\log|M_z|\ll_{r_0,\ell_i}L_0\)。对至多 \(O_{r_0}(L_0^{r_0})\) 个指数差求和，再用每个 \(q\asymp Q\) 对非零乘积的对数贡献 \(\gg\log(2Q)\)，即得 (10)（重复出现只增加上界）。

取 \(B=Q^{r_0/(r_0+1)-\lambda}\)。例外 \(q\) 可在原真素数物理和中删去。固定 \(q\) 和 \(a\asymp A\)，有 \(q>A\)、\(q\nmid n\)，\(p\) 在模 \(q\) 的一个类，最多 \(O(P/Q+1)\) 个位置，各分解权由 \(n^\varepsilon\) 控制。原余盒 \(P\gg Q\)，故例外的总绝对预算为 \(O_\varepsilon(n^\varepsilon AP\,Q^{-\lambda(1+1/r_0)})\)。先前删主特征、低本原导子和大 \(e\) 的估计可限制 \(q\) 的任意子集，因此也可先删例外再作原投影。其余 \(q\) 有子群指数 \(O(Q^{1/(r_0+1)+\lambda})\)。在原余区 \(n^{7/16-o(1)}\ll Q\ll n^{2/3+o(1)}\)，取 \(r_0=12,\lambda=1/128\)，则
\((2/3)(1/13+1/128)<1/16\)。按 \(\vartheta=7/8\) 用 (9) 的子群版本，真高导子原线性和在幂次预算内可把 \(q\) 局部核换成

$$
 \Pi_q(m;N)-\frac1{|H_q|}\sum_{h\in H_q}\Pi_q(m;Nh)
       =1_{m\equiv N\bmod q}-\frac{1_{m\bmod q\in NH_q}}{|H_q|}. \tag{11}
$$

这里 \(m=jp\)，另一侧小导子 \(\Pi_d(m;N)\) 的目标保持原 \(N\)。恒等式对 \(q\mid m\) 也成立，两项皆零。对单位 \(m\)，先用 \(\Pi_q(m;N)=1_{m\equiv N}-1/(q-1)\)，然后在 \(H_q\) 上取平均；在角色侧这恰保留 \(\Pi_q\) 中限制到 \(H_q\) 后为平凡的非主角色。由此可在每个非例外 \(q\) 上按固定小素数生成的乘法轨道中心化，误差在旧覆盖之外也有统一幂次节省。

## 5. 有可控逆乘子的有限膨胀差分

任给固定 \(\kappa>0\)，可直接在原高导子线性和中删去一个邻近于共同不变方向的角色族，使确定的有限膨胀差分存在 \(O_\kappa(n^\kappa)\) 的逆乘子。具体取 \(a=\min(1/200,\kappa/4)\)、\(r_0=\lceil15/(16a)\rceil\)，固定 \(r_0\) 个不同素数，令 \(L_0=\lfloor Q^a\rfloor\)。这次删去所有在 \([-L_0,L_0]^{r_0}\) 内存在非零乘法关系的 \(q\)。依 (10) 的同一乘积论证，这些素数有 \(O(Q^{a(r_0+1)}/\log(2Q))\) 个，\(a(r_0+1)\le15/16+2a<1\)，可在原物理和中吸收。剩余 \(q\) 上小指数盒 \(\{0,\ldots,L_0\}^{r_0}\) 的积在群中都不同，记为 \(\mathcal A_q\)，其基数为 \((L_0+1)^{r_0}\ge Q^{ar_0}\)。

定义有限差分

$$
 {\mathcal D}_q K(m)
  =K(m)-\frac1{2r_0}\sum_{i=1}^{r_0}
                         \bigl(K(\ell_i m)+K(\bar\ell_i m)\bigr),
 \qquad
 d_q(\chi_q)=\frac1{r_0}\sum_{i=1}^{r_0}(1-\Re\chi_q(\ell_i)).
 \tag{12}
$$

乘法角色上的特征值为 \(d_q(\chi_q)\)。若 \(d_q(\chi_q)<1/(100r_0^3L_0^2)\)，则
\(\max_i|\chi_q(\ell_i)-1|^2\le 2r_0d_q(\chi_q)\)。每个 \(h\in\mathcal A_q\) 的总指数至多 \(r_0L_0\)，用单位圆上乘积的望远镜不等式得 \(|\chi_q(h)-1|<1/2\)。于是这类角色使 \(|\sum_{h\in\mathcal A_q}\chi_q(h)|>|\mathcal A_q|/2\)。精确乘法正交给它们的数目

$$
 \le 4(q-1)/|\mathcal A_q|\ll Q^{1/16}. \tag{13}
$$

乘上全 \(d\) 的基数代价 \(Y\)，由 (7) 得 \(O_\varepsilon(n^\varepsilon X^{7/8}YQ^{1/16})\) 的原线性预算。因 \(Q\le n^{2/3+o(1)}\)，上式至多 \(O_\varepsilon(n^{47/48+\varepsilon})\)。例外素数也在这一预算内，因为 \((1-15/16-1/100)\cdot 7/16>1/48\)，且 \(Q\ge n^{7/16-o(1)}\)。该预算允许累计原盒及 \(e\) 的求和。剔除这些角色后，把 \(q\) 部分的 Fourier 系数改乘 \(d_q(\chi_q)^{-1}\)，得到重权核 \(K_q\)。逐项有 \({\mathcal D}_q K_q=\Pi_q^{\rm keep}\)，并且

$$
 \sup_{\chi_q\ {\rm keep}} d_q(\chi_q)^{-1}
             \le 100r_0^3L_0^2\ll_\kappa n^\kappa. \tag{14}
$$

固定每个原 \(q,d\) 时，\(\mathcal D_q\) 只作用于 \(q\) 局部核，不改变小导子的目标或原盒窗。因此 (12)–(14) 把稠密谱的线性剩余量变成有限个有固定乘数的局部差分，允许付任意预先给定的小幂次。把一个膨胀移到 \(j\) 列时，直接有 \(w_U(\ell m)=w_U(m)\)（\(\ell\mid m\)）和 \(w_U(\ell m)=w_U(m)-w_{U/\ell}(m)\)（\(\ell\nmid m\)），由平方自由除数的配对得到。相应箱端点也必须膨胀。现有推导给出差分表示及逆乘子的成本，尚缺对膨胀后真实权的有符号估计。

## 6. 稠密谱的剩余预算

代表盒 \(F\asymp n^{41/80},D\asymp n^{1/16}\) 上，即使用 \(\vartheta=1/2\)，若在 (7) 用全部角色的基数加总点态界，所得预算仍为 \(n^{1/2}F=n^{81/80+o(1)}\)。有限差分给出另一种组织这个稠密谱的方式。上次约分倒数谱中的宽间距非零频和原冻结引理仍开放。

有限核验包括 4,800 个左权系数、3,400 个右前缀、2,874 个循环群阶数计数、1,650 个精确陪集投影、78 个可注入指数盒、9,516 个差分谱值及 8,910 个膨胀截断恒等式，并核对了有理数指数。有限核验只支持相应代数步骤，解析预算为以上书面证明。
