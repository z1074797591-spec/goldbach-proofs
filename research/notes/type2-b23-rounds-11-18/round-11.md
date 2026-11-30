# 第十一轮 · 积分目标相位，降低公因子阈值

对同一个固定目标 \(n\)，第十轮按名义分母 \(r\asymp R\) 与弧内尺度 \(n|\beta|\asymp T\) 分层时，大公因子乘积 \(g_1g_2>Y\) 的宽弧贡献为 \(O_\varepsilon(n^{1+\varepsilon}RT/Y)\)。先完成弧内积分可将其降为 **\(O_\varepsilon(n^{1+\varepsilon}R/Y)\)**。结合既有平方能量，任意模数下的剩余近饱和盒缩到
\[
 \frac32\alpha+2\gamma\le\frac{101}{96},
 \qquad \alpha\ge\frac14,\quad \gamma\ge\frac13.
\]
在这片盒内，名义分母中指数至少为三的完整素幂之积若不超过 \(n^{1/816}\)，六阶 Burgess 给出该类分母全部宽弧贡献的 \(o(n)\) 界。对其余分母结合立方因子和两侧的平方因子计数，还可将整盒覆盖的斜线微调至 \(3\alpha/2+2\gamma>101/96-1/20400\)，需留固定正余量。全文沿用冻结的目标相位、宽弧分母和真实 Möbius 权。[第九轮混合大筛](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6748) · [第十轮分母分层](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6762)

## 1. 带符号的弧内积分

记 \(B=\lfloor n^{1/3}\rfloor\)、\(U=\lfloor n^{1/16}\rfloor\)，弧中心为约分 \(b/r\)，半径 \(w/r\)，其中 \(nw\ll B(\log n)^2\)。盒内 \(a\asymp A=n^\alpha,\ c\asymp C=n^\gamma,\ p\asymp P,\ q\asymp Q\)，\(AP,CQ\asymp n\)。在本轮涉及的低尺度区，\(P,Q\gg n^{29/48}\)（允许尺度常数），因而 \(Q/(TR)\) 有固定正幂下界。以下可用素数真权、约分模型或二者之差，权都与 \(\beta,b\) 无关，模长至多 \((\log n)^{O(1)}\)。乘积截断及任意固定盒权可以直接包含在求和里。

固定 \(r\)，该层的 \(\beta\) 窗由二分带与原弧半径相交，含至多两个区间。\(T=1\) 的最内层可含零。冻结宽弧在充分大的 \(n\) 时不交，因为异中心间距至少 \(1/(rr')\)，而 \(w(r+r')=o(1)\)。圆的零点用 \(r=1\) 的同一窗口处理。若 \(m=ap+cq-n\)，先对约分分子求和并积分，因子恰为
\[
  c_r(m)K_r(m),\qquad K_r(m)=\int_{I_r} e(\beta m)\,d\beta,
  \qquad |K_r(m)|\ll\min(T/n,1/|m|).
\]
在 \(m=0\) 时取 \(T/n\)。公因子选择只依赖 \((r,g_1,g_2)\)，其中 \(g_1=(a,r),g_2=(c,r)\)，因此不会改变此核。若 \(|m|\le M\) 且 \(M\ge n/T\)，可在展开 \(c_r(m)=\sum_{t\mid(r,m)}t\mu(r/t)\) 后同时利用这个不等式和 \(t\mid m\)。

令 \(\ell=(c,t)\)、\(v=(a,c,t)\)、\(h=(g_1,g_2)\)。若 \(v\nmid n\)，纤维为空。否则 p 至多落在一个模 \(\ell/v\) 的剩余类，给定 p 后 q 至多落在一个模 \(t/\ell\) 的剩余类。另有 \(|ap+cq-n|\le M\)，所以 q 落在长度 \(O(M/C)\) 的区间。这里 \(P\gg R\)，而
\[
 \frac{M}{C(t/\ell)}\gg \frac{Q}{TR}\gg n^{\kappa}
\]
对某个固定 \(\kappa>0\) 成立。直接按整数计数就可吸收每条进程的端点误差。两变量的绝对权和至多 \(n^\varepsilon PQ(M/n)v/t\)。乘系数 \(t\)，再乘核上界 \(O(1/M)\)，得到 \(O_\varepsilon(n^\varepsilon PQ(h,n)/n)\)。此处在 \(|m|\le n/T\) 用 \(M=n/T\)，其余取二分壳，用该壳的上端计数与下端估计核。由于 \(|m|\ll n\)，壳数只有对数级。

