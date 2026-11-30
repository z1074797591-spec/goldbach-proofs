# Type-II short fibres and noncritical wide arcs

For the fixed-target Type-II (2,3) cell, this note gives an absolute estimate with a logarithmic saving for the full-circle coefficient of every individual dyadic box. It covers the previously short-fibre corner $AC\asymp n$. It also expands the set of boxes with a full wide-arc estimate. The complete frozen cell still has an intermediate-frequency and scale-summation problem.

- For $C\ge n^{1/2}$, freeze $a,q$ and write $p=p_0+qj,\ c=c_0-aj$. This fibre has length $C/A$, even when the two-prime fibre with fixed $a,c$ is short. A block Bonferroni upper sieve on $p$ has CRT support at most $Z^8$. Condition on the small-prime divisibility of $c$. The ensuing one-prime tilt preserves the signed truncated-Möbius square up to a polylogarithmic factor in $\log\log n$. Together with the prior sparse support of the other weight this gives the asserted bound.
- In noncritical wide arcs, the Burgess and Poisson estimates control complementary ranges of $n|\beta|$. They cover the full width when $3\alpha/2+4\gamma>59/32$ in the remaining scale rectangle, with fixed slack.
- [Type2BlockSieve.lean](../../lean/Conjectures/Goldbach/Type2BlockSieve.lean) checks the even Bonferroni bound, the total block budget, and the one-prime probability tilt and variance. The analytic arguments are written out below.

The module uses pinned Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

~~~sh
python .agents/skills/goldbach-lean-tools/scripts/verify_tool.py Conjectures.Goldbach.Type2BlockSieve --smoke
~~~

# 第十轮 · 短纤维上界筛与非临界宽弧

本轮在固定目标 $n$ 上完成两块。

1. **全圆固定系数的绝对权界延伸至每一个盒，即使 $AC\asymp n$。** 对原第（2，3）带的任意固定二分 a、c 盒，只要求 p、q 为大于 $U=\lfloor n^{1/16}\rfloor$ 的素数，有
   $$
   \sum_{ap+cq=n}|w_U(a)w_U(c)|\log p\log q
   \ll n(\log n)^{-\xi}
   $$
   对某个绝对 $\xi>0$ 成立。长 c 侧先固定 a、q，对 p 和 c 的共同线性参数使用上界筛，在筛权展开中保持截断 Möbius 权平方的符号。该方法绕开了第九轮固定 a、c 后的短双素参数区间。它给每盒的统一界，对可能有对数多个盒子的全带求和还需另行结算。
2. **非临界宽弧继续缩小。** 保持 $A\asymp n^\alpha,\ C\asymp n^\gamma,\ AP,CQ\asymp n$。在 $\alpha\in[1/4,1/3]$、$\gamma\in[1/3,19/48]$ 上，中央部分 $n|\beta|\le n^{1/512}$ 有 $o(n)$ 界，外翼 $n|\beta|\ge n^{19/24-2\gamma+\eta}$ 也有 $o(n)$ 界（$\eta>0$ 固定）。当 $3\alpha/2+4\gamma>59/32$ 且有固定正余量时，两段扩展后覆盖完整宽弧。例如 $\gamma>47/128$ 可与全部该范围内的 $\alpha$ 配对。结合第九轮和本轮第 1 项，这些新增盒的冻结次弧积分为 $o(n)$。

研究台的冻结任务与父格仍显示未证、未解决。第九轮审核 #6748 未关闭。新增的 Ramanujan 和、调和和、对角分拆模块已核对到主分支，后一个模块隔开对角与非对角而保留后者的消去问题。已核对公开工作关于反射素数上的尖锐 Möbius 权矩、经典 Burgess 和短区间等差素数分布。反射素数论文提供了相邻问题的结果，该文的反射行与本轮同时变化的两条线性形式范围不同。下面的短纤维上界直接用有限 CRT 展开和可验证的二阶矩型。[冻结任务](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [父格](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3) · [第九轮档案](https://github.com/z1074797591-spec/goldbach-proofs/blob/774f5dbb8d5b059cbf109ad6978604a85936ef00/research/notes/type2-full-wide-arcs.md) · [审核 #6748](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6748) · [研究台增量模块](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/d560cb8cff92c5dc4e47fd6d4ffb4e93e1d02628) · [反射素数上的尖锐 Möbius 矩](https://hexagonmath.org/pdf/2611.01098v1)

