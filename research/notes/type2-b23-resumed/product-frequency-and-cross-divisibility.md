# Type-II 第（2，3）格 · 乘积频率截断与交叉整除

目标是冻结题 `L-goldbach-cut-0b24030c66e5ac8d8507eca1`。沿用第二十五轮式 (4)–(5)、(10) 的原高导子余项和真实共用权式 (A)。以下均为书面解析证明。记 $X=AP/e$，$F\asymp QD$，$V=V_1V_2$，自然乘积频长 $H_0=F^2/V$。乘积频率 $z=k_1k_2$ 与相关 Poisson 频率 $h$ 分别截断。[原高导子余项](../type2-b23-rounds-19-25/rounds-21-25.md) · [共用权](moebius-and-long-frequency.md)

## 1. 在原线性和中截去低乘积频率

固定原 Mellin、容斥及公共频率前缀层。带符号保留 $0<|z|\le Z$，其中 $1\le Z\le H_0$。完成权的变差放入导子外权，与原有公共前缀表示相同。零坐标由本原特征的零频 Gauss 和为零直接消失。对固定 $z\ne0$，整数因子对数至多 $2\tau(|z|)$，故 $\sum_{0<|z|\le Z}|D_z|^2\ll_\varepsilon n^\varepsilon Z$，也适用于单列频率前缀及其交集。

式 (10) 的加性谱只取单位 $a$ 对应的约分分数 $a/f$。归一矩阵从两个单位组上的逆元置换和局部 Fourier 变换得到。在 $q$ 上范数至多一，在平方自由 $d$ 的每个素因子上用中心化单位矩阵，范数也至多一。外权、短除数层与短列的除数平方矩照原预算，故每个导子的加性谱平方和为 $O_\varepsilon(n^\varepsilon T(1+T/F))$。对偶加性大筛给

$$
\sum_{|z|\le Z}\Big|\sum_f G_f(z)\Big|^2
  \ll_\varepsilon n^\varepsilon(Z+F^2)FT(1+T/F).
$$

乘原线性归一 $V/F^{3/2}$ 并用 Cauchy–Schwarz，得到截至 $Z$ 的贡献为

$$
\ll_\varepsilon n^\varepsilon V\sqrt{ZT(1+T/F)}.
\tag{E}
$$

这里 $V\gg1$，所以 $Z+F^2\ll F^2$。若 $VT\ll XL^{O(1)}$、$T\ll F$，任意固定 $\delta>0$ 下，$Z\le(X/V)n^{-\delta}$ 给原线性和的幂次节省。可直接对 $z$ 加截断，因为 $k_1k_2$ 在公共前缀的乘积列中。两个频率各自超过任意低端阈值的配对也可以落入这个区域。该估计在取导子和后使用大筛，包含不同 $q$ 和不同 $d$。

在代表盒 $X\asymp n$、$F\asymp T\asymp n^{41/80}$、$V\asymp n^{39/80}$，可删 $0<|z|\le n^{41/80-\delta}$。自然上端为 $n^{43/80}$。这一步和第十九轮的三频乘积估计使用不同的原余项和频率变量。这里用的系数是第二十三轮从实际高导子余项得到的双频乘积列。

## 2. 跨导子的交叉整除配对

