# 第十九轮 · 双因子导子的加性大筛与长频相关

冻结任务为 Type-II 第（2，3）格尾段 \(\texttt{L-goldbach-cut-0b24030c66e5ac8d8507eca1}\)。沿用第十六至十八轮的中心三光滑列展开。本轮对不同本原导子直接做加性大筛。在最长中心尺度 \(F\asymp n^{2/3}\)、右短系数盒 \(T\le n^{1/16}(\log n)^{O(1)}\) 中，跨全部导子的上界由第十八轮式 (6) 的 \(n^{59/48+\varepsilon}\) 降为 \(n^{7/6+\varepsilon}\)。给定一个约 \(n^{1/3}\) 的公共因子后，相应整层降到 \(n^{83/96+\varepsilon}\)。冻结引理仍缺中心盒跨不同中等因子的有符号估计，其他尚未覆盖的盒也继承原范围。[第十六轮导子投影](../type2-b23-rounds-11-18/round-16.md) · [第十七轮双因子分解](../type2-b23-rounds-11-18/round-17.md#7-大导子反向约束与余项) · [第十八轮三频基准](../type2-b23-rounds-11-18/round-18.md#4-回代到中心盒的本原导子)

## 1. 本原核的加性 Fourier 支撑

写 \(e_f(x)=\exp(2\pi i x/f)\)。令 \(f>1\)，\(\tau_f(\chi)=\sum_x\chi(x)e_f(x)\)，并定义
\[
\mathcal K^{(j)}_f(z)=\frac{f^{-(j-1)/2}}{\varphi(f)}
                  \sum_{\chi\bmod f}^{*}\tau_f(\chi)^j\,\overline{\chi(z)} .
\]
特征在非单位上取零。\(\mathcal K^{(3)}_f\) 为第十八轮的归一核。取加性 Fourier 变换 \(\widehat{G}(h)=f^{-1}\sum_{z\bmod f}G(z)e_f(-hz)\)。对任意单位 \(u\bmod f\)，有
\[
 \widehat{\bigl(\mathcal K^{(j)}_f(u\,\cdot)\bigr)}(h)=
 \begin{cases}
    f^{-1/2}\mathcal K^{(j-1)}_f(u\bar h), & (h,f)=1,\\
    0, & (h,f)>1
 \end{cases}
 \qquad(j\ge2).
\tag{1}
\]
本原特征的 Gauss 变换给 \(\sum_z\overline{\chi(z)}e_f(-hz)=\chi(-h)\tau_f(\bar\chi)\)，其中 \(\chi(-h)=0\) 包含全部非单位频率。单位频率上用 \(\tau_f(\chi)\tau_f(\bar\chi)=\chi(-1)f\)。乘 \(\overline{\chi(u)}\) 后，剩余因子为 \(\overline{\chi(u\bar h)}\)。代入定义便得 (1)。因此每个导子只给自己的约分分数 \(h/f\)，素数幂与混合模数也满足这条支撑结论。

设 \(r\) 落在长度 \(O(T')\) 的整区间内，\(C_{f,r}=0\) 当 \((r,f)>1\)。允许它随 \(f,r\) 共同变化。取任意单位 \(B_f\bmod f\)，置
\[
G_f(z)=\sum_r C_{f,r}\mathcal K^{(3)}_f(B_f\bar r z).
\]
由乘法特征正交及 \(|\tau_f(\chi)|=\sqrt f\)，
\[
 \frac1f\sum_{z\bmod f}|G_f(z)|^2
  =\frac1{\varphi(f)}\sum_{\chi\bmod f}^{*}
             \left|\sum_r C_{f,r}\chi(r)\right|^2
  \le\sum_{j\in(\mathbb Z/f)^\times}
             \left|\sum_{r\equiv j\bmod f} C_{f,r}\right|^2 .
\tag{2}
\]
特别地，若 \(T'\ll F\)、\(f\in[F,2F)\)、\(|C_{f,r}|\le1\)，则 (2) 为 \(O(T')\)。右短系数的平方预算由区间上的单位剩余类占用数控制。

## 2. 在含公共因子的导子族上做加性大筛

设 \(\mathcal F_a\subset [F,2F)\) 中每个导子都被 \(a\) 整除。若 \(h/f\)、\(h'/f'\) 是不同的约分分数，二者模一的距离至少为 \(1/[f,f']\ge a/(4F^2)\)。把 (1) 展开的全部频率置于同一个对偶加性大筛。对任意支撑于 \(|z|\le H\) 的系数 \(D_z\)，由加性及乘法两次 Parseval，得到
\[
 \left|\sum_z D_z\sum_{f\in\mathcal F_a}G_f(z)\right|
 \ll \|D\|_2\sqrt{(H+F^2/a)\,|\mathcal F_a|\,T'}
 \qquad (1\le T'\ll F).
\tag{3}
\]
具体地，对偶大筛控制 \(\sum_{|z|\le H}|\sum_{f,h}\widehat G_f(h)e_f(hz)|^2\)。系数平方和为 \(\sum_f f^{-1}\sum_{z\bmod f}|G_f(z)|^2\)，可直接用 (2)。最后在 \(z\) 上用 Cauchy–Schwarz。公共因子任意，允许 \(a=1\)。若 \(\mathcal F_a\) 空，则该和为零。[Montgomery–Vaughan，The large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf)

## 3. 回代中心三列展开

沿用第十八轮的 \(g=(s,n)\le n^\rho\)、\(m=s/g\)、\(d_0d_1d_2d_3=g\)，并限制 \(f\mid m\) 与 \(f\asymp F\)。右三光滑列为 \(M_1\asymp n^{1/3}/T\)、\(M_2,M_3\asymp n^{1/3}\)，比例允许固定次对数。容斥重标后写 \(V_i=M_i/(d_i e_i)\)、\(V=\prod_i V_i\)，取 \(r'=r/d_0\) 和 \(T'=T/d_0\)。每个非空容斥项满足 \(V_i\gg1\)。固定 \(g,d_i,e_i\) 和 Mellin 参数。三频公式带归一因子 \(\varphi(f)/(\varphi(m)f^2)\)，核为 \(\mathcal K_f^{(3)}(B_f\overline{r'} k_1k_2k_3)\)，其中 \(B_f=(n/g)\overline{e_1e_2e_3}\bmod f\) 是单位。

令 \(c_i=q_i/m\mid g\) 和 \(e_i'=e_i/(e_i,c_i)\)。非零项上 \((e_i,f)=1\)，且 \(f[e_1',e_2',e_3']\mid m\)。把左算术权、原右短系数的符号、Mellin 系数、\(r'\) 的互素条件以及任意依赖 \(m,f,r'\) 的导子族限制一起留在 \(m\) 的和里。权的绝对上界为 \(n^\varepsilon L^{O(1)}/(F^2[e_1',e_2',e_3'])\)，其中 \(L=\log n\)。这一点由 \(\varphi(f)/f^2\ll1/F\) 以及 \(\sum_{m:f[e_1',e_2',e_3']\mid m}|\alpha_{gm}|/\varphi(m)\ll L^{O(1)}/(F[e_1',e_2',e_3'])\) 得出。归一后的系数满足 (2) 的有界条件，且 \(T'\ll F\) 对本轮研究的长导子成立。

截频至 \(|k_i|\ll n^\varepsilon F/V_i\)，取 Mellin 参数 \(|\omega|\le n^{\varepsilon/4}\)。所需任意幂次尾差由既有高阶光滑衰减给出。对每个频率权作部分求和时，在这个统一频率区间内，权的大小与归一总变差为 \(O(n^{O(\varepsilon)}V_i)\)。可具体写成对公共前缀端点的三重积分，再把有界的导数幅度并入 \(C_{f,r'}\)。单位频率条件可并入核，因为 \((k_1k_2k_3,f)=1\) 等价于三个频率都是单位。固定前缀及频率符号后，把 \(z=k_1k_2k_3\) 合并成 \(D_z\)。任何公共乘积掩膜 \(|z|\le H\) 都可保留在 \(D_z\)，且 \(|D_z|\ll\tau_3(|z|)\)，所以 \(\|D\|_2\ll_\varepsilon n^\varepsilon\sqrt H\)。若只取自然频带，取 \(H\ll n^{O(\varepsilon)}F^3/V\)。部分求和后的归一因子为 \(n^{O(\varepsilon)}V/(F^2[e_1',e_2',e_3'])\)。

因此用 (3) 得到固定分层的上界
\[
 \ll_\varepsilon \frac{n^\varepsilon V}{F^2[e_1',e_2',e_3']}
       \sqrt{H(H+F^2/a)\,|\mathcal F_a|\,T'} .
\tag{4}
\]
\(g,d_i\) 的求和可用固定阶除数预算。由于 \([e_1,e_2,e_3]\mid g[e_1',e_2',e_3']\)，\(e_i\) 的求和只多付 \(g\) 和固定次对数。后者来自平方自由容斥的素数因子 \(1+7/p\)。故在统一版估计中可用 \(n^{O(\rho)+\varepsilon}\) 包含这些损失。所有推论仍在第十八轮的中心盒与平滑假设下使用。

取自然频带 \(H\ll n^{O(\varepsilon)}F^3/V\)，并用 \(V\ll (n/T)L^{O(1)}\)、\(T'\ll T\)。式 (4) 给出整层界
\[
 \ll n^{O(\rho)+\varepsilon}\,F\sqrt{|\mathcal F_a|T}\,
                 \left(1+\sqrt{\frac{n}{aTF}}\right).
\tag{5}
\]
当族内只记录其基数上界时，\(|\mathcal F_a|\ll F/a\) 给
\[
 \ll n^{O(\rho)+\varepsilon}
             \left(F^{3/2}\sqrt{T/a}+\frac{F\sqrt n}{a}\right).
\tag{6}
\]
这一步可以对导子任意划分后逐族使用。第十七轮的 \(f=f_0 f_a f_b\) 给出真正整除 \(f\) 的两个中等因子。取其中任一个作为公共除数即可。若因子选择依赖原项里的 \(s\) 或其分解，在 \(m\) 的带符号系数内用对应掩膜，式 (4) 仍适用。

## 4. 最长尺度的新增覆盖

对全体导子取 \(a=1\)，由 (6) 得 \(n^{O(\rho)+\varepsilon}(\sqrt T F^{3/2}+\sqrt n F)\)。在 \(F\asymp n^{2/3}\) 且 \(T\le n^{1/16}L^{O(1)}\) 时，两项指数为 \(33/32\) 和 \(7/6\)。通过先选小 \(\rho\)，再重选小幂损失，总上界为 \(O_\varepsilon(n^{7/6+\varepsilon})\)。这一上界可以与第十八轮式 (6) 取较小值。第十八轮的统一可删导子阈值 \(61/120\) 仍有效。

在 \(F\asymp n^{2/3}\)、公共除数 \(a\asymp n^{1/3}\) 的单族中，(6) 两项指数变为 \(83/96\) 和 \(5/6\)。这里也允许 \(F,a\) 在各自尺度的固定次对数邻域内。设预先指定的公共除数集合大小至多 \(n^{13/96-\delta}\)。按每项选一个满足条件的除数分族，\(0<\delta<13/96\) 固定。先选 \(\rho\)，再选 \(\varepsilon\)，由 (6) 及三列盒数的固定次对数预算可得到 \(O_\delta(n^{1-\delta/2})\) 的总误差。若因子下界为 \(n^{1/3-O(\rho)}\)，只需把相应损失并入 \(n^{O(\rho)}\)。该结论允许预先指定的集合随 \(n\) 变化。对观察到的 \(F\asymp n^{2/3}\) 平衡半素数导子，任选其中一个素因子 \(a\)，便可对含该指定素因子的全频率族使用这一结论。

另在 \(F\ge n^{61/120-\delta_0}\) 的中心长导子中，令 \(0<\delta_0<1/120\)。在 (4) 取 \(a=1\)、\(H\le FTn^{-\delta}\)，则 \(H\ll F^2\)。用 \(V\ll(n/T)L^{O(1)}\) 消去统一大小后，上界为 \(n^{O(\rho)+\varepsilon}(n/T)\sqrt{HT/F}\ll n^{1-\delta/2+O(\rho)+\varepsilon}\)。因此可从完整三频展开删去 \(0<|k_1k_2k_3|\le FTn^{-\delta}\)，任取固定 \(0<\delta<1/4\)，小幂预算与盒数累计后可取 \(O_\delta(n^{1-\delta/4})\)。这是三频的乘积掩膜，包含各频率坐标很不均衡的子区。

## 5. 未闭合的相关式

在接续计算中，设 \(J=[f,f']\)，\(u,u'\) 分别是模 \(f,f'\) 的单位。取
\[
\mathcal C_{f,f'}(h;u,u')=\sum_{z\bmod J}
  \mathcal K^{(3)}_f(u z)\overline{\mathcal K^{(3)}_{f'}(u'z)}\,e_J(-hz).
\]
由 (1) 的约分支撑，\(f\ne f'\) 时 \(\mathcal C_{f,f'}(0;u,u')=0\)。对互素 \(f,f'>1\) 还有精确式
\[
 \mathcal C_{f,f'}(h;u,u')=
   \sqrt{ff'}\,
     \mathcal K^{(2)}_f(f'u\bar h)
     \overline{\mathcal K^{(2)}_{f'}(-fu'\bar h)}
          \quad\bigl((h,ff')=1\bigr),
\tag{7}
\]
非单位 \(h\) 上为零。在右边两个逆元分别取相应的模数。对 CRT 变量 \(z_f,z_{f'}\)，指数分别包含 \(h\overline{f'}\) 和 \(h\bar f\)，对第二个共轭核的 Fourier 系数再换成负频率即得 (7)。若 \(J=abc\)、\(f=ab,f'=ac\)，且 \(a,b,c>1\) 两两互素，则
\[
\begin{split}
 \mathcal C_{ab,ac}(h;u,u')={}&\sqrt{bc}\,
    \mathcal K_b^{(2)}(uc\bar a^{\,2}\bar h)
     \overline{\mathcal K_c^{(2)}(-u'b\bar a^{\,2}\bar h)}\\
 &\cdot\sum_{x\bmod a}\mathcal K_a^{(3)}(u\bar b^{\,3}x)
      \overline{\mathcal K_a^{(3)}(u'\bar c^{\,3}x)}
                        e_a(-h\overline{bc}\,x) .
\end{split}
\tag{8}
\]
式 (8) 适用于 \((h,bc)=1\)，其余为零，且 \(h\) 可与公共因子 \(a\) 有公因子。推导是先把 \(\mathcal K_{ab}^{(3)}(u z)\) 按 CRT 拆为参数 \(u\bar b^3 z\) 和 \(u\bar a^3 z\) 的两个核，再对 \(ac\) 一侧做相同分解。于 \(b,c\) 上用 (1)，保留 \(a\) 上的完整和。

在 (7) 的互素情形，还可把两个局部秩二核重新合成同一个模 \(J=ff'\) 的核。归一秩二本原核为实值，因为 \(\overline{\tau_f(\chi)}=\overline{\chi(-1)}\tau_f(\bar\chi)\)，平方消去 \(\chi(-1)\)。若 \(A\equiv f'^{\,3}u\bmod f\)、\(A\equiv-f^3u'\bmod f'\)，由 CRT 的二次逆元伸缩有
\[
 \mathcal C_{f,f'}(h;u,u')=\sqrt{J}\,\mathcal K_J^{(2)}(A\bar h)
                  \qquad ((h,J)=1).
\tag{9}
\]

取覆盖产品支撑的尺度 \(H\) 的光滑权后，可通过 Poisson 把跨导子的非对角项写成 (7) 至 (9) 与约 \(J/H\) 长度的非零频率和。特别在 \(F\asymp n^{2/3}\)、\(H\asymp F^3T/n\)、共享 \(a\asymp n^{1/3}\) 且 \(T\) 有正幂长度时，\(J/H\ll1/T\) 到固定次对数，光滑 Fourier 尾差给任意幂次节省。互素的最长导子对给 \(J/H\asymp n^{1/3}/T\)。若 \(f,f'\) 各由两个约 \(n^{1/3}\) 的素数组成，这一长度短于 \(J\) 的每个非平凡因子。在该子层，按一个模数因子平移 \(h\) 的差分缺少可用的非平凡移位。估计须另用跨因子平均或能处理变化逆元参数的短和方法。

若仅把跨导子非对角都去掉而继续用 (2) 与 (4) 的范数，最长尺度尚有 \(F^{3/2}\sqrt T\)，在 \(T=n^{1/16}\) 时为 \(n^{33/32}\)。例如 \(f=pq\) 且 \(p,q\) 大于 \(r'\) 区间长度时，(2) 的等式左端可精确写作
\[
 \frac{(p-2)(q-2)-1}{\varphi(f)}\sum_{r'}|C_{f,r'}|^2
    +\frac{1}{\varphi(f)}\left|\sum_{r'}C_{f,r'}\right|^2 .
\]
这是两个素数局部本原特征和的乘积。不同 \(r'\) 在两边模数下都不合同，各局部和为 \(-1\)，相同 \(r'\) 各为 \(p-2,q-2\)。要达到原逐偶数线性预算，还需同时利用原 \(D_z\) 的三频乘积权，或在进入平方范数前保留截断 Möbius 权与核的联合抵消。式 (7) 给跨因子块的显式入口。

## 6. 文献与公开审核

Sharma 定理 1.1 的 \(8/15\) 针对完整 \(d_3\) 的行进列。这里有两个问题。三原列分别截断，且打开短系数后，其空间积尺度为 \(n/T\)，在 \(T=n^{1/16}\) 时即使直接套用这个指数也只到 \(n^{1/2}\)。定理 1.2 的秩三核双线性估计可讨论两个频率的乘积。把两个平滑权 Mellin 分离，可写成对 Eisenstein 系数的积分，并在乘积区间保留光滑权。在最长盒，另一频率列的自然长度 \(N\asymp n^{1/3}\)。当 \(T\) 有正幂长度时，合成长度与模数之比 \(M/q\asymp T\)，直接使用定理 1.2 还会超出其 \(N\le q^{1/2}(1+M/q)^{-2}\) 的条件。即便只核算其不带这个长度比损失的 \(Nq^{3/4}\) 项，回到原归一后也仍有 \(n^{7/6}\) 级。[Sharma，定理 1.1 与 1.2](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/plms.12589)

11 月 21 日的多线性模数权预印本允许带符号的除数有界模数权，但定理 1.1 的余类 \(a\) 为固定非零整数，且靠近 \(8/15\) 时要求较小模数因子显著短于 \(n^{1/3}\)。例如两因子都为 \(n^{1/3}\) 时条件 \(Q_1^8Q_2^{14}\le x^{5-\varepsilon}\) 已不满足。这里的目标余类 \( (n/g)\overline{r'}\bmod f\) 随 \(n,r',f\) 变化。11 月 25 日 Pascadi 的 Kloosterman fractions 论文改进了短分子时的谱论估计。式 (7) 的非零频率段会同时改变两个模数核的逆元参数，仍需建立匹配的谱展开与长度预算。[多线性模数权，定理 1.1 与推论 1.2](https://arxiv.org/html/2611.29075v1) · [Pascadi，Sums of Kloosterman fractions and applications](https://arxiv.org/html/2611.34917v1)

2026-11-30 21:54（北京时间）用 GitHub GraphQL 回读 #6618、#6635、#6644、#6650、#6653、#6658、#6661、#6741、#6748、#6762、#6873。十一项均开放，评论数均为零，未标记答复。研究台冻结题、父格与实部均未证，父格虚部已证。受信索引正常返回，未检出十一项审核对应工具模块或冻结题。近期合入的 #6726 是 \(B_{22}\) 外围弧与加法端点的统一归约提案，输入为同一矩阵格内已验证的分母壳层。它所用的系数带与本轮 \(B_{23}\) 固定系数不同。本轮工作仅保存到本地档案。[集中审核 #6873](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6873) · [冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [父格](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3) · [受信索引](https://www.goldbach.tech/verified-imports.json) · [社区 #6726](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/6726)

有限算式在分圆多项式商环中以整数多项式复核。覆盖 1,978 个加性 Fourier 恒等式、6,421 个同模数 Gram 恒等式、1,428 个互素导子对的相关式、1,820 个共享因子导子对的相关式和 608 个秩二核的 CRT 重组实例。另以有理数核对五项指数或阈值。大筛估计、解析回代和渐近结论为书面证明。