## 1. 单素数筛的分块上界

记 $L=\log n,\ L_2=1+\log\log(3n)$，取 $Z=n^{1/1000}<U$。筛去不整除指定坏数 $D_0\le n^{O(1)}$ 的奇素数 $\ell\le Z$。分块
$$
        Z^{2^{-i-1}}<\ell\le Z^{2^{-i}}\qquad(i=0,1,\ldots)
$$
至集合为空。对第 i 块的整除数目 $N_i$，用偶阶 $k_i=2(i+1)$ 的 Bonferroni 多项式
$$
    V_i(N_i)=\sum_{j=0}^{k_i}(-1)^j\binom{N_i}{j},\qquad V=\prod_i V_i .
$$
每个 $V_i$ 非负，并且大于等于 $1_{N_i=0}$。所以对 $p>U$ 为素数者 $V(p)=1$，且它给所有整数位置上的非负上界。展开 V 时每个平方自由乘积模数系数为 $0,1$ 或 $-1$，且乘积模数至多 $Z^8$，因为 $\sum_{i\ge0} 2(i+1)2^{-i}=8$。

对于独立的整除指标，各概率 $b_\ell\le1/(\ell-1)$，有
$$
      \mathbb E V \ll \prod_{\ell}(1-b_\ell)
$$
且常数绝对。具体地每块 $B_i=\sum_{\ell\text{ 在第 i 块}}b_\ell$ 至多同一个常数，来自素数调和和的 Mertens 估计。又 $b_\ell\le1/2$，所以空块事件的概率为 $\prod(1-b_\ell)\ge\exp(-2B_i)$。相邻两阶 Bonferroni 界给
$$
 0\le \mathbb E V_i-\prod_{\ell\text{ 在第 i 块}}(1-b_\ell)
        \le \frac{B_i^{k_i+1}}{(k_i+1)!}.
$$
与空块概率比较后，块修正因子的乘积有界，因为 $k_i$ 线性增长。这一整套筛权只需统计短纤维中小于 $Z^8$ 的模数。

## 2. 局部条件化与截断 Möbius 方差

### 2.1 在 $a p+q c=n$ 上的随机模型

固定 $a\asymp A$ 和素数 $q>U$，假设 $q\nmid an$。整数解参数化为
$$
       p=p_0+q j,\quad c=c_0-a j,\quad ap_0+q c_0=n.
$$
限制 $c\asymp C$ 后 j 在长度 $O(C/A)$ 的区间，令 $X\asymp C/A$ 为可容纳该区间的长度。筛权采用第 1 节，坏数 $D_0=2a q n$。对 $\ell\nmid a$，c 整除指标 $Y_\ell=1_{\ell\mid c}$ 的局部概率为 $1/\ell$。对 $\ell\mid a$，指标是常量 $1_{\ell\mid n}$，因为 q 与 a 互素。不同素数的模型由 CRT 独立。

在筛 p 的好素数 $\ell\nmid2aqn$ 上，p 与 c 的零点各有一个且互异。故在给定所有相关 c 指标后，p 整除指标独立，其条件概率为
$$
       b_\ell=0\quad(Y_\ell=1),\qquad
       b_\ell=\frac1{\ell-1}\quad(Y_\ell=0).
$$
第 1 节于是给
$$
 \mathbb E(V(p)\mid (Y_\ell)_\ell)
 \ll
 \frac{L_2^{O(1)}}{L}
 \prod_{\ell\le Z,\ \ell\nmid D_0}
           \left(\frac{\ell}{\ell-1}\right)^{Y_\ell}.
$$
这是因为 $Y_\ell=0$ 时 $1-b_\ell\le1-1/\ell$，$Y_\ell=1$ 时需补乘 $\ell/(\ell-1)$。删去 $\ell\mid D_0$ 对 Mertens 乘积只花固定次 $L_2$。最后的乘积可以精确吸收到 c 的独立模型中。对每个受影响素数，
$$
 \rho_\ell=\frac{\ell}{\ell^2-\ell+1}
   =\frac1\ell+O(\ell^{-2}),\qquad
 \rho_\ell(1-\rho_\ell)\le\frac1\ell .