在 $e=e_1=e_2=1$ 的代表层，取 $q\ne q'$、$(d,d')=1$，$d,d'$ 可以为平方自由合数。记 $f=qd,f'=q'd'$。因 $d,d'\le U<q,q'$，有 $(f,f')=1$。在完整相关的平方能量中，可以保留所有 $t,t'\asymp T$ 中满足 $q\mid t'$ 或 $q'\mid t$ 的配对，并整体给出幂次节省。该结算允许 $|t-t'|\asymp T$，覆盖全 Poisson 频段。

把按导子的谱写作

$$
 G_f(z)=\frac1{\sqrt f}\sum_{a\bmod f}S_f(a)e(az/f),\qquad
 S_f(a)=1_{(a,f)=1}\sum_{t}C_{d,t}1_{(t,f)=1}
 e_q(B_f\bar d\,\overline{ta})\mathcal K_d^{(1)}(B_f\bar q\,\overline{ta}).
$$

允许原公共前缀的有界外权。平方自由 $d$ 的秩一核由 CRT 分成 $e_p(c\bar x)+1/(p-1)$，各局部乘子是单位。因此 $\sup|\mathcal K_d^{(1)}|\ll_\varepsilon n^\varepsilon$。由上一节同一个矩阵范数与同余类内 Cauchy–Schwarz，

$$
 \sum_{a\bmod f}|S_f(a)|^2\ll_\varepsilon n^\varepsilon FT(1+T/F).
 \tag{F}
$$

此式允许在 $t$ 上加入额外掩膜。用真实 (A) 时，可先固定 $m$ 使用原卷积的平方矩，或直接以固定阶除数权点态界 $|C_{d,t}|\ll_\varepsilon n^\varepsilon$ 支付。外权和原导子截断可保留。

令 $h\equiv af'-a'f\pmod {ff'}$。因 $f,f'$ 互素，$a=h\overline{f'}\pmod f$、$a'=-h\bar f\pmod {f'}$ 给唯一一对。沿用任意固定光滑主宰权 $W$，Poisson 后的相关是

$$
\frac{H_0}{\sqrt{ff'}}\sum_{h\in\mathbb Z}
 \widehat W\left(-\frac{H_0 h}{ff'}\right)
 S_f(h\overline{f'})\overline{S_{f'}(-h\bar f)}.
$$

截 $q\mid t'$ 在求和前施加于 $S_{f'}$，所以其每个值至多 $O_\varepsilon(n^\varepsilon(1+T/Q))$。在 $|h|\le M$ 上，(F) 给未截的一边平方和至多 $O_\varepsilon(n^\varepsilon(1+M/F)FT(1+T/F))$。Cauchy–Schwarz 给一次 $\sqrt M$。取 $M=Vn^\varepsilon$ 并用 $\widehat W$ 的任意次衰减支付尾部，前因子 $H_0/\sqrt{ff'}\asymp F/V$。对至多 $O(F^2)$ 个导子对相加，得到交叉整除的能量上界

$$
\ll_\varepsilon n^\varepsilon\frac{F^3}{V}(1+T/Q)
     \sqrt{V(1+V/F)FT(1+T/F)} .
\tag{G}
$$

另一种整除方向交换 $f,f'$。去重时可在第一边加 $q'\nmid t$ 掩膜，(F) 仍适用。当 $T\asymp F$、$V\ll F$、$X\asymp VT$ 时，(G) 与所需能量 $X^2F/V$ 之比至多 $n^\varepsilon F^2/(QV^{3/2})$。在代表盒上该比值为 $O_\varepsilon(n^{-5/32+\varepsilon})$。这是同一个平方能量内的有符号配对子和估计。

## 3. 剩余相位

对 $(d,d')=1$ 且没有交叉大素数整除的配对，仍须保留小素因子掩膜。进一步在 $(tt',ff')=1$ 的子区中，取小素因子核的主倒数项。其两边相位合为

$$
 e_f(Nf'\overline{Et h})e_{f'}(Nf\overline{Et'h})
 =e_{ff'}\left(N\left((f')^2t'+f^2t\right)\overline{Ett'h}\right),
 \qquad E=e_1e_2 .
 \tag{H}
$$

第一边在 $q$ 上的 CRT 乘子为 $\bar d$，在 $p\mid d$ 上为 $\overline{f/p}$，恰为原式 (11) 的不共因子两局部项。第二边取负 Fourier 频率再共轭，故也是正号。右边因 $ff'/f=f'$、$ff'/f'=f$，分别通分即可。式 (H) 合并两处相位的模数，允许在原短列的两组卷积因子都保留时换模。来自 $p\mid d,d'$ 的交叉小素数整除和局部中心化修正需另行计入。

当前主要缺口仍是宽 $t,t'$ 分离并且没有交叉大素数整除时，在完整 $h$ 段中使用两条共用 Möbius 卷积列得到统一节省。低光滑体积盒也仍开放。式 (E) 删除的是原线性和的频率子区，式 (G) 删除的是平方能量的配对子区，两处节省在各自的结算层使用。

用整数模运算在三个互素导子对上复核了 15,087 个 CRT 选频和式 (H) 的相位合并实例，并用有理数复核了代表盒的频率和能量指数。这些核对只覆盖有限恒等式及指数算术。
