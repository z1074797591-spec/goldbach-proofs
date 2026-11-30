# 第二十轮 · 同导子长频预算与跨因子族的倒数相关

沿用 Type-II 第（2，3）格尾段的前十九轮归约。本轮对完整三频式反向完成一列，恢复保留原截断 Möbius 权的二频式。最长中心尺度上，二频平方展开的同导子部分只需 \(O_\varepsilon(n^{5/6+\varepsilon})\) 的线性预算。跨导子部分精确降为秩一核，粗大公因子对和很近的导子对可从能量估计中吸收。原始中心窄区可直接从第十轮逐盒界结算，无需等待任何单个 Heath–Brown 展开项。完整冻结引理仍待证明。[第十六轮二频式](../type2-b23-rounds-11-18/round-16.md#5-剩余本原和的双频公式) · [第十九轮大筛与相关式](round-19.md)

## 1. 恢复保留原截断权的二频式

沿用第十九轮的归一核
\[
 \mathcal K_f^{(j)}(z)=\frac{f^{-(j-1)/2}}{\varphi(f)}
                   \sum_{\chi\bmod f}^{*}\tau_f(\chi)^j\overline{\chi(z)}
\]
及 Fourier 约定 \(\widehat L(h)=f^{-1}\sum_{z\bmod f}L(z)e_f(-hz)\)。对实变量取 \(\widehat H(v)=\int H(x)e(-vx)\,dx\)。若 \(f>1\)、\(B,r\) 是模 \(f\) 的单位，\(H_1\) 为紧支撑光滑权，则
\[
 \sum_{k\in\mathbb Z}\widehat H_1(k/f)\,
           \mathcal K_f^{(3)}(B\bar r kz)
       =\sqrt f\sum_{\substack{y\in\mathbb Z\\(y,f)=1}}
          H_1(y)\,\mathcal K_f^{(2)}(B\overline{r y}\,z).
\tag{1}
\]
当 \(z\) 为非单位时，两侧同为零。对单位 \(z\)，用第十九轮式 (1) 反演 \(k\bmod f\)，再用
\(\sum_k\widehat H_1(k/f)e_f(hk)=f\sum_{y\equiv h\bmod f}H_1(y)\)。只有单位 \(h\) 留下，得出 (1)。这个等式需要完整的一列频率。若三频式已经按乘积切割，应先恢复整列再改写。

第十八轮把 \(w_U(c)\) 开成 \(-\sum_{d\mid c,d\le U}\mu(d)\) 后完成了 \(c/d\) 这一列。式 (1) 恢复该列，再按 \(c=d y\) 合并。可直接使用第十六轮取 \(j=2\) 的公因子分层和容斥，在系数 \(t\) 中保留 \(c\) 及原 \(w_U(c)\)。两种写法在完整层上由 Gauss 变换和 Poisson 联系。以下用二频式自己的导子及公因子层。第十八、十九轮特定的三频或导子掩膜仍在各自表达式中使用。

## 2. 同导子能量及导子族界

设 \(f\in[F,2F)\)、\(f>1\)。固定 Mellin 参数和第十六轮的 \(g,d_i,e_i\) 层。记 \(T'=T/d_0\)，\(V_i=M_i/(d_i e_i)\)，\(V=V_1 V_2\)。其中 \(t'=t/d_0\) 在长度 \(O(T')\) 的区间内。自然中心尺度是 \(F\asymp n^{2/3}\)、\(T,M_1,M_2\asymp n^{1/3}\)，比例允许固定次对数。对原二频核 \(K_f^*\) 有 \(K_f^*=\sqrt f\,\mathcal K_f^{(2)}\)。

写 \(c_i=q_i/m\mid g\)、\(e_i'=e_i/(e_i,c_i)\)、\(\ell=[e_1',e_2']\)。因 \((e_1e_2,f)=1\)，对应模数均满足 \(f\ell\mid m\)。在二频式 (8) 中，\(\varphi(f)/(\varphi(m)f^2)\) 乘 \(\sqrt f\)，再对 \(m\) 使用 \(\sum_{m:f\ell\mid m}|\alpha_{gm}|/\varphi(m)\ll L^{O(1)}/(F\ell)\)，归一预算为 \(n^\varepsilon/(F^{3/2}\ell)\)。这里 \(L=\log n\)。依照第十九轮的部分求和做法，取公共频率端点 \(|k_i|\ll n^\varepsilon F/V_i\)，对它们作两次部分求和。单位频率由核自动限制。把固定前缀内的 \(k_1 k_2\) 合并成 \(z\)，得到 \(|D_z|\ll_\varepsilon n^\varepsilon\)，支撑于 \(|z|\le H\)。对完整自然频带可取 \(H\ll n^{O(\varepsilon)}F^2/V\)。各层的估计化为带总系数
\(n^\varepsilon V/(F^{3/2}\ell)\) 的有限和
\[
 \sum_z D_z\sum_f G_f(z),\qquad
 G_f(z)=\sum_{t'} C_{f,t'}\mathcal K_f^{(2)}(B_f\overline{t'}z).
\tag{2}
\]
\(B_f\) 是单位，归一后 \(|C_{f,t'}|\le1\)，系数仍可依赖 \(f,t'\)，在非单位 \(t'\) 上取零。所有区间的 \(T'\ll F\)。原 \(m\) 和 \(t\) 的符号可保留于 \(C_{f,t'}\)。重标后空区间直接删去。最后对 \(g,d_i,e_i\) 求和，用 \([e_1,e_2]\mid g\ell\) 与平方自由容斥的调和上界，至多再付 \(n^{O(\rho)+\varepsilon}\)。

取固定非负偶光滑函数 \(W\)，在 \([-1,1]\) 上至少为一，支撑于 \([-2,2]\)。对 (2) 用 Cauchy–Schwarz，第二个平方和为
\[
 \mathscr E=\sum_z W(z/H)\left|\sum_f G_f(z)\right|^2.
\tag{3}
\]
第一因子为 \(\|D\|_2\ll_\varepsilon n^\varepsilon\sqrt H\)。由于本原 Gauss 和模长为 \(\sqrt f\)，第十九轮式 (2) 的乘法 Parseval 完全适用于秩二核。具体地，
\[
  f^{-1}\sum_{z\bmod f}|G_f(z)|^2
       \le \sum_{j\bmod f}\left|\sum_{t'\equiv j\bmod f} C_{f,t'}\right|^2
       \ll T'.
\]
按 \(f\) 的周期切开光滑窗口，等导子部分满足
\[
 \mathscr E_{\rm eq}\ll F(H+F)T' .
\tag{4}
\]
将其代回线性预算，用 \(H\ll n^{O(\varepsilon)}F^2/V\)，得
\[
 O\!\left(n^{O(\rho)+\varepsilon}
          \bigl(F\sqrt T+\sqrt{VFT}\bigr)\right)
       =O_\varepsilon(n^{5/6+\varepsilon})
\tag{5}
\]
于最长中心尺度成立。末式用 \(VT\ll nL^{O(1)}\)，并先取足够小的 \(\rho\)。这解决的是二频平方展开里的同导子预算。由于 (3) 还含有符号的跨导子项，(5) 不能单独给出整个线性和的界。

第十九轮的加性大筛也直接适用于秩二核。在导子族 \(\mathcal F_a\subset[F,2F)\) 中每个 \(f\) 都被 \(a\) 整除时，\(\mathscr E\ll (H+F^2/a)|\mathcal F_a|T'\)。代回并用 \(|\mathcal F_a|\ll F/a\)，自然频带的上界变为
\[
 O\!\left(n^{O(\rho)+\varepsilon}
       \left(F\sqrt{T/a}+\frac{F\sqrt{VT}}{a}\right)\right).
\tag{6}
\]
在 \(a\asymp n^{1/3}\) 的单族中为 \(O_\varepsilon(n^{5/6+\varepsilon})\)。若每项可有一个指定中等公共因子，且所有可选因子组成的集合大小至多 \(n^{1/6-\delta}\)，则对该集合分族累计给 \(O_\delta(n^{1-\delta/2})\)。这一界依赖二频表达式中的族或项掩膜。第十九轮的 \(13/96\) 阈值针对三频表达式。

## 3. 跨导子能量中可直接吸收的配对

写 \(E_{f,g}=\sum_z W(z/H)G_f(z)\overline{G_g(z)}\)。因 \(W\ge0\)，由 (4) 中逐导子的周期估计，有 \(|E_{f,g}|\ll(H+F)T'\)。因此所有 \(|f-g|\le \Delta\) 的配对总贡献满足
\[
 \left|\sum_{|f-g|\le\Delta} E_{f,g}\right|
    \ll F(1+\Delta)(H+F)T'.
\]
经 (2) 的归一后，贡献的平方根预算为 (5) 乘 \(O(\sqrt{1+\Delta})\)。在最长尺度取 \(\Delta\le n^{1/3-\delta}\) 即可吸收。相同证明适用于每个导子最多有 \(O(1+\Delta)\) 个伙伴的任意配对掩膜。

对大公因子，令 \(\lambda_d=\sum_{k\mid d,\,k\ge D_0}\mu(d/k)\)。精确反演给 \(\sum_{d\mid(f,g)}\lambda_d=1_{(f,g)\ge D_0}\)，且 \(\lambda_d=0\) 当 \(d<D_0\)。令 \(\mathscr E_d\) 为 (3) 限于 \(d\mid f\) 的完整能量。再用加性大筛，得到保留符号的结算
\[
 \begin{aligned}
 \left|\sum_{(f,g)\ge D_0}E_{f,g}\right|
 &\le\sum_{d\ge D_0}|\lambda_d|\mathscr E_d\\
 &\ll_\varepsilon n^\varepsilon
                 \left(F H T'+\frac{F^3 T'}{D_0}\right).
 \end{aligned}
\tag{7}
\]
这里 \(|\lambda_d|\le\tau(d)\)，\(\mathscr E_d\ll(H+F^2/d)(F/d)T'\)，且 \(d\le2F\)。还原成线性预算，得 \(n^{O(\rho)+\varepsilon}(F\sqrt T+F\sqrt{VT/D_0})\)。在最长尺度，\(D_0\ge n^{1/3+\delta}\) 有固定幂次节省。给定一个约 \(n^{1/3}\) 的公共因子与对全部这类公共因子同时求和是两个不同的预算。后者处在 (7) 的线性边界，仍须保留符号。以上掩膜都用于平方展开。

## 4. 跨因子族的秩一相关及换模

令 \(J=[f,g]\)，\(u,v\) 分别为模 \(f,g\) 的单位，取
\[
 \mathcal C^{(2)}_{f,g}(h;u,v)=\sum_{z\bmod J}
     \mathcal K_f^{(2)}(uz)
           \overline{\mathcal K_g^{(2)}(vz)}\,e_J(-hz).
\]
若 \(f\ne g\)，则 \(\mathcal C^{(2)}_{f,g}(0;u,v)=0\)，由两支加性 Fourier 谱各自只取约分分数得到。若 \((f,g)=1\)，取 \(A\equiv g^2u\bmod f,\ A\equiv f^2v\bmod g\)。对单位 \(h\bmod J\)，有
\[
 \mathcal C^{(2)}_{f,g}(h;u,v)
        =\sqrt J\,\mathcal K_J^{(1)}(A\bar h).
\tag{8}
\]
非单位 \(h\) 上为零。证明与第十九轮式 (7) 同法，每边降为秩一。利用 \(\overline{\mathcal K_g^{(1)}(x)}=\mathcal K_g^{(1)}(-x)\) 消掉第二个局部负号，再用秩一 CRT 伸缩得到 \(g^2u,f^2v\) 的参数。

若 \(f=ab,\ g=ac\)，且 \(a,b,c>1\) 两两互素，则
\[
\begin{split}
 \mathcal C^{(2)}_{ab,ac}(h;u,v)={}&\sqrt{bc}\,
       \mathcal K_b^{(1)}(uc\bar a\bar h)
       \mathcal K_c^{(1)}(vb\bar a\bar h)\\
 &\cdot\mathcal C^{(2)}_{a,a}
                     (h\overline{bc};u\bar b^{\,2},v\bar c^{\,2}).
\end{split}
\tag{9}
\]
式 (9) 适用于 \((h,bc)=1\)，否则为零。推导是先作两次秩二 CRT，再对 \(b,c\) 分支使用加性 Fourier 变换。公共因子 \(a\) 内保留整个秩二相关，\(h\) 可以与 \(a\) 不互素。

令 \(J_1\) 是 \(J\) 中恰以一次幂出现的素数之积。对单位 \(x\) 有
\[
 \mathcal K_J^{(1)}(x)
      =\sum_{d\mid J_1}\frac{1}{\varphi(d)}e_{J/d}(x\bar d).
\tag{10}
\]
模数为一时令相应指数为一。对素数 \(p\)，\(\mathcal K_p^{(1)}(x)=e_p(x)+1/(p-1)\)，因为删去主特征移除的 Gauss 和为 \(-1\)。对 \(p^k,\ k\ge2\)，非本原 Gauss 和由最后一层提升消去，完整加法核为 \(e_{p^k}(x)\)。按 CRT 相乘就得 (10)。

还可以在进入跨导子平方展开之前，删去一族导子上的整个本原投影修正。由 (1) 所用的加性变换，\(\widehat G_f(h)\) 在单位 \(h\) 上等于 \(f^{-1/2}\sum_r C_{f,r}\mathcal K_f^{(1)}(B_f\overline{rh})\)。把 (10) 应用于这个单导子的秩一核。对 \(d>1\)、\(d\mid f_1\)，记 \(m_0=f/d\)，该修正的加性系数为
\[
 a_{f,d,h}=\frac1{\sqrt f\,\varphi(d)}
                      \sum_r C_{f,r}e_{m_0}(B_f\bar d\,\overline{rh}).
\]
只在 \((h,f)=1\) 时取这一式。将 \(h\) 降到模 \(m_0\)，每个单位类至多有 \(d\) 个提升。对 \(\bar h\bmod m_0\) 用加性 Parseval，再对 \(r\bmod m_0\) 用区间占用数，得到
\[
  \sum_{h\bmod f}|a_{f,d,h}|^2
     \ll \frac{T'}{\varphi(d)^2}\left(1+\frac{T'd}{f}\right).
\]
这里 \(r\) 只取单位，求和到模一时也成立。若 \(f_1\) 的每个素因子都至少为 \(P_0\)，对整个 \(d>1\) 修正用三角不等式，开方后的平方预算比完整的 \(O(\sqrt{T'})\) 再乘
\[
 n^\varepsilon\left(P_0^{-1}+\sqrt{\frac{T'}{FP_0}}\right).
\]
修正的频率支撑仍是 \(h/f\) 的约分分数，因此对所有导子一起应用二频加性大筛。其原线性贡献至多是 (6) 取 \(a=1\) 的预算乘上这一因子。在最长尺度上，取 \(P_0\ge n^{1/6+\delta}\)，\(0<\delta<1/6\)，可得 \(O_\delta(n^{1-\delta/2})\)。特别对于两个素因子均约 \(n^{1/3}\) 的导子，全部投影修正为 \(O_\varepsilon(n^{5/6+\varepsilon})\)。该估计在不同导子之间合计，仍可带原短系数的符号。

将 \(W(z/H)\) 作 Poisson 完成时，\(E_{f,g}\) 中的局部系数成为 \((H/J)\widehat W(Hh/J)\mathcal C^{(2)}_{f,g}(h;u,v)\)，其中 \(u=B_f\bar r,\ v=B_g\bar r'\)。中心 \(H\asymp F\asymp n^{2/3}\) 的代表性单位层中，互素对的非零 \(h\) 自然长至 \(n^{2/3}\)。共享 \(a\asymp n^{1/3}\) 的导子对则长至 \(n^{1/3}\)。这些长度指 \(e_i,d_i\) 等约分因子为常数或固定次对数时的主尺度。

在 \(B_f=B_g=n\) 的单位层，且 \(h>0\) 时，(8)、(10) 中 \(d=1\) 的相位是
\[
 e_f(n g\overline{rh})\,e_g(n f\overline{r'h})
 = e_{rh}(-n g\bar f)\,e_{r'h}(-n f\bar g)\,
      e\left(\frac{n g}{f r h}+\frac{n f}{g r'h}\right).
\tag{11}
\]
两次用倒数换模即可，分别只需 \((f,rh)=(g,r'h)=1\)。在另有 \((fg,rr'h)=1\) 的子层，置 \(Q=h[r,r']\) 和 \(x=g\bar f\bmod Q\)，右边前两个指数合为
\(e_Q(-n Q x/(rh)-n Q\bar x/(r'h))\)，其中两个分式系数都是整数。典型互素 \(r,r'\asymp n^{1/3}\) 和 \(h\asymp n^{2/3}\) 给 \(Q\asymp n^{4/3}\)，两个原导子都长约 \(\sqrt Q\)。例如在平方自由 \(Q\) 且 \((n,Q)=1\) 的子层，两个整数相位参数在每个素数处至少有一个为单位。固定 \(h,r,r'\) 后，仅对这个比值核作乘法特征对角化，Weil 与 CRT 给算子预算 \(Q^{1/2+\varepsilon}\) 乘两列系数的 \(\ell^2\) 范数。由于两列原导子都长约 \(\sqrt Q\)，这个预算仍处在临界尺度。这个计算把所缺的跨因子平均具体化为双倒数相位。直接套用只含一个模倒数的双线性分数估计尚未匹配。[Pascadi，Kloosterman fractions，定理 4.7 与推论 4.8](https://arxiv.org/html/2611.34917v1) · [Blomer–Pascadi，任意模数双线性 Kloosterman 估计](https://arxiv.org/abs/2607.24311)

## 5. 原始中心窄区的直接闭合

第十轮给原始 \(a,c\) 的每个二分盒统一估计 \(O(n L^{-\xi})\)，其中 \(\xi>0\) 是固定常数。该估计为绝对权上界，允许交原锐带及进一步筛去盒中项，所以同样适用于任何被 \(O(L^\kappa)\) 个二分盒覆盖的原始 \(a,c\) 区域，结果是 \(O(nL^{\kappa-\xi})\)。

特别取 \(Y=L^{\xi/3}\)，考虑
\[
 \log(n^{1/3}/a)+\log(c/n^{1/3})\le Y,
 \qquad
 \lfloor n^{1/4}\rfloor<a\le\lfloor n^{1/3}\rfloor<c\le\lfloor n^{2/3}\rfloor .
\tag{12}
\]
这里 \(a\le n^{1/3}\)、\(c>n^{1/3}\)，两项对数均非负。每侧至多 \(O(1+Y)\) 个二分盒。因此 (12) 的原始全圆真素数系数为 \(O(nL^{-\xi/3})\)。这覆盖第十七至十九轮反复使用的原始 \(a,c\) 都在 \(n^{1/3}\) 固定次对数邻域的中心区域。展开后指定的单个光滑盒、单个导子层不由这个绝对上界控制。可在作 Heath–Brown 展开之前，从原始固定系数删掉整个 (12) 区域，继而结合第十二轮的全宽弧归约。后续估计原命题时，应先在 (12) 外的原始盒寻找仍需结算的长导子。另一条可继承的是第十四轮保留四列真实算术权的平方根归约。[第十轮逐盒界](https://github.com/z1074797591-spec/goldbach-proofs/blob/86ca1063065d4122372da5da35a94171e2337698/research/notes/type2-short-fibres-and-noncritical-arcs.md#3-从有限-crt-模型回到真实短纤维) · [第十二轮全圆归约](../type2-b23-rounds-11-18/round-12.md) · [第十四轮平方根归约](../type2-b23-rounds-11-18/round-14.md)

再与第十三轮已处理的长第三带合并。固定 \(0<\delta_1<5/48\)，记 \(\mathcal C_{23}^{\rm res}(n)\) 为原全圆真素数系数只保留以下条件的部分。
\[
   \log(c/a)>L^{\xi/3},\qquad c<n^{9/16+\delta_1}.
\tag{13}
\]
于是 \(\mathcal C_{23}(n)=\mathcal C_{23}^{\rm res}(n)+O_{\delta_1}(nL^{-\xi/3})\)。在 (13) 中恒有 \(ac\le n^{43/48+\delta_1}\)，固定 \(a,c\) 后的双素数纤维可用第九轮的长参数上界。跨盒累加仍需利用原 \(w_U(a)w_U(c)\) 的符号。结合第十二轮宽弧归约，整个冻结题与证明 \(\mathcal C_{23}^{\rm res}(n)=o(n)\) 等价。可在 (13) 的原始盒上重新标定长导子尺度，也可沿第十四轮保留四列真实算术权的平方根归约继续。[第九轮长参数筛](https://github.com/z1074797591-spec/goldbach-proofs/blob/774f5dbb8d5b059cbf109ad6978604a85936ef00/research/notes/type2-full-wide-arcs.md#9-用-möbius-支撑稀疏性控制全圆固定系数) · [第十三轮长第三带](../type2-b23-rounds-11-18/round-13.md)

## 6. 校验与公开审核

有限恒等式通过分圆多项式商环内的整数运算复核。共核对 2,563 个秩二 Fourier 恒等式、1,428 个互素导子相关式、1,820 个共享因子相关式、3,043 个秩一核投影及共 16,121 个公因子阈值反演与倒数换模实例。渐近估计及原始窄区的预算为书面证明。

11 月 15 日更新的 Kloosterman 符号变化论文给出至多四个素因子的平方自由模数中，固定参数 \(\mathrm{Kl}(1;q)\) 的两种符号均有 \(X/\log X\) 量级的下界，所用权是该文的 Selberg 筛权。式 (11) 的分子、短变量及算术权随导子对变化，需另外证明相应有符号平均。[符号变化论文，定理 1.1 与第 3 节](https://arxiv.org/html/2609.24255v2)

社区 #6932 新增有限偶数覆盖、殆素数及孪生素数方向的待证任务。2026-11-30 22:40（北京时间）回读 #6618、#6635、#6644、#6650、#6653、#6658、#6661、#6741、#6748、#6762、#6873，十一项均开放、零评论，均未标记答复。冻结题、父格和实部均未证，冻结题与父格均未解决。第十九轮及本轮书面工作保存在本地。[社区 #6932](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/6932) · [研究台冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [研究台父格](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3) · [集中审核 #6873](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6873)
