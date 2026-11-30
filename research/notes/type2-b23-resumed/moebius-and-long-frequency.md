# Type-II 第（2，3）格 · 长频下界复核与真实共用权

冻结目标为 [L-goldbach-cut-0b24030c66e5ac8d8507eca1](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1)。记 $L=\log n$，$e(x)=\exp(2\pi i x)$。本笔记核验原长频下界、注明与已有文献的关系，并在真实 Möbius 余项中隔离同一短权，控制一片不同大素因子且不同小素因子的相关。式号另注明出处。[原长频下界与共用权](two-smooth-columns.md)

## 长频下界的独立核验

令 $f=qd$，其中 $q\asymp Q$、$d\asymp D$ 为不同素数，且两个素数区间不交。固定 $B_f$ 为模 $f$ 的单位。支撑在共同区间内的 $t$ 短权可以按 $f$ 各取一套完整单位代表，因为 $T=\lceil 2F\rceil$ 且 $f<2F$，其中 $F=QD$。这一步用到各模数的短权可以独立指定。若要求原 Möbius 权，则这一步的自由度消失。

1. 在单位组上，素数 $p$ 的矩阵 $A_p(h,t)=p^{-1/2}e_p(c\bar h\bar t)$ 满足 $A_pA_p^*=I-J_p/p$。证明是对 $t$ 的逆元置换后求一个完整的单位指数和。每行、每列的和均为 $-p^{-1/2}$。对 $d$ 加上 $J_d/((d-1)\sqrt d)$ 后，常数方向被消去，正交补上的乘积不变。由 CRT，原矩阵 $M_f$ 的 $P_f=M_fM_f^*$ 有特征值 $1$、$1/q$、$0$，重数依次为 $(q-2)(d-2)$、$d-2$、$q-1$。因此 $\|M_f\|\le1$，且
   \[
   \|I-P_f\|_{\mathrm{HS}}^2=(q-1)+(d-2)(1-1/q)^2\ll F/D .
   \]
   原证明的「投影」一词可精确读为收缩算子。$P_f$ 在 $1/q$ 方向并非幂等，原证明只用到收缩和上式。
2. 把单位分数 $h/f$ 按宽 $\ll H^{-1}$ 划段且每段共用一个随机符号。因 $H/F\asymp n^{1/40}$，每个 $f$ 的单位分数落入不同段，所以 $\mathbb E(\xi_f\xi_f^*)=I$。不同 $f$ 的 $\xi_f$ 一般相关。以分数构成矩阵 $\mathcal A$，对偶大筛在每一个随机样本上成立，因此估计 $\mathbb E\|\mathcal A(P-I)\xi\|^2$ 时只需块内协方差，无需块间独立。素数定理给总分数数 $M_*\asymp F^2/L^2$。每段内相位在 $|z|\le H$ 上同向到固定误差，且 $W\ge1$，故 $\mathbb E\|\mathcal A\xi\|^2\gg H\sum_j m_j^2\gg M_*^2$。
3. Farey 间距给 $\mathbb E\|\mathcal A(P-I)\xi\|^2\ll F^4/(DL^2)$。它比主项 $F^4/L^4$ 小，因为 $D\asymp n^{1/16}$。对所有实际短权坐标同时用 Hoeffding 界，失败概率为 $O(n^{-10})$。确定性大筛上界 $O(F^4)$ 确保去掉失败事件后仍保留主量级。对坐标除以 $O(\sqrt L)$，能量下界为 $\gg F^4/L^5$。同 $q$、同 $d$ 的部分是分族平方和，分别用分母间距 $q/F^2$、$d/F^2$，两类之和为 $O(F^4(1/V+1/Q+1/D))$。故不同 $q$、不同 $d$ 的配对仍有上述量级。
4. 取 $T\asymp F,\ VT\asymp X\asymp n$。平方预算 $X^2F/V\asymp F^3V$，所以下界高出 $F/V$ 到对数因子。代表尺度 $F=n^{41/80}$、$V=n^{39/80}$ 给 $F/V=n^{1/40}$。这只否定该平方能量对任意有界短权的一致上界。线性原和另含固定乘积系数 $D_z$，全圆原系数另含真实算术短权。两者均没有由这个下界获得反例。

### 用复高斯相位舍入去掉一个对数

可令长度区间内每个选中单位代表上的权模长恰为一，同时得到 $\mathscr E\gg F^4/L^4$。为证明此点，把分段符号换为彼此独立的标准复高斯变量，每个满足 $\mathbb E|g|^2=1$。第 2、3 步的二阶估计原封适用，先得 $\mathbb E\|\mathcal A P\xi\|^2\gg F^4/L^4$。令 $y=M^*\xi$。每个坐标方差 $\sigma_i^2\le1$，因为同一个 $f$ 内取了彼此不同的分段。引入独立于原变量、也彼此独立的标准复高斯 $g_i'$，置 $Z_i=y_i+\sqrt{1-\sigma_i^2}\,g_i'$，使每个 $Z_i$ 为标准复高斯。

