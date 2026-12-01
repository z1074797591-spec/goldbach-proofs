# Type-II 第（2，3）格的完整右截断权与宽间距混合零频

冻结目标是 [L-goldbach-cut-0b24030c66e5ac8d8507eca1](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1)。沿原 \(p\) 分散，在最大导子超过平方根固定幂次的盒内，可恢复完整右 Möbius 截断权，同时保留真大素因子。重新对整数 \(p\) 变量做 Poisson 后，不同 \(q\)、不同 \(j\) 的混合零频有幂次节省。非零频仍待估计。这里采用 OpenAI 公开的 \(\zeta\) 无零半平面 \(\Re s>7/8\)，只用其对普通受限 Möbius 前缀的推论。[公开定理及形式化范围](https://github.com/openai/math/blob/main/lean/docs/003.md) · [原余项 (4)](../type2-b23-rounds-19-25/rounds-21-25.md#第二十二轮--把截断移到真正的本原导子)

## 1. 在原整数分散中恢复右截断权

取 \(e\mid n\)、\(N=n/e\)、\(J=A/e\)、\(X=JP\)、\(Y=U/e\)，本原阈值为 \(R_e=\sqrt X L^{-B}\)，\(L=\log n\)。继续排除 \(j\mid N\)，故在整数 \(x\asymp P\) 上 \(M_j(x)=N-jx\ne0\)。对固定右辅助除数 \(m\) 取带 \(1_{(x,m)=1}\) 的整数延拓。原素数 \(p>U\) 自动满足这个掩膜，所以线性和未受改变。

用之前的真实左权平均估计，在线性和中先移除 \(q\) 局部投影的约分平均项。对 \(d>1\) 用原 \(j\) 区间上本原均值的完全消失。对 \(d=1\) 用受限 Mertens 前缀及平方根尺度以下的端点误差。这一步已在原 \(p\) 路线给出；采用无零半平面后两部分都有固定幂次的节省。[真大素因子归约](prime-dispersion-common-factors-and-linear-obstruction.md#2-用真实左权移去大素数处的约分平均项) · [受限前缀式 (12)](prime-dispersion-common-factors-and-linear-obstruction.md#4-固定无零半平面对完整右前缀的幂次推进)

在 \(q\mid M_j(x)\) 且 \(q\nmid n\) 的项上，余下的高导子小因子核为

$$
 K^{>}_{q}(j,x)=
 \sum_{\substack{d\le Y,\ (d,en)=1\\qd>R_e}}
 \mu(d)\Pi_d(jx;N)
 \sum_{\substack{m\le Y/d\\(m,dej n x)=1}}\frac{\mu(m)}{\varphi(m)} .
\tag{1}
$$

定义 \(K^{\le}_q\) 为把 \(qd>R_e\) 换成 \(qd\le R_e\) 的同一表达式。假设该 \(q\) 盒有 \(qY/R_e\ge n^\sigma\)，\(\sigma>0\) 固定。若 \(q>R_e\) 则 \(K^\le_q=0\)。否则，每个这样的 \(d\) 都满足 \(Y/d\ge qY/R_e\)。因此对固定 \(0<\eta<1/8\)，用之前的受限前缀和投影除数界，统一有

$$
 |K^{\le}_q(j,x)|
 \ll_{\eta,\varepsilon} n^\varepsilon
      (qY/R_e)^{-\eta}\sum_{d\le Y}|\Pi_d(jx;N)|
 \ll_{\eta,\varepsilon} n^{-\sigma\eta+\varepsilon}.
\tag{2}
$$

第一式的排除参数 \(B_0=dej n x\) 为正整数且 \(\ll n^{O(1)}\)。式 (2) 使用 \(\sum_d|\Pi_d(jx;N)|\ll L\tau(|M_j(x)|)\)，以及 \(M_j(x)\ne0\)。对 \(q\) 求和时保留 \(q\mid M_j(x)\)，故 \(\sum_q(\log q)1_{q\mid M_j(x)}\le \log|M_j(x)|\)。乘上真实 \(j\) 权后，对每个 \(x\) 的替换成本为 \(O_{\eta,\varepsilon}(J n^{-\sigma\eta+\varepsilon})\)。原物理和的点态绝对基线是 \(O_\varepsilon(Jn^\varepsilon)\)。所以在线性式替换有幂次节省，在 \(p\) 分散能量中的平方误差及交叉误差相对 \(PJ^2=X^2/P\) 也有幂次节省。逐 \(x,j\) 的绝对估计还允许同时保留异 \(q\)、宽间距和任意只依 \(q,q',j,j'\) 的有界掩膜。原锐 \(c\) 端点依赖 \(q,j,x\) 而与 \(d,m\) 的分解无关，可以保留。

将 \(K^\le_q\) 加回后即可按 \(v=dm\) 精确重组。由于 \(\mu(v)\) 只取平方自由 \(v\)，\((v,jx)=1\) 时

$$
 \sum_{d\mid v}\frac{\Pi_d(jx;N)}{\varphi(v/d)}
     =1_{jx\equiv N\bmod v}.
\tag{3}
$$

这是完整角色空间按本原导子分解，且 \(\varphi(d)\varphi(v/d)=\varphi(v)\)。若 \((v,jx)>1\)，原投影和 \(m\) 的延拓掩膜使每项为零，右侧也为零，因为 \((v,N)=1\)。所以恢复的核为

$$
 K_{q}(j,x)=
 \sum_{\substack{v\mid M_j(x),\, v\le Y\\(v,en)=1}}\mu(v).
\tag{4}
$$

当 \(q\mid M_j(x)\) 时，\(q>U\)，(\(4\)) 就是 \(M_j(x)/q\) 上的完整右截断权。这个转移对固定幂次低于 \(n^{9/16}\) 的 \(C\) 盒成立。具体地，若 \(C\le n^{9/16-\sigma_0}\)，则 \(qY/R_e\ge n^\sigma\) 对任意固定 \(0<\sigma<\sigma_0\) 终成立，因为 \(e\) 的原截断为次幂，且近饱和盒只损失固定次对数。代表盒 \(C\asymp n^{11/20}\) 上的余量可任取 \(\sigma<1/80\)。原盒中最大导子贴近平方根的薄层在此前的投影表达式中处理。

## 2. 异大素因子和宽间距的零频结算

在上节适用的盒内，用 (4) 打开两个右截断。固定 \(q\ne q'\) 和 \(j\ne j'\)，两个同余为

$$
 jx\equiv N\bmod qv,\qquad j'x\equiv N\bmod q'v',
 \qquad (v,j)=(v',j')=1.
\tag{5}
$$

由于 \(q,q'>\max\{2J,U\}\)，两模的公因子为 \(r=(v,v')\)。兼容条件恰为 \(j\equiv j'\bmod r\)。兼容时有单个模 \(q q'[v,v']\) 的类。保持原先的 \(x\) 主宰窗及依赖 \(x,j,q\) 的盒权，这些函数和 \(v,v'\) 无关。记乘积窗的积分为 \(I_{j,j',q,q'}\)，其绝对值 \(\ll P\)。对 (5) 作 Poisson，零频为

$$
 \frac{I_{j,j',q,q'}}{q q'}\,
 \sum_{\substack{v,v'\le Y,\ (vv',en)=1\\(v,j)=(v',j')=1\\
                  (v,v')\mid j-j'}}
                 \frac{\mu(v)\mu(v')}{[v,v']}.
\tag{6}
$$

Poisson 可先用光滑原盒权；零频的同一表达式直接使用区间积分。这个零频来自重组后的真除数条件，和原本原投影的约分频率中自动消失的 \(h=0\) 是两套表达式。

置 \(v=ra,\ v'=rb\)。有贡献时 \(r\) 平方自由，三个变量两两互素，且 \((r,en j j')=1\)。原和变为

$$
 \sum_{\substack{r\mid |j-j'|\\r\le Y,\ (r,en j j')=1}}\frac{\mu(r)^2}{r}
  \sum_{\substack{a,b\le Y/r\\(a,b)=1\\(a,ren j)=1\\(b,ren j')=1}}
        \frac{\mu(a)\mu(b)}{ab}.
\tag{7}
$$

固定 \(b\)，对 \(a\) 用受限 \(\mu(a)/a\) 前缀，排除参数为 \(bren j\)。对 \(b\) 只付调和和。于是 (7) 绝对值为

$$
 \ll_{\eta,\varepsilon} n^\varepsilon Y^{-\eta}
                 \sum_{r\mid |j-j'|}r^{-1+\eta}
 \ll_{\eta,\varepsilon} n^\varepsilon Y^{-\eta}.
\tag{8}
$$

这里真正使用 \(j\ne j'\)，使 \(r\) 限于一个非零整数的除数。这个证明允许同一尺度上任何只依 \(j,j',q,q'\) 的间距或导子掩膜。乘 \(\log q\log q'\) 与两条 \(w_U(ej)\) 左权。因 \(\sum_{q\asymp Q}\log q/q\ll1\)，整盒的混合零频为

$$
 O_{\eta,\varepsilon}(n^\varepsilon Y^{-\eta}PJ^2).
\tag{9}
$$

由于 \(Y=n^{1/16-o(1)}\)，可取任何固定小于 \(1/128\) 的幂次节省。同 \(j\) 已由此前的近邻估计吸收。式 (9) 允许固定 \(j,j'\) 时分别对两个真右 Möbius 列求和，并留有原宽间距。它不给非零频预算。

## 3. 去除两侧短右除数后的非零频

若固定 \(Q\) 盒允许 \(Q V_0\le \sqrt X n^{-\kappa}\)（\(\kappa>0\) 固定），可以从 (4) 删去 \(v\le V_0\)。证明用原投影反写短前缀。当 \(v\le V_0\) 时，\(f=qd\le QV_0\) 到固定倍数。在取整数 \(x\) 的范数时，对每个 \(m\) 把共同的 \(1_{(x,m)=1}\) 放在全部导子和之外，并用它的模长至多一。然后对该 \(m\) 的共用 \(j\) 权用本原乘法大筛和对偶加性大筛。平方根尺度以下各导子层产生

$$
 \ll_\varepsilon n^\varepsilon (P+Q^2V_0^2)J
\tag{10}
$$

的能量预算，已用 Minkowski 合并 \(m\) 及导子盒。真 \(q\) 除数与本原 \(q\) 投影之间的约分平均项，沿第一节同一左权平均估计结算。这个证明允许 \(v\) 的原锐上限、其他只依 \(v,q\) 的掩膜及原乘积端点，后者先按旧前缀核分开。因 \(P/X=1/J\) 且 \(QV_0\le\sqrt X n^{-\kappa}\)，(10) 相对目标能量是幂次小量。与全物理核合并时，Cauchy–Schwarz 支付交叉项。也可先在线性和中用该小量，再研究长 \(v\) 的方差。

若保留整段 \(V_0<v,v'\le Y\)，(7) 的内层区间从 \(0<a\le Y/r\) 换为 \(V_0/r<a\le Y/r\)。当 \(r\le V_0\) 时用两个受限前缀的差，当 \(r>V_0\) 时下前缀为空。二者均给 \(\ll n^\varepsilon V_0^{-\eta}r^\eta\) 的单列估计，故 (9) 中 \(Y^{-\eta}\) 换为 \(V_0^{-\eta}\)。例如 \(Q\asymp n^{9/20}\) 时取 \(V_0=n^{1/20-\kappa_1}\)，对任意小的固定 \(\kappa_1>0\)，短右除数和真移位后的零频可以同时结算。

非零频可用一条直接的行列式表示保留整个长右截断。设 \(g=(j,j')\)、\(j=g a,j'=g b\)，写 \(M_j(x)=qv y\)、\(M_{j'}(x)=q'v' y'\)。则

$$
 bqv y-aq'v' y'=N(b-a),\qquad
 \frac{N-qv y}{a}\equiv 0\bmod g.
\tag{11}
$$

互素 \(a,b\) 使等式本身保证第一个分式为整数。第二个条件使它等于 \(g x\)，保留原 \(x\) 区间与窗即可反向恢复 (5)。在兼容列 \(r=(v,v')\) 上，\(y\) 的步长为 \(j q'v'/r\)，由 \(x\) 的步长 \(q q'[v,v']\) 得到。因此虽然 (11) 可以换掉一个倒数分数，按原长度 \(y\asymp (C/e)/v\) 做 Poisson 的实际频率尺度仍为 \(q q'[v,v']/P\)。代表盒中 \(v,v'\asymp U\) 时仍达 \(n^{11/40}\)，原位移 \(N(b-a)\) 保留在相位里。仅重排列、取绝对值或将 \(r\) 固定，都未给出下一步所需的宽间距非零频节省。Pascadi 的卷积和行列式定理提供相关比较，但卷积结论对原余类大小和短列有限制，行列式定理的平衡光滑列与 (11) 的长度不同。[Pascadi 定理 5.2–5.3](https://arxiv.org/html/2611.34917v1#S5.SS2)

## 4. 两侧真实权的大加性导子支撑

在上述恢复完整 \(v\) 的版本上，再把右除数条件按**加性频率**分组。对平方自由 \(a\)，定义

$$
 A_a(M)=\frac{c_a(M)}{a}
       =\prod_{r\mid a,\ r\ \mathrm{prime}}
           \left(1_{r\mid M}-\frac1r\right),\qquad A_1=1 .
\tag{12}
$$

这里 \(c_a\) 是 Ramanujan 和，其频率仅取单位分子。与乘法投影 \(\Pi_a\) 的区别在于 (12) 的常数为 \(1/r\)，且无单位条件。以下求和中的 \(a\) 均为平方自由整数。对 \(M\ne0\) 有

$$
 \sum_{a\le n^{O(1)}} |A_a(M)|
 \le \sum_{r\mid |M|}\sum_{b\le n^{O(1)}}\frac1b
 \ll L\tau(|M|).
\tag{13}
$$

在 (4) 中可插入 \((v,j)=1\)，因为 \((v,n)=1\) 且 \(v\mid M_j(x)\) 时此条件自动成立。利用 \(1_{v\mid M}=\sum_{a\mid v}(a/v) A_a(M)\) 并写 \(v=ab\)，得到

$$
 K_q(j,x)=
 \sum_{\substack{a\le Y\\(a,en j)=1}}\mu(a) A_a(M_j(x))\,M_{aen j}(Y/a),
 \qquad
 M_D(y)=\sum_{\substack{b\le y\\(b,D)=1}}\frac{\mu(b)}b .
\tag{14}
$$

真实左权有完全类似的表达式。把 \(b\mid ej\) 的平方自由除数写成 \(b=u k\)，\(u\mid\mathrm{rad}(e)\) 且 \((k,e)=1\)，再用同一加性分解。于是

$$
 w_U(ej)=-
 \sum_{u\mid\mathrm{rad}(e)}\mu(u)
       \sum_{\substack{s\le U/u\\(s,e)=1}}
                \mu(s)A_s(j)\,M_{se}(U/(us)).
\tag{15}
$$

在 (14) 中任取固定小 \(\lambda>0\) 后，\(a\le Y n^{-\lambda}\) 的部分逐 \(j,x\) 为 \(O_\varepsilon(n^{-\eta\lambda+\varepsilon})\)，由 (13) 及受限 \(M_D(y)\) 的幂次前缀直接得到。在 (15) 中同样对每个 \(u\) 移去 \(s\le (U/u)n^{-\lambda}\)，总逐 \(j\) 误差也是 \(O_\varepsilon(n^{-\eta\lambda+\varepsilon})\)。此处 \(j>0\)，而右侧已要求 \(M_j(x)\ne0\)。因此真实左右 Möbius 权都能压缩到靠近各自上限的**本原加性导子**。这一步直接对整个函数逐点成立。回到物理方差，\(q\mid M_j(x)\) 的调和预算和之前 \(O_\varepsilon(Jn^\varepsilon)\) 的点态上界可支付交叉误差。对不同 \(q\) 的宽间距配对，即使后来只保留非零相关频率，也可先替换两个完整行函数，再对替换后的函数作一次分散；因此不需把单个非零频逐一比较。

特别地，右 \(a=1\) 是 \(v\) 余类条件的常数分量，只保留 \(q\) 条件。右加性导子极低的项也可一起吸收。如果先把 \(v\) 截成 \(V_0<v\le Y\)，(14) 的 \(M_D(Y/a)\) 改成 \(M_D(Y/a)-M_D(V_0/a)\)，此时 \(a\le V_0 n^{-\lambda}\) 仍可用同样的逐点估计移去。这里控制的是各短截断权自身的低加性导子，和第 2 节的 \(x\) 相关零频是两个位置。

### 混合零频的双前缀节省

用加性表达式可以把 (9) 的单前缀节省加强为双前缀节省。固定不同的 \(q,q'\) 与 \(j,j'\)。条件 \(q\mid M_j(x)\)、\(q'\mid M_{j'}(x)\) 留下唯一的 \(x\bmod qq'\)。由于 \(a,a'<q,q'\)，这个条件在模 \([a,a']\) 上不改变均值。\(j\) 为模 \(a\) 的单位，\(j'\) 为模 \(a'\) 的单位，故两个 \(A\) 的约分加性频率只有在 \(a=a'\) 时能相消。在 \(a=a'\) 时有

$$
 \frac1a\sum_{x\bmod a}
    A_a(N-jx)\overline{A_a(N-j'x)}
 =\frac{c_a(j-j')}{a^2}
 =\frac{A_a(j-j')}{a}.
\tag{16}
$$

展开 \(A_a\) 后，频率正交强制两个单位分子满足 \(s j\equiv s' j'\bmod a\)。余相位的参数为 \(N(j'-j)\overline{j'}\)，乘以单位不改变 Ramanujan 和。在 \(j\ne j'\) 的条件下，两条前缀均可用幂次估计，而 \(\sum_a |A_a(j-j')|\ll L\tau(|j-j'|)\)。由于 \(2\eta<1\)，加权总量为

$$
 \begin{aligned}
 &\sum_a \frac{|A_a(j-j')|}{a}
     |M_{aen j}(Y/a)M_{aen j'}(Y/a)|\\
 &\hspace{15mm}\ll_{\eta,\varepsilon} n^\varepsilon Y^{-2\eta}
      \sum_a |A_a(j-j')|a^{2\eta-1}
 \ll_{\eta,\varepsilon} n^\varepsilon Y^{-2\eta}.
 \end{aligned}
\tag{17}
$$

所以完整右前缀下零频预算为 \(O_{\eta,\varepsilon}(n^\varepsilon Y^{-2\eta}PJ^2)\)，允许任意固定小于 \(1/64\) 的幂次节省。短右除数已删时把 \(Y\) 换成 \(V_0\)。如果两侧已移去小加性导子而 \(a\ge A_*\)，也可在剩余零频上直接用 \(1/a\le 1/A_*\) 和调和前缀上界，得到 \(O_\varepsilon(n^\varepsilon PJ^2/A_*)\)。

### 大公共加性因子的整频预算

物理变量还能直接处理 \((a,a')\ge B_1\) 的整段相关，允许 \(q\ne q'\) 和宽间距。固定 \(x,j,q,a\) 后，若 \(b\mid a,a'\) 且 \(b\ge B_1\)，将 \(A_{a'}=A_b A_{a'/b}\) 分解。第二边先由 (13) 对 \(a'/b\) 求和，再由 \(q'\mid M_{j'}(x)\) 对 \(q'\) 支付 \(\log |M_{j'}(x)|\)。对任何 \(x\)，

$$
 \sum_{j'\asymp J}|A_b(N-j'x)|
 \ll \sum_{r\mid b}\frac{J/r+1}{b/r}
 \ll \tau(b)(1+J/b).
\tag{18}
$$

若 \(r\mid b\) 且 \((r,x)>1\)，同余 \(xj'\equiv N\bmod r\) 无解，因为 \(N\) 为模 \(b\) 的单位。其余情形只有一个余类。再用 (13) 对第一边的 \(a\) 和合法 \(q\mid M_j(x)\) 求和，并付每个 \(a\) 的除数重数。所有截断前缀都可用 \(O(L)\) 的点态上界。于是全体配对的绝对能量

$$
 \ll_\varepsilon n^\varepsilon P J(1+J/B_1).
\tag{19}
$$

例如两侧同一个大加性导子 \(a=a'\) 可通过 (19) 从**整频**混合中吸收，节省由新的 \(a\) 下限直接给出。交集重数可用相同绝对上界支付。保留 \(b\) 的较小公共部分时，现有论证仍只能结算零频和已覆盖的小支路。

在剩余支撑上，两个 \(A_a(N-jx), A_{a'}(N-j'x)\) 与两个 \(A_s(j), A_{s'}(j')\) 均有约分加性分子。展开后，真实短权变成原 \(a,s\) 上界附近的显式 Möbius 前缀，仍在全部 \(q\) 之间共用。只对 \(x\) 作 Fourier 时，右两因子贡献斜率 \(-u j/a\) 和 \(u'j'/a'\)，左两因子保留 \(b j/s\) 与 \(-b'j'/s'\)。这提供了保留实际共用权的非零频表达式。宽间距、不同大素因子和两个右加性导子的小公因子支路仍需这些频率之间的定量抵消。

**剩余任务。** 在代表盒的两条真大素因子之间，已经可保留完整的右截断 Möbius 权。低本原导子补项、极短右除数、重组后的零频和两侧权自身的低加性导子均有独立的幂次预算。宽间距原 \(j,j'\) 和 \(v,v'\) 的共用有符号非零频仍需估计。外围平方根薄层和非互素小素因子还按此前归约结算。原冻结引理未闭合。

有限核验用整数算术对比了 3,840 组 CRT 与加性混合零频、13,440 组右权重组、1,596 组左权重组、1,518 组 Ramanujan 相关及 1,619 组行列式换元。解析估计依据各节书面推导。