对 \(a,c\) 的计数至多 \(O(A/g_1),O(C/g_2)\)。丢掉对数和 \(\tau(r)\) 后，一个 \((r,g_1,g_2)\) 的预算为 \(O_\varepsilon(n^{1+\varepsilon}(h,n)/(g_1g_2))\)。对 \([g_1,g_2]\mid r\) 数 \([R,2R)\) 内的倍数。有项时 \([g_1,g_2]\le 2R\)，故至多 \(O(R/[g_1,g_2])\) 个。于是 \(g_1g_2>Y\) 的绝对预算至多
\[
  n^{1+\varepsilon} R
  \sum_{h\le 2R}\frac{(h,n)}{h^3}
     \sum_{xy>Y/h^2}\frac{1}{x^2y^2}
  \ll_\varepsilon n^{1+arepsilon} R/Y.
\]
最后一步沿用第八轮。对 \(h\le\sqrt Y\) 用内和 \(O((h^2/Y)\log(2Y))\)，对 \(h>\sqrt Y\) 用常数，并展开 \((h,n)=\sum_{d\mid(h,n)}\varphi(d)\)。同一估计允许任意额外的 r 子集，也适用于双误差。省下的 \(T\) 来自保留目标相位后 q 窗从 \(Q\) 缩到 \(O(Q/T)\)，较远的壳由核衰减支付。[第八轮公因子和](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6741)

## 2. 新分母目标与任意模数的盒覆盖

记 \(T=n^\tau\)、\(RT\asymp Bn^{-\sigma}\)，所有固定次对数留给任意小幂预算。因原弧上限，取 \(\sigma\ge0\) 讨论指数即可。第十轮的 Poisson 阈值 \(\lambda_P\) 和三阶 Burgess 阈值 \(\lambda_3\) 保持原式：
\[
\begin{aligned}
 \lambda_P(u)&=2u-11/24+\sigma-(u-1/3-\tau-2\sigma)_+,\\
 \lambda_3(u)&=3u/2-25/96-\tau+\sigma/2
                    -(9/4)(u-1/3-\tau-2\sigma)_+.
\end{aligned}
\]
单侧非主特征在 \(g\le n^x\) 的平方能量为 \(O_\varepsilon(n^{1+\varepsilon-a(\lambda-x)})\)，其中 Poisson 的 \(a=1\)，三阶 Burgess 的 \(a=4/9\)。取每侧较优阈值。如果
\[
 \lambda(\alpha)+\lambda(\gamma)>1/3-\tau-\sigma
\]
有固定余量 \(\Delta>0\)，在每侧取 \(x_i=\lambda_i-\Delta/4\)。至少一侧低于自己的阈值时，用受限平方能量配另一侧完整误差能量 \(O(n(\log n)^{O(1)})\)，两侧都低的交集扣一次。主特征仍有任意对数节省。两侧都高时，\(g_1g_2>Rn^{\Delta/2}\)（至多差固定次对数），用第 1 节。模型和混合项用第九、十轮的独立估计。该结算对固定 r 子集也成立。\(AP,CQ\) 若较 \(n\) 小固定次对数，在 Mellin 转移中分别以 \(ap/(AP)\)、\(cq/(CQ)\) 作紧支撑归一。Plancherel 因子 \(1/(AP),1/(CQ)\) 与原式只差对数，\(Q/(RT)\) 仍保有幂次余量。锐端点按第九轮 Parseval 边界预算恢复。

现在只需在 \(\sigma=0\) 核对，因为 \(\sigma\) 增大抬高阈值并降低目标。当 \(0\le\tau\le\gamma-1/3\) 时，右侧较优阈值斜率至少 1，左侧下降至多斜率 1。第十轮的中央端余量 \(5/672\) 因此一直保留。当 \(\tau\ge\gamma-1/3\) 时，取左三阶 Burgess、右 Poisson，两阈值之和减去新目标恰为
\[
 3\alpha/2+2\gamma-101/96.
\]
于是超过该直线且有固定正余量的盒，任意模数上的全宽弧均为 \(o(n)\)。在低尺度区配合第九、十轮全圆固定系数界，原冻结次弧也逐盒为 \(o(n)\)。与既有长第三带估计合用，\(\gamma>65/192\) 或 \(\alpha>37/144\) 且有固定正余量时，低尺度缺口都被覆盖。在最小盒 \((1/4,1/3)\)，三阶、Poisson 及两者混配分别可剔除
\[
 \tau<1/48+2\sigma,\qquad \tau+3\sigma>1/12,
 \qquad \sigma>1/240,
\]
三条判据均按固定正余量使用。