$$
未受影响的概率仍为 $1/\ell$ 或固定指标。全体归一因子为 $\prod_\ell(1+1/\{\ell(\ell-1)\})=O(1)$。因此要做的是这一轻微倾斜后的平方矩，而不是对每个 Möbius 项分别取绝对值。

### 2.2 一致于坏素因子的平方矩

设 $b=(a,n)$。将 $w_U(c)=-\sum_{d\le U}\mu(d)1_{d\mid c}$ 按 d 的固定指标部分 $v\mid\operatorname{rad}(b)$ 划分，再用 Minkowski，得
$$
 (\mathbb E_{\rho}|w_U(c)|^2)^{1/2}
 \le \tau(b)\max_{Y\le U}
 \left\|\sum_{\substack{d\le Y\$d,a)=1}}\mu(d)\prod_{\ell\mid d} Y_\ell\right\|_2 .
$$
平方展开后，设 $G(d)=\prod_{\ell\mid d}\rho_\ell$，对平方自由数乘法扩张。相似地定义 $H(d)=\prod_{\ell\mid d}\rho_\ell/(1-\rho_\ell)$。因
$$
 G([d,e])=G(d)G(e)\sum_{\ell\mid (d,e)}H(\ell)^{-1},
$$
每个平方矩恰为
$$
 \sum_{\substack{k\le Y\$k,a)=1\\k\ {\rm sf}}}
       \prod_{\ell\mid k}\rho_\ell(1-\rho_\ell)
 \left|\sum_{\substack{j\le Y/k\$j,ak)=1}}\mu(j)G(j)\right|^2 .
$$
外权至多 $1/k$，下面统一估计内和。

把 $\mu(j)G(j)$ 卷积拆成 $\mu(j)/j$ 与乘法函数 $c$，其素幂值为 $c(\ell^s)=(1/\ell-\rho_\ell)/\ell^{s-1}$。一致有 $\sum |c(j)|j^{1/4}=O(1)$。限制与 $M$ 互素的 $\mu/j$ 则可用素因子属于 M 的数、以权 $1/j$ 再作一次卷积（对应将缺失的 Euler 因子逆回）。对 $M\le n^{O(1)}$，取 $d_0=1/(4L_2)$，有
$$
 \prod_{\ell\mid M}(1-\ell^{-1+d_0})^{-1}\ll L_2^{O(1)}.
$$
证明是按 $\ell\le(\log n)^2$ 及其补集分开。前段 $\ell^{d_0}\ll 1$，调和素数和至多 $O(\log L_2)$。后段用 $O(\log n)$ 的素因子数上界。合并两次卷积后，将新卷积变量分在 $\sqrt X$ 两边。低段用标准 Mertens 估计 $\sum_{m\le x}\mu(m)/m\ll e^{-c\sqrt{\log x}}$。高段用上述带 $d_0$ 加权的绝对和及同一 Mertens 和的有界性。得一致界
$$
 \left|\sum_{\substack{j\le X\$j,M)=1}}\mu(j)G(j)\right|
 \ll L_2^{O(1)}
 \left(e^{-c\sqrt{\log X}}+e^{-c\log X/L_2}\right),
 \qquad X\ge1.
$$
代入平方矩，以 $\log(Y/k)$ 按单位区间分组，各组 $\sum 1/k=O(1)$，两指数包络总和至多 $O(L_2)$。所以
$$
       \mathbb E_{\rho}|w_U(c)|^2\ll \tau((a,n))^2 L_2^{O(1)}.
