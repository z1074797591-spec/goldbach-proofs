# 齐次 Farey 除数核与暂停断点

作者 / Author **z1074797591-spec**。研究笔记 / Research note。适用范围、输入、未闭合处及与前文关系见正文和索引。

此稿保存连续谱归一化核验前的齐次模型。最终的核权和误差以同目录复核稿为准。

## 已推导的齐次模型恒等式

从上篇式 (16)–(17) 出发。在模型中先去掉大小分母截断、折点平滑和有限频率帽。这一节的等式属于完整齐次权。令 $p(x)$ 为上篇连续 Farey 阶数的密度，$P(s)=\int_0^\infty p(x)x^{-1-s}\,dx$。设 $K_s(t)=0$ 于 $t\le0$，在 $t>0$ 令
$$
 K_s(t)=\int_{1/(1+t)}^{1/\max(1,t)} \frac{a(1+t)-1}{t a^{2+s}}\,da .
$$
这里 $t$ 为两相邻分母之比，$a$ 为左分母除以连续阶数。先按连续阶数缩放得到齐次倒数权的 Mellin 变换 $P(s)\widehat K_s(h)$，Fourier 约定为 $\widehat K_s(h)=\int K_s(t)e(-ht)\,dt$。同一齐次模型的完整分子权的 Mellin 变换为 $P(s)(-2/s-\widehat K_s(0))$，该式先在 $\operatorname{Re}s<0$ 使用，再续到竖线边界。

对 $0<t\le1$ 直接积分，得到
$$
 K_s(t)=\frac{(1+t)^{1+s}-1-(1+s)t}{s(1+s)t};
 \qquad  K_s(1/t)=t^{1-s}K_s(t).
$$
表面奇点用原积分延拓。令 $h\ne0$，$\sigma_s(|h|)=\sum_{d\mid |h|}d^s$。对 $d$ 的等间距 Fourier 样值作 Poisson 求和，先取 $\operatorname{Re}s<-1$，有
$$
 \sum_{h\ne0}\sigma_s(|h|)\widehat K_s(h)
 = \sum_{a,r\ge1} a^{s-1}K_s(r/a)-\zeta(-s)\widehat K_s(0).
$$
两个变量的双和中，以 $a+r$ 分组的调和项与以 $\max(a,r)$ 分组的调和项相消。展开为
$$
 a^{s-1}K_s(r/a)=\frac{(a+r)^{1+s}/(ar)-\max(a,r)^s/\min(a,r)-(1+s)\max(a,r)^{s-1}}{s(1+s)} .
$$
第一项之和是 $2\sum_j j^s H_{j-1}$，第二项之和多出 $\zeta(1-s)$，第三项用 $\sum_j (2j-1)j^{s-1}=2\zeta(-s)-\zeta(1-s)$。因此模型恒等式为
$$
 \sum_{h\ne0}\sigma_s(|h|)\widehat K_s(h)
 =\frac{\zeta(1-s)}{1+s}+\zeta(-s)\left(-\frac2s-\widehat K_s(0)\right).\tag{A}
$$
已在推导中识别出的延拓条件是 $K_s(t)$ 在零附近为 $O(t)$，在无穷远为 $O(t^{\operatorname{Re}s-2})$，且在 $t=1$ 连续、仅导数有折点。对应 Fourier 系数在 $\operatorname{Re}s<1$ 的紧集上有 $O((1+|h|)^{-2})$ 界，故 (A) 可以续到所需竖线。该恒等式尚未另行作有限枚举或 Lean 检验。

## 留待恢复时核对的归一化与误差

上篇保留了连续谱常数 $c_E$。在上篇的 Bessel 符号约定下，式 (16) 写成标准 Mellin 逆变换后，Eisenstein 首项的系数为 $-2c_E$。若由原始 Kuznetsov 规范核实 $c_E=-1/2$，则 (A) 的两项中，共带 $\zeta(-s)(-2/s-\widehat K_s(0))$ 的部分与完整分子权精确抵消。该条件下，齐次模型合并后的 Mellin 函数为
$$
 -\frac{P(s)}{(1+s)\zeta(-s)}.\tag{B}
$$
对应的候选逆变换已写出：由 ζ 反射公式改用 $1/\zeta(1+s)$，在正实部展开 Möbius 级数，可把 (B) 写为
$$
 \Xi_{\rm hom}(b)=2\int_0^\infty \frac{p(x)}x
     \sum_{r\ge1}\frac{\mu(r)}r
     \left[1-\frac{\sin(2\pi b/(xr))}{2\pi b/(xr)}\right]dx.\tag{C}
$$
式 (C) 的小比值界为 $O(b^2/Q^3)$。停止点尚未对齐文献中的 Bessel 核与谱测度常数，也尚未将 (B)–(C) 用于原冻结权。已检索的归一化出处保留在此。[Humphries 等，逆 Kuznetsov 式 (2.12) 与 Bessel 核定义](https://londmathsoc.onlinelibrary.wiley.com/doi/10.1112/plms.70061) · [Blomer–Risager–Shparlinski，式 (4.4)–(4.5)](https://arxiv.org/html/2411.17823#S4.SS2) · [ζ 反射公式](https://dlmf.nist.gov/25.4)

原权与齐次模型间需逐项保留四类修正：小分母轴上的截断、$s/q=1$ 处的平滑、$|h|\le H$ 的频率帽，以及完整分子和的 $q>L$ 下限。将后一项换成光滑下限 $\chi(q)$ 时，在原正半轴积分里可以单列修正 $-2P(0)\sum_v (1-\chi(bv))\mu(v)/v$，在 $b\ge2L$ 时该项为零。其他三类误差目前只有待复核的点态量级预算。按 $\delta_D=D/Q$、$\lambda=K/Q$ 估计，轴附近和折点附近的单频差分别可尝试用 $O(Q^{-2}\min(\delta_D^2,h^{-2}))$ 与 $O(Q^{-2}\min(\lambda^2,h^{-2}))$。这些点态预算直接对原卷积绝对求和仍达不到 $o(n)$，未作为冻结题的有效删项。

## 手动恢复断点

1. 从上篇式 (16)–(17) 和本篇 (A) 恢复。对齐两种 Kuznetsov 符号、连续谱测度常数及 Mellin 逆变换的符号，然后逐项核定 (B)–(C)。
2. 保持原截断权和相对符号，先把下限修正与另外三类几何修正写成精确差，再判断哪些能结合真实 $C_n(n+m)$ 作次线性估计。
3. 将剩余零频、冻结弧边界修正和上一步的有符号和合并。原命题仍开放。已完成的有限 Lean 核验覆盖相邻弧行列式、长度上界、两条斜权差分、矩匹配及连续三角积分换元。最近一次的静态守卫、公理清单和精确有理数复核保留在上篇末尾。[连续换元 Lean 源码](Type2ContinuousFareyWeight.lean) · [研究接续检查点](README.md)