令 $C_i=Z_i/|Z_i|$。在随机变量的复 $L^2$ 空间中，把 $C_i$ 投影到所有原始及补充复高斯变量的线性张成。由于正交的标准复高斯变量独立，投影恰为 $\mathbb E|Z_i|\cdot Z_i=(\sqrt\pi/2)Z_i$。证明可先作酉坐标变换，使第一个坐标为 $Z_i$，对其余坐标用均值零和独立性。线性变换 $\mathcal A M$ 与该正交投影可交换，故
\[
 \mathbb E\|\mathcal A M C\|^2
 \ge \frac{\pi}{4}\mathbb E\|\mathcal A MZ\|^2
 \ge \frac{\pi}{4}\mathbb E\|\mathcal A P\xi\|^2 .
\]
末步由补充噪声独立且中心化。存在相位取到至少此下界。共享 $q$ 或 $d$ 的能量上界仍适用，因此加强也出现在相异配对中。这是复半正定优化的标准高斯相位舍入在该模型中的应用。[Zhang–Huang，复二次优化与 $\pi/4$ 舍入](https://doi.org/10.1137/04061341X)

### 文献判定

- Montgomery–Vaughan 给一般分离频率的锐型大筛。Schlage-Puchta 的定理 1 对普通时间系数随机化，在正向 Farey 采样中得到接近 $Q^2$ 的下界。Ramaré 的谱分析定理 1.1 在 $Q$ 足够长时给所有时间系数一个正向下界。本构造随机化的是**对偶频率段**，还需证明这些频率权可由逐模数的原型 Kloosterman 矩阵和单位短权生成。[Montgomery–Vaughan](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf) · [Schlage-Puchta](https://arxiv.org/abs/1105.1307) · [Ramaré](https://smf.emath.fr/system/files/filepdf/RAMARE.pdf)
- Pascadi 2026-11-25 的 §1.1 给 Kloosterman 分数矩阵的一般奇异值量级比较，主结果是双、三线性**上界**。Blomer–Pascadi 的双线性上界在固定模数上工作。本下界指定模数族 $qd$、独立逐模短权、原自然长频和异质配对，因而能排除本题中的一个具体归约。经典的大筛锐性、随机化和相位舍入均已有文献。在上述检索范围内未找到带同一组投影与异质配对限制的等价表述，文献优先权仍待进一步核对。[Pascadi §1](https://arxiv.org/html/2611.34917v1#S1) · [Blomer–Pascadi](https://arxiv.org/abs/2607.24311)

## 真实权对两个导子因子同时共用

在原高导子模型固定 $e,e_1,e_2$ 以及 Mellin 参数，记 $\ell_0=[e_1,e_2]$。在原式 (11) 中令 $v=dm$。对实际有支撑的项，$(d,m)=1$、$\ell_0\mid m$、$dm\le U/e$，且 $(dm,en)=1$。单位核已含 $(t,qd)=1$。因此精确的短列为
\[
 C_{d,t}=\mu(d)\!\!\!
 \sum_{\substack{\ell_0\mid m,\;m\le U/(ed)\\(m,den)=1}}
 \frac{\mu(m)}{\varphi(m)} B_m(t),\qquad
 B_m(t)=B(t)1_{(t,m)=1}.                                      \tag{A}
\]
$d$ 的其余互素约束留在导子外权中。固定 $m$ 后，**同一 $B_m(t)$ 跨所有 $q,d$ 共用**，$dm\le U/e$ 成为只依赖 $d$ 的外部截断。$B(t)$ 是原未完成卷积，保留它内含的 Möbius 因子。若需估计总权，令 $m=\ell_0 u$，由 $\varphi(\ell_0 u)\ge\varphi(\ell_0)\varphi(u)$、$\sum_{u\le y}\varphi(u)^{-1}\ll1+\log y$，有 $\sum_{\ell_0\mid m,\ m\le U/e}1/\varphi(m)\ll L/\varphi(\ell_0)$。因而能量可以在 $m,m'$ 的精确混合式上处理，每对中保留 $B_m(t)\overline{B_{m'}(t')}$。靠近右截断上端的 $d$ 也满足 (A)，无需长 Mertens 前缀。[原式 (11) 及参数](two-smooth-columns.md#3-原式中可保留的跨大素因子共用权)

## 跨不同大、小素因子的短列近邻配对

在 $e=e_1=e_2=1$ 的代表层，令 $q,q'\asymp Q$、$d,d'\asymp D$ 都是素数，$q\ne q'$、$d\ne d'$，且 $Q\gg D$。记 $F=QD$，$T\asymp F$，$VT\asymp X\asymp n$，原 $z$ 能量长度为 $H\asymp F^2/V$。在 $D^2\ll Q$、$D^2\ll V\ll \min(D^2Q,Q^2)$（可留固定幂次余量）的范围内，保留短列配对 $|t-t'|\le\Delta$。其在平方展开中的总有符号贡献绝对值至多
\[
 O_\varepsilon\!\left(n^\varepsilon F^3 T(1+\Delta)
                          \sqrt{Q/V}\right).                    \tag{B}
\]
如果同时保留 $0<|h|\le M\le V$ 的 Poisson 对偶段，则 (B) 的 $\sqrt{Q/V}$ 可以换成 $\sqrt{MQ}/V$，其中 $h$ 指相关 Poisson 频率，和能量长度 $H$ 含义不同。全部结论针对实际 (A) 的短权。

证明使用阶段档案式 (11) 的 CRT。因 $d,d'$ 相异，$r=dd'$ 的局部相关是两条秩一变换之积，连同大素数方向恰为 $\sqrt{J}$ 倍有限个单位倒数相位，$c=qq'$、$J=cr$。具体地，每个小素数的秩一核在单位上为 $e_p(A\bar h)+1/(p-1)$。展开两个小因子就得到四个相位，幅度总和有绝对常数上界，每项形如
\[
       1_{(h,cr)=1}\ e_c(A\bar h)e_r(B\bar h),\qquad (A,c)=1 .
\]
$B$ 可以在一个或两个小素因子处为零。$q,q'$ 上两处乘子均为单位，符号按原 CRT 公式保留。Poisson 的剩余前因子为 $H/J$，所以完成和的总归一是 $H/\sqrt J\asymp F/V$。

对 $h$ 长度为 $M$ 的前缀做一次模数 van der Corput 差分，步长为 $r$，取 $K\asymp M/r$ 个移位且 $K<\min(q,q')$。条件 $M\ll rQ$ 允许取足够小的比例常数。在成对内积中 $r$ 的相位消失，剩余 $1_{(h,r)=1}$ 用 $a\mid r$ 容斥。令 $h=a j$，差分相位在模 $c$ 上形如
\[
 e_c\bigl(A(\overline{a j+k r}-\overline{a j})\bigr),
 \qquad 0<k<K.
\]
在每个 $p=q,q'$ 上，两个极点不同并且为单极点，因 $p\nmid akrA$。加入完成用的任意线性扭相，仍有这两个单极点。有限域 Weil 界经 CRT 和区间完成给每个内积 $O(Q\log Q)$，容斥仅有四项。差分不等式给 $O(M^2/K+M Q\log Q)$ 的平方预算，故区间和为 $O_\varepsilon(n^\varepsilon\sqrt{MQ})$。当 $M\ll r$ 时直接用 $M\ll\sqrt{MQ}$，所以估计也对短前缀一致。由分部求和可乘 Poisson 光滑系数 $\widehat W(Hh/J)$。全频只需 $|h|\ll Vn^\epsilon$，更远尾部由 $\widehat W$ 的任意次衰减支付。用 $M\asymp Vn^\epsilon$ 即得全段版本。[Fouvry–Kowalski–Michel–Sawin，模数 van der Corput 方法 §15](https://people.math.ethz.ch/~kowalski/applied-ell-adic.pdf) · [原 CRT 式 (11)–(13)](../type2-b23-rounds-19-25/rounds-21-25.md#第二十四轮--不同大素因子的显式相关)

最后，对固定 $m,m'$，Cauchy–Schwarz 及原卷积的除数平方矩给
\[
 \sum_{|t-t'|\le\Delta}|B_m(t)\overline{B_{m'}(t')}|
   \ll T(1+\Delta)L^{O(1)}.
\]
此处可按 $t'-t$ 逐个估计，掩膜只限制原区间。乘 $F^2$ 个导子对的上界与 $F/V$ 的归一，按 (A) 的调和权对 $m,m'$ 支付，就得到 (B)。在本层的近邻配对上，可以先用完整相关求和再取绝对值，符号抵消来自 $h$ 的差分及完成。

设 $D\asymp U$、$Q=n^\beta$、$1+\Delta\ll n^\eta$。则 (B) 低于所需平方预算 $X^2F/V$ 一个固定幂次的充分条件为 $6\beta+5/16+2\eta<3$。原 $C=n^\gamma$、$\beta=1-\gamma$ 时，这覆盖 $\gamma>53/96$ 有固定余量且 $\eta$ 充分小的上部余区。例如 $\gamma=14/25$ 时，近邻余量允许任意固定 $\eta<19/800$。原 $\gamma=11/20$ 的示例在全 $h$ 频段尚欠 $1/160$ 次幂。先取 $|h|\le V n^{-\sigma}$ 时，通过 $h$ 长度所得的额外 $\sigma/2$ 节省，使任意 $\sigma>1/80+2\eta$ 的短频段可删。这些是跨 $q,q'$、$d,d'$ 的真实配对子区。余下宽 $t,t'$ 分离的双列含原 Möbius 权，下一步需在 (A) 的混合项内利用其算术结构。


## 完整 Möbius 前缀的定量抵消

前次档案式 (12) 要求右前缀有固定正幂长度，并将 $F/\sqrt X$ 限制在固定次对数内。利用真实的 $\mu(m)$ 可同时放宽这两项。这里仍在保留完整右前缀的层上工作，另用上一节的近邻配对估计处理其适用范围。

对 $M_0\le n^{O(1)}$、$Y\ge3$，设
\[
 {\cal D}(Y)=\min\left\{
 \frac{(\log Y)^{3/5}}{(\log(2+\log Y))^{1/5}},
 \frac{\log Y}{\log L}\right\}.
\]
一致地有
\[
 \left|\sum_{\substack{u\le Y\\(u,M_0)=1}}\frac{\mu(u)}{\varphi(u)}\right|
        \ll (\log L)^{O(1)} \exp(-c{\cal D}(Y)),\qquad c>0.       \tag{C}
\]
证明把左侧的系数写成 $(\mu(u)/u)*r_{M_0}$，其中 $r_{M_0}$ 为乘法函数。在素数幂 $p^j$、$j\ge1$ 上，若 $p\mid M_0$ 则值为 $p^{-j}$，否则为 $-1/(p^j(p-1))$。这是分别除以 $\mu(u)/u$ 的 Euler 因子得到的精确恒等式。取 $\theta=1/\log L$，则
\[
 \sum_v |r_{M_0}(v)|v^\theta
 \ll \prod_{p\mid M_0}(1-p^{-1+\theta})^{-1}
 \ll (\log L)^{O(1)} .
\]
末步对 $p\le L$ 用素数调和和和 $p^\theta\le e$，对 $p>L$ 用 $O(L/\log L)$ 个可能素因子和每项 $O(1/L)$。对前缀卷积取 $v\le\sqrt Y$，再用部分求和将经典 Korobov–Vinogradov 的 Mertens 界转为 $\sum_{u\le y}\mu(u)/u\ll\exp(-c_0(\log y)^{3/5}/(\log(2+\log y))^{1/5})$。该加权和的极限为零，从 $1/\zeta(s)$ 的实轴极限及上述收敛性得出。$v>\sqrt Y$ 由 $\theta$ 阶绝对矩给 $O((\log L)^{O(1)}Y^{-\theta/2})$。故得 (C)。[Lee–Leong，Mertens 零点自由区估计](https://arxiv.org/abs/2208.06141)

在原式 (13) 取 $Y=U/(ed\ell_0)$、$M_0=d\ell_0 ent$。固定 $F,D,T,e,e_i$ 的二分盒时，在 (C) 用该盒中的最小 $Y$。前次式 (14) 中的大筛步骤只用短权的平方范数，它完全容许把前缀节省换成 $\exp(-c{\cal D}(Y))$。设 $VT\ll XL^{O(1)}$，得到原线性预算
\[
 \ll \frac{\tau(e)^{O(1)}XL^{O(1)}}{\varphi(\ell_0)}
       \frac{F}{\sqrt X}\sqrt{1+T/F}\ \exp(-c{\cal D}(Y)).
 \tag{D}
\]
和式 (A) 不同，这里在取平方前对完整短前缀相加，保留其 Möbius 抵消。只要
\[
 Y\ge \exp(C_K(\log L)^2),\qquad
 \frac F{\sqrt X}\sqrt{1+T/F}\le \exp(c{\cal D}(Y)/2),
\]
则逐盒为 $O_K(X\tau(e)^{O(1)}L^{-K}/\varphi(\ell_0))$。逐层误差用原来对 $e$ 与 $\ell_0$ 的调和预算累加。$C_K$ 可调整以支付指定的对数节省。于是跨 $q,d$ 的整层范围继续扩大。例如若 $Y$ 有固定正幂余量且 $T\ll F L^J$，$F/\sqrt X$ 可增长为 $\exp(c'(\log n)^{3/5}/(\log\log n)^{1/5})$。前次下界示例的固定幂次超平方根差距仍留在范围之外。[前次能量归一及频率尾项](two-smooth-columns.md#3-原式中可保留的跨大素因子共用权)

有限复核覆盖 14,224 个素数局部 Gram 系数、2,844 个真实共用权的小参数恒等式及相应有理指数。解析不等式已在本文给出推导。原始 Type-II 冻结结论仍开放。