$$
此处消除了把所有整除模数的平方项直接取绝对值造成的 $(\log n)^2$ 损失，且统一坏素因子的成本是 $\log\log n$ 级。计算中可将 $\ell>U$ 的概率定义为 $1/\ell$，以便书写无限乘积，这些素数不出现在有限平方矩里。[经典 Mertens 估计](https://dlmf.nist.gov/27.11)

## 3. 从有限 CRT 模型回到真实短纤维

对 c 盒取整数 j 区间的长度参数 $X\asymp C/A$。对每个 $r$ 的筛项和每个 $d,e\le U$ 的 Möbius 平方项，整数计数与 CRT 模型的主值 $X$ 乘局部概率的误差为 $O(1)$，因为所有要求合起来是空或者单个模 $[r,d,e]$ 的类，固定的 c 指标只消去条件。故总误差 $O(U^2 Z^8)$，不必先控制此误差在每个局部类上的相对大小。$C\ge n^{1/2}$ 时 $X\gg n^{1/6}$，而 $U^2 Z^8\ll n^{1/8+8/1000}$，有固定幂次节省。主项是 $X\mathbb E(V(p)w_U(c)^2)$，由第 2 节控制。于是有一致估计
$$
 \sum_{\substack{j\in I\\p\ {\rm prime},\ p>U}} |w_U(c)|^2
   \ll \frac{X}{L}\,\tau((a,n))^2 L_2^{O(1)} .
$$
对同一 j 区间，Brun–Titchmarsh 在模 q 的 p 进程给 $\#p\ll X/\log X\ll X/L$，因 p 的区间长 $\asymp qX$、约分类且 q 为素数。Cauchy–Schwarz 并乘 $\log p\le L$，得到
$$
       \sum_{\substack{j\in I\\p\ {\rm prime},\ p>U}}
                  |w_U(c)|\log p
         \ll X\,\tau((a,n)) L_2^{O(1)} .
$$
这对任何附加 p、q 盒截断仍是上界。特别地，所用的长参数是 $C/A$，允许固定 a、c 后另一个参数区间 $n/(AC)$ 只有常数长。

对 q 求和使用 $\sum_{q\ll n/C}\theta_q\ll n/C$，对 a 求和时展开 $\tau((a,n))\le\sum_{g\mid a,\ g\mid n}\tau(g)$。第九轮条件 L1 节省
$$
 \sum_{\substack{a\asymp A\\g\mid a}}|w_U(a)|
        \ll (A/g)\tau(g)^4 L^{-\zeta_0/2}
$$
可用于 $g\le n^{\eta_0}$，$\eta_0<1/64$。其余 g 用平凡除数界和 $\sum_{g\mid n,\ g>n^{\eta_0}}\tau(g)/g$。对小 g 的加权除数调和和只长固定次 $L_2$，故得所称的单盒对数节省。$q\mid a$ 时同时 $q\mid n$，a 倍数与每个 p 唯一的 c 给 $O_\varepsilon(n^{1+\varepsilon}/U)$。$q\nmid a,\ q\mid n$ 时 $p=q$，每个 a、q 只有一个 c，这部分为 $O_\varepsilon(A n^\varepsilon)$。这些项均有幂次节省。$C<n^{1/2}$ 时 $AC\ll n^{5/6}$，第九轮的固定双线性参数筛已给统一节省。至此覆盖所有单盒的全圆系数。全带仍需处理盒数的对数成本，不能用一个单盒的微小对数节省乘任意盒数。[第九轮的条件支撑与短和](https://github.com/z1074797591-spec/goldbach-proofs/blob/774f5dbb8d5b059cbf109ad6978604a85936ef00/research/notes/type2-full-wide-arcs.md#9-用-möbius-支撑稀疏性控制全圆固定系数)

例如，对 $AC\ge n\exp(-(\log n)^{\xi/4})$ 的二分盒，a、c 离各自带上端的对数距离均为 $O((\log n)^{\xi/4})$。至多 $O((\log n)^{\xi/2})$ 个盒，可累计得 $O(n(\log n)^{-\xi/2})$。这里的 $\xi$ 取首段单盒界的固定节省。该估计涵盖这些 a、c 盒中所有 p、q。

这片上端区域的宽弧也可累计。在 p、q 上二分，若 $AP$ 或 $CQ$ 小于 $nL^{-D}$，全圆 Parseval 给单侧平方能量 $O(AP L^{O(1)})$ 或 $O(CQ L^{O(1)})$。每个产品 $m\ll n$ 至多有常数个大于 U 的素数余因子，故该能量界统一。取足够大的 D 即可对所有小乘积盒求和。若两乘积均在 $[nL^{-D},O(n)]$，且 $C\ge n^{19/48+\zeta}$，第九轮第 6 节的直接 Poisson 仍成立。非共振格频的分离用 $U B/C$ 的幂次余量。共振项以 $CQ|\beta|$ 作衰减尺度，积分相较于 $1/n$ 只多 $L^D$。与另一侧权配对时一次 p 导数只再引入 $AP/(CQ)\ll L^D$。若 $q\mid r$，此处 $r/q\ll L^D$，截断 Möbius 前缀同样有任意对数节省，坏模数和弧宽只引入固定次 L。其余共振项支持 $r\le U$，仍用 Bombieri–Vinogradov。取相应的对数节省，可对 $O(L^4)$ 个平滑箱求和。故按二分 a、c 盒定义的上述上端区域，连同所有合法素数余因子和原来的锐端点，其次弧贡献也为 $o(n)$。

## 4. Burgess 改进非临界中央弧

保留第九轮的 Mellin 转移、主特征平方能量、混合大筛及大公因子乘积转移。以 $T\ge1$ 二分 $n|\beta|$，最下层包含 $n|\beta|\le1$。令 $R\ll\min(B,B L^2/T)$ 为该层名义分母上限，$V=n^{\varepsilon_0}T$ 为 Mellin 截断。每侧写 $W(a,p)=W_A(a/A)W_P(p/P)H(ap/n)$ 并采用第九轮的锐边界恢复。以下的 $u$ 表示该侧合数因子的尺度指数，故 $A\asymp n^u,\ P\asymp n^{1-u}$。另记 $T=n^\tau$，允许固定尺度常数。

设 $g=(a,r)$，$m=r/g=fk$，其中 $f>1$ 为相应本原特征的导子。对 $A_g(\chi,t)$ 的每一段，短 Möbius 展开与诱导特征的互素条件容斥之后，得到模 f 的本原特征、长度尺度 $M$ 上的平滑 $x^{it}$ 扭曲。把这一段分为 $O(1+|t|)$ 段，每段长度 $\asymp M/(1+|t|)$ 上对数相位总变差为 $O(1)$。由三阶 Burgess 与分部求和，整段至多
$$
 O_\varepsilon(n^\varepsilon M^{2/3} f^{1/9} V^{1/3}).
$$
若 $M<V$，用平凡计数也满足此界，且 M 极小又有非零格点时 $M$ 有固定正下界。三阶 Burgess 可用于任意导子。对短因子 d 的求和利用
$$
       \sum_{d\le U}((d,g)/d)^{2/3}\ll U^{1/3}\tau(g).
$$
换元后互素容斥的因子仅再乘约数权，所以
$$
     |A_g(\chi,t)|\ll_\varepsilon
      n^\varepsilon U^{1/3}(A/g)^{2/3} f^{1/9} V^{1/3}.
$$
[Heath-Brown 的任意模数三阶 Burgess 说明](https://arxiv.org/abs/1203.5219)

乘诱导 Gauss 和与正交权后，对每个 $g,f,k$ 的系数至多
$$
 n^\varepsilon U^{2/3}A^{4/3} V^{2/3}\frac{g^{-1/3} f^{2/9}}{k}.
$$
固定 f、k 后仍保留 $gfk\le R$，使用 $f^{2/9}\le(R/(gk))^{2/9}$，再用 $\sum_{g\le G}g^{-5/9}\ll G^{4/9}$。对允许公因子 $g\le G$，或者子区间 $g\in[G/2,G]$，得到本层的非主平方能量
$$
 \ll_\varepsilon n^\varepsilon
       \frac{U^{2/3} A^{4/3} R^{2/9}V^{2/3}}{n}
                    (P+R^2V)P\,G^{4/9}.
$$
这里 p 的模型非主模频误差仍为任意幂次小，因为 $rV/P=o(1)$。主特征平方能量仍由第九轮的 Selberg 积分给任意对数节省。为计算指数，使用 $R\ll B L^2/T$ 以及 $P+R^2V\ll n^{\varepsilon_0}P[1+n^{u-1/3}/T]L^{O(1)}$。

与第九轮在同一 $R,T$ 层的 Poisson 短和界取优。令
$$
 \begin{aligned}
 \lambda_P(u,\tau)&=2u-\frac{11}{24}-(u-\tfrac13-\tau)_+,\\
 \lambda_B(u,\tau)&=\frac32u-\frac{25}{96}-\tau
                       -\frac94(u-\tfrac13-\tau)_+,\\
 \lambda(u,\tau)&=\max\{\lambda_P(u,\tau),\lambda_B(u,\tau)\}.
 \end{aligned}
$$
若 $G=n^x$，两种能量格式分别为 $n^{1+\varepsilon-(\lambda_P-x)}$ 和 $n^{1+\varepsilon-\frac49(\lambda_B-x)}$。两者均需把 $\varepsilon_0$ 取得充分小，以便该参数吸收进任意小幂。只要 $\lambda(\alpha,\tau)+\lambda(\gamma,\tau)>1/3$ 有固定余量，两侧可各自按更优方式套用第九轮双阈值结算。一种统一参数是设余量为 $\Delta>0$，令两侧低阈值 $x_i=\lambda_i-\Delta/4$，高阈值 $z_i=\lambda_i-\Delta/16$。低侧和无限制侧配对节省至少 $\Delta/18$。两侧过低阈值且一侧过高阈值时公因子乘积指数超过 $1/3+11\Delta/16$。其余按公因子二分矩形。底尺度乘积超过 $n^{1/3+\Delta/4}$ 用大公因子乘积界，未超过时，两侧非主能量阈值的总余量至少 $3\Delta/4$，以两侧斜率至少 $4/9$ 兑现。主特征及无限制侧的能量、弧层个数和锐边界按第九轮结算。因此本层有 $o(n)$ 界。

在当前低尺度区，$\lambda(\alpha,0)\ge 11/96$。而
$$
\lambda(\gamma,0)\ge \max\{\gamma-1/8,\ -3\gamma/4+47/96\}\ge19/84 .
$$
两侧之和在 $\tau=0$ 至少为 $229/672=1/3+5/672$。随 $\tau$ 增加，每侧的最大值速度向下至多 1，所以 $\tau\le1/512$ 仍有固定正余量。两个混合项和纯模型直接沿用第九轮第 5 节方法。其混合项只需要各侧 $\lambda_P(u,0)>\max(0,(u-1/3)/2)$，这个条件在上述低尺度内成立，不依赖双侧阈值之和。

## 5. 外翼上的直接格点计数

固定 $b/r,\beta$，其中 $|\beta|\asymp T/n,\ 1\le T,\ Tr\ll BL^2$。展开第 3 带短 Möbius 权的一个 d 项 $c=dj$。沿 j 变量 Poisson 与光滑衰减给
$$
 \left|\sum_j W_C(dj/C)H(djq/n)e(djq(b/r+\beta))\right|
 \ll_N (C/d)L^{O_N(1)}
           (1+(C/d)\|dq(b/r+\beta)\|)^{-N}.
$$
这个估计对盒内 q 一致。令 $s=r/(d,r)$，则 $dq b/r\bmod1$ 随 $q\bmod s$ 枚举完整 $1/s$ 网格。取 $\|dq(b/r+\beta)\|\le2^j d/C$ 的一个二分水平。沿每个剩余类，近整数条件覆盖若干 q 区间，每个长度至多 $O(2^j Q/T)$。在所有剩余类和整数中心之间，区间数量一共至多
$$
 O(1+s(dT/C+2^j d/C)).
$$
理由是一个剩余类和一个整数中心的差给 $1/s$ 网格中的唯一一个点。而 q 盒的漂移长度为 $O(d|\beta|Q)=O(dT/C)$，只在该有效频段外加误差半径。这里对“区间数”先按全部剩余类计数，再在每条区间内控制素数，避免每个剩余类独占一个无条件常数。

每条区间长度用 $2^j Q/T$ 的盒放宽，除以模数 s 后仍有 $Q/(Tr)\gg Q/(B L^2)$ 的固定幂次长度，Brun–Titchmarsh 给其中的素数对数权 $O(2^j Q/(T\varphi(s)))$。原 q 素数都大于 r，非约分类为空。对 j 以 Poisson 衰减求和，有
$$
 |S_{C,d}(b/r+\beta)|\ll L^{O(1)}
       \left(\frac{n(d,r)}{dTr}+\frac n C\right).
$$
求和 d≤U，用 $\sum_{d\le U}(d,r)/d\ll\tau(r)L$。对每个 r 的 $\varphi(r)$ 个分子求平方和，并整合 $\asymp T/n$ 的总 $\beta$ 长度。$r\le R\ll BL^2/T$ 给第三带真实素数的外翼平方能量
$$
          \ll n L^{O(1)}\frac{1+U^2B^2/C^2}{T}.
$$
配对另一侧的全圆 Parseval，得到 $\tau>19/24-2\gamma$ 有固定正余量时的 $o(n)$ 界。这里被估计的是原真实素数乘积，外翼上无需另行分解模型。

## 6. 合并频带及下一道缺口

令 $\tau_*=19/24-2\gamma\ge0$。$\lambda(\alpha,\tau)$ 向下变化至多斜率 1。另一方面，在 $\tau\le\gamma-1/3$ 时，$\lambda_P(\gamma,\tau)$ 与 $\lambda_B(\gamma,\tau)$ 的斜率分别为 1 和 $5/4$。从而两侧阈值之和在 $0\le\tau\le\gamma-1/3$ 单调不减，在其后单调不增。对 $0\le\tau\le\tau_*$ 核对两端即可。

当 $\gamma\ge3/8$，$\tau_*\le\gamma-1/3$，由中央的固定余量即可结算。若 $\gamma<3/8$，则在 $\tau_*$ 用左侧 Burgess 和右侧 Poisson，给
$$
 \lambda(\alpha,\tau_*)+\lambda(\gamma,\tau_*)
 \ge \frac32\alpha+4\gamma-\frac{145}{96}.
$$
因此 $3\alpha/2+4\gamma>59/32$ 有固定余量时，连续性允许 Burgess 与 Poisson 的配对估计稍跨过 $\tau_*$，再由第 5 节结算更外的弧。结合第九轮，剩余近饱和盒需同时检查
$$
 2\alpha+\gamma\le 11/12,\qquad
 3\alpha/2+4\gamma\le 59/32,\qquad
 \gamma\le19/48 .
$$
即使在这些盒中，靠内与最外两段也已处理，尚缺两条判据之间的中等弧内尺度及零余量边界。例如在 $(\alpha,\gamma)=(1/4,1/3)$，三阶 Burgess 给 $\tau<1/96$，外翼给 $\tau>1/8$，这两条特例仍有间隙。想直接合并，需减少 Möbius d 求和的代价、改进含 $\tau$ 的混合特征矩，或用保留两侧公因子相关性的联合分散估计。全圆系数方面，短纤维问题已有单盒的节省，仍需对冻结的整个矩阵格做统一规模求和。

### 细分名义分母后的剩余范围

同时按 $r\asymp R$ 与 $n|\beta|\asymp T$ 二分。若 $RT=B n^{-\sigma}$ 有固定正的 $\sigma$，第 4 节直接给更强的两个阈值
$$
 \begin{aligned}
 \lambda_P(u,\tau,\sigma)&=2u-\frac{11}{24}+\sigma
                              -(u-\tfrac13-\tau-2\sigma)_+,\\
 \lambda_B(u,\tau,\sigma)&=\frac32u-\frac{25}{96}-\tau+\frac{\sigma}{2}
                        -\frac94(u-\tfrac13-\tau-2\sigma)_+ .
 \end{aligned}
$$
在这次结算里，大公因子乘积条件中的 $B$ 也可改为 $RT$。列举 $r\asymp R$ 中 $[g_1,g_2]$ 的倍数时至多 $O(R/[g_1,g_2])$ 个（有项时 $[g_1,g_2]\ll R$），再乘本窗长度 $O(T/n)$。因此上界为 $O_\varepsilon(n^{1+\varepsilon} RT/Y)$，双侧阈值的目标之和相应降到 $1/3-\sigma$。第 5 节外翼条件则改为 $\tau+2\sigma>19/24-2\gamma$，同时保留 $\tau>0$ 以节省其中 $n/T$ 的项。

比如在 $(1/4,1/3)$，全 Poisson 阈值之和为 $1/4+2\sigma$，所以 $\sigma>1/36$ 的分母窗均已有节省。两侧 Burgess 阈值之和为 $17/48-2\tau+\sigma$，所以 $\tau<1/96+\sigma$ 亦可删。外翼删去 $\tau+2\sigma>1/8$。这些判据均需固定正余量，混合选取两种阈值还可继续删减。因而上述最短盒的中段只需继续研究 $RT$ 接近其最大允许尺度的分母窗，不能仅依靠较小分母上的改进。