## 3. 名义分母的高次素幂部分较小时

记 \(F_3(s)=\prod_{\ell^e\parallel s,\ e\ge3}\ell^e\)。若 \(F_3(r)\le n^\nu\)，则任意导子 \(f\mid r\) 也满足 \(F_3(f)\le n^\nu\)。令 \(j\ge 3\) 为固定 Burgess 阶数，\(b_j=(j+1)/(4j^2)\)。分解 \(f=f_0f_1\)，\(f_1=F_3(f)\)，\(f_0\) 立方自由。把本原特征分成两个互素模数上的因子，按模 \(f_1\) 的剩余类分组。每条有长度 \(H/f_1\) 的平移区间，对 \(f_0\) 使用 Burgess，得未扭曲短和界 \(O_\varepsilon(n^\varepsilon H^{1-1/j}f^{b_j}f_1^{1/j-b_j})\)。\(H<f_1\) 时用平凡界，\(H>f\) 时先扣完整周期。\(f_0=1\) 时同样由此两种情况及 \(H=f_1=f\) 的完全和处理。按对数相位分段，每段用分部求和，再对 \(d\le U\) 展开短 Möbius 和。因为 \(\sum_{d\le U}((d,g)/d)^{1-1/j}\ll_j U^{1/j}\tau(g)\)，最终得到
\[
 |A_g(\chi,t)|\ll_\varepsilon n^\varepsilon U^{1/j}(A/g)^{1-1/j}
                              f^{b_j}V^{1/j} n^{\nu(1/j-b_j)}.
\]
此处 \(V=n^{\eta_0}T\)，其中 \(\eta_0>0\) 依最终的 \(\varepsilon\) 预算取得足够小。取 \(s_j=2/j-2b_j=(3j-1)/(2j^2)>0\)。诱导 Gauss 和及正交给权 \(\ll n^\varepsilon g/k\)，保留 \(gfk\le2R\) 后对 g 求和，得到 \(\sum_{g\le G}g^{-1+s_j}\ll_j G^{s_j}\)，而 \(\sum k^{-1-2b_j}\) 收敛。与既有混合大筛合并，能量至多
\[
 n^\varepsilon\frac{U^{2/j}A^{2-2/j} R^{2b_j}V^{2/j}}n
          (P+R^2V)P\,G^{s_j} n^{\nu s_j}.
\]
换成阈值格式即 \(O_\varepsilon(n^{1+\varepsilon+s_j(x-\lambda_j+\nu)})\)，其中
\[
 \lambda_j(u)=
 \frac{4j(u-1/16)-(j+1)/3+(j+1)\sigma}{3j-1}
 -\tau-\frac{(u-1/3-\tau-2\sigma)_+}{s_j}.
\]
取 \(j=6\)、\(\nu=1/816\)。在 \(\tau\ge\gamma-1/3\) 且 \(\sigma=0\) 时，左侧 \(\lambda_6(\alpha)-\nu\) 配右侧 \(\lambda_P(\gamma)\)。最小值在 \(\alpha=1/4,\gamma=1/3\) 取得，两阈值之和减去新目标为 \(13/102+5/24-1/3-\nu=1/816\)。靠内部分仍用三阶 Burgess 和 Poisson，按第 2 节结算。因此 \(F_3(r)\le n^{1/816}\) 的分母可从这片近饱和盒的宽弧余项中剔除，包含所有立方自由的 r。高阶 Burgess 的模数限制只在这一步使用。[Heath-Brown，Burgess 估计及互素模数分解](https://ora.ox.ac.uk/objects/uuid%3Ab63b8b4f-ad21-4de4-a86b-c82fdfc87997/files/m23439806c997d19e6ad333ac00b75a12) · [Martin 等，立方自由模数](https://arxiv.org/abs/2511.17778)

## 4. 立方因子大时的分母计数与两侧能量

令 \(d(r)=\prod_{\ell^e\parallel r}\ell^{\lfloor e/3\rfloor}\)，则 \(d(r)^3\mid r\) 且 \(F_3(r)\le d(r)^5\)。若 \(F_3(r)>n^\nu\)，则 \(d(r)>Z=n^{\nu/5}\)。这些 r 在 \([R,2R)\) 中至多 \(O(R/Z^2)\) 个，由 \(\sum_{d>Z}R/d^3\) 得到。用 \(u(s)=\prod_{\ell^e\parallel s}\ell^{\lfloor e/2\rfloor}\) 表示 s 的最大平方因子开方，取 \(J=Z^{1/5}=n^\theta\)，\(\theta=\nu/25\)。

**两侧 \(u(g_i)\le J\)。** 令 \(D=[g_1,g_2]\)，则 \(u(D)=[u(g_1),u(g_2)]\le J^2\)。逐素数比较指数得 \((D,d^3)\le\operatorname{rad}(d)u(D)^2\le dJ^4\)。所以 \([D,d^3]\ge Dd^2/J^4\)。对每个可行 d 再数 \(r\asymp R\) 的倍数，合计至多
\[
 \sum_{d>Z} O(RJ^4/(Dd^2))=O(R/(DJ)).
\]
代入第 1 节，大公因子积 \(g_1g_2>Y\) 的贡献上界多一个 \(1/J\)。

**一侧 \(u(g)>J\)。** 该侧 \(g\le G\) 的个数为 \(O(G/J)\)，按 \(v>J\)、\(v^2\mid g\) 求和即可。三阶 Burgess 的系数求和用二分层得到 \(\sum_{g\le G,\,u(g)>J}g^{-5/9}\ll G^{4/9}/J\)，Poisson 的公因子基数同样省 \(J\)。因此若一个方法的能量为 \(O_\varepsilon(n^{1+\varepsilon+a(x-\lambda)})\)，在 \(u(g)>J\) 上可把 \(\lambda\) 提高 \(\theta/a\)，其中 \(a=1\) 或 \(4/9\)。

现在只需 \(\lambda(\alpha)+\lambda(\gamma)>1/3-\tau-\sigma-\theta\) 有固定余量。每侧定义低公因子集合，将 \(u(g)\le J\) 和 \(u(g)>J\) 分别按 \(x=\lambda-\rho\) 和 \(x=\lambda+\theta/a-\rho\) 截断，\(\rho>0\) 小于余量的四分之一。至少一侧在自己的低集合内时，用该侧能量与另一完整侧配对，扣除两边都低的交集。剩余若两侧 \(u(g_i)\le J\)，则 \(g_1g_2>R n^{-\theta}\) 有固定幂次余量，由改进的 \(R/(JY)\) 界处理。否则有一侧阈值至少提高 \(\theta\)，于是 \(g_1g_2>R\) 有固定幂次余量，使用第 1 节。名义分母仍为同一个 r，各筛选可在积分前固定。与第 3 节取 \(\nu=1/816\) 合并，任意名义分母下的盒覆盖再扩大 \(\theta=1/20400\)。

## 5. 接续位置

- 宽弧还需估计 \(3\alpha/2+2\gamma\le101/96-\theta\) 的剩余低尺度盒、零余量边界，以及其中落入中频且 \(F_3(r)>n^{1/816}\) 的分母。最小盒只需继续检查 \(\sigma\le1/240-2\theta/5\) 及 \(1/48+2\sigma+\theta\le\tau\le1/12-3\sigma-\theta\) 的重叠区与边界。可继续研究高次素幂在 \([g_1,g_2]\) 内占比大的部分，并保留第八轮 Ramanujan 核依赖于 \(n\) 的零值条件。只有宽弧覆盖完整的盒才与全圆系数配对得出该盒的冻结次弧界。
- 全圆固定系数仍沿用逐盒和上端带界。对全带求和需要有符号结算或加强统一界，单盒的对数节省还未支付全部二分盒数。
- 本轮给出书面解析证明。另用精确整数及有理数复核了 14,400 组同余纤维、17,632 组阈值与 51,200 组因子重叠实例。此前审核地址在累计总览内继续沿用。[十轮累计数学成果总览](README.md#有限和形式化)
