# Type-II 长因子的直接分散与真实权逐对下界

从原高导子线性和分出完整 Vaughan Type-II 项后，先对长因子 $u$ 分散，暂不完成左整数列。这个次序使异大素因子配对的零频精确为零，并能在全频结算共享导子因子、交叉公因子和近邻乘积。反向检验给出一列真实偶数目标，使剩余配对在各自完成 $u$ 求和后再取绝对值，总量仍至少为 $X^2/(T(\log n)^2)$ 的常数倍。下界使用实际截断 Möbius 权、Vaughan 权和原频带中的高导子。这里的正向预算逐个固定目标成立，反向检验才对目标取样。直接分散及下界使用经典 Vaughan 恒等式、初等筛计数和素数定理。[原高导子线性式 (2)](prime-dispersion-near-ratio-transport.md#1-用近等比素数做乘法差分) · [此前先完成左列的路线](prime-reciprocal-low-frequencies.md#6-type-ii-长因子再分散的完整零频)

## English summary

Disperse the long Vaughan factor before completing the left integer column. Write $b=jm$, $V=JM$, and $X\asymp VT$. The energy involves exact correlations $E_{i,i'}$ in $u$, with the original coefficients and unit masks. Equation (3) gives a full-frequency bound for pairs with large common or crossed divisors and for nearby $b$ values. The CRT factor (4) makes the whole zero frequency vanish for distinct large primes $q,q'$. In fact, every frequency divisible by either prime vanishes as well.

In the balanced box $J\asymp n^{1/4}$, $M\asymp T\asymp n^{3/8}$ and $Q\asymp n^{9/20}$, the sum of absolute values **after each full $u$ correlation** is at least a constant times $TV^2/(\log n)^2$ along infinitely many even targets. The pairs can be widely separated in $b$, in $q$ and in $b/q$, with small common and crossed divisors. They use the actual truncated Möbius and Vaughan weights, and $d>U/2$ makes $v=d$ the entire right prefix for each selected conductor. Restricting to coprime conductors, or first grouping all decompositions of each $b$, gives variants with additional logarithmic factors. The proof averages the count of simultaneous congruence hits over the even targets, then uses $T<Q$ to show that an individual simultaneous hit dominates the rest of that full pair correlation.

This rules out a fixed power saving by taking absolute values pair by pair in this dispersion. The signed estimate and the frozen lemma remain open. Equations (4), (6) and (7) are the principal steps for review.

## 1. 在原整数列上先分散

固定 $n,e\mid n$，令 $N=n/e,\ U=\lfloor n^{1/16}\rfloor,\ Y=U/e$。用原 $j\asymp J=A/e,\ q\asymp Q,\ p\asymp P$ 的近饱和盒。写 $s=qv,\ f=qd,\ d\mid v\le Y$，其中 $q>Y$ 为素数，$s$ 平方自由，只保留原高本原导子。令

$$
 \Pi_f(z;N)=\frac{1}{\varphi(f)}\sum_{\chi\bmod f}^{*}\chi(z)\overline{\chi(N)}.
$$

本原角色延拓为零以保留单位条件。采用先在物理和删去完整 Type-I 的 Vaughan 切点 $K$。代表盒可取 $K<n^{19/160-\delta}$。对实际 Type-II，以原恒等式的 $m\asymp M,\ u\asymp T$ 记两个因子，$MT\asymp P$，两者均大于 $K$。固定两因子在 Vaughan 恒等式中的权重方向。记 $V=JM,\ X=JP\asymp VT$，合并整数乘积 $b=jm\asymp V$。在替换成 von Mangoldt 权时所加入的素数幂和整除 $n$ 的底数按原线性误差结算。每行 $i=(j,m,q,v,d)$ 写成

$$
 C_i=\frac{(\log q)\mu(v)\mu(m)w_U(ej)}{\varphi(v/d)},\qquad
 H_i(u)=1_{(bu,s)=1}\Pi_f(bu;N),\qquad
 R_i(u)=W_i(u)H_i(u).
$$

其中 $W_i$ 是有界原窗，含 $j,mu,jmu$ 的限制和随 $q$ 移动的端点。所有 $W_i$ 支撑于同一 $u$ 区间，长 $O(T)$，并在支撑上满足 $N-bu\ne0$，来自右乘积远离零的原盒条件。若作 Poisson，可采用同一物理窗的平滑版。长侧权 $\beta(u)=\sum_{a\mid u,\,a>K}\Lambda(a)$ 对所有行共用，且 $0\le\beta(u)\le\log u$。Cauchy–Schwarz 把线性项的平方上界化为 $O(T(\log n)^2)\mathcal E$，其中

$$
 \mathcal E=\sum_u\left|\sum_i C_iR_i(u)\right|^2
       =\sum_{i,i'} C_i\overline{C_{i'}}\,E_{i,i'},\qquad
 E_{i,i'}=\sum_u R_i(u)\overline{R_{i'}(u)}.                  \tag{1}
$$

固定幂次节省的相关目标为 $O_\eta(n^{-\eta}TV^2)$，即 $O_\eta(n^{-\eta}X^2/T)$。允许对盒尺寸付固定常数与通常的 $n^\varepsilon$ 损失。[完整 Type-I 的原归约](prime-reciprocal-low-frequencies.md#5-代表盒及保留频段)

## 2. 共因子、近邻和精确零频

只需考虑满足 $(b,s)=(N,f)=1$ 的行，因为 $H_i$ 含单位掩膜和本原角色。对平方自由的 $a$，记 $H_a^*(u)=\sum_{i:a\mid f_i}|C_iR_i(u)|$。则

$$
 H_a^*(u)\ll_\varepsilon n^\varepsilon(V/a+1),\qquad
 \sum_a H_a^*(u)\ll_\varepsilon n^\varepsilon V.             \tag{2}
$$

证明时固定 $b$。写 $b=jm$ 仅付 $\tau(b)$，先对 $v/d$ 付 $\sum_{h\le Y}1/\varphi(h)\ll\log(2n)$。由于 $G=N-bu\ne0$，局部本原投影满足 $ |\Pi_\ell(bu;N)|\le 1_{\ell\mid G}+1/(\ell-1)$。对小平方自由导子求和，把指示部分的乘积 $z$ 放入 $z\mid G$，其余部分付相同的欧拉调和和，故总量为 $n^\varepsilon$。如果 $a$ 包含大素数，则 $q$ 已由 $a$ 固定。否则对 $q$ 的指示部分付 $\tau(|G|)$，常数部分付 $\sum_{q\asymp Q}1/(q-1)=O(1)$。保留 $a\mid f$ 上完整的因子后，每个 $b$ 的质量至多为 $n^\varepsilon |\Pi_a(bu;N)|$。该投影在非单位处为零，单位处绝对值至多 $n^\varepsilon(a,G)/a$。若 $(u,a)>1$，所有对应项为空。否则每个 $r\mid a$ 都给 $b$ 的一个剩余类。用 $ (a,G)=\sum_{r\mid a,\,r\mid G}\varphi(r)$ 对 $b$ 求和，得到第一界。第二界由 $a=1$ 的点态总质量和每行至多 $\tau(f_i)$ 个 $a$ 得到。

因此在 $u$ 求和以前，所有满足以下任一条件的配对都可以逐项取绝对值并删除

$$
 (f_i,f_{i'})\ge D_0,\quad (b_i,f_{i'})\ge D_0,\quad
 (b_{i'},f_i)\ge D_0,\quad |b_i-b_{i'}|\le H_0.
$$

其联合相关误差为

$$
 \ll_\varepsilon n^\varepsilon T V^2
 \left(D_0^{-1}+\frac{H_0+1}{V}\right).                      \tag{3}
$$

公因子界来自 $\sum_{a\ge D_0}H_a^*(u)^2$ 和 (2)。交叉界对固定一侧的 $b$ 先取其 $a\ge D_0$ 的除数，再用另一侧的 $H_a^*$。近邻界用上述每个 $b$ 的总质量 $O_\varepsilon(n^\varepsilon)$。共享 $q$ 对应选 $D_0\le\min q$，因而该部分在全部原余盒有幂次节省，无需对第一完成频率分段。用 $D_0=\min q$ 且只计共享 $q$ 时，平方预算是 $O_\varepsilon(n^\varepsilon TV^2(1/Q+1/V))$，在代表盒给 $O_\varepsilon(n^{31/40+\varepsilon})$ 的线性误差。

现对 (1) 的单对直接完成。周期为 $D=[s_i,s_{i'}]$。$D$ 平方自由。对每个 $\ell\mid f_i$ 的本原局部因子，在 $u\bmod\ell$ 上有准确式

$$
 H_{i,\ell}(u)=1_{u\equiv N\bar b\ (\bmod\ell)}
                -\frac{1_{u\not\equiv0\ (\bmod\ell)}}{\ell-1}.   \tag{4}
$$

在 $s_i/f_i$ 的素因子上只有单位掩膜。若 $\ell$ 只出现于一侧的本原导子，另一侧的局部因子为 1 或单位掩膜。乘积仍是 (4)，其完整均值为零。由 CRT，约定 $\widehat W(\xi)=\int W(t)e(-\xi t)\,dt$ 后，$E_{i,i'}$ 是 $\sum_k\widehat{W_i\overline{W_{i'}}}(k/D)\mathcal H_{i,i'}(k)$，其中归一周期系数

$$
 \mathcal H_{i,i'}(k)=\frac1D\sum_{u\bmod D}H_i(u)\overline{H_{i'}(u)}e(ku/D)
$$

在 $\ell\mid k$ 时精确为零。如果 $q\ne q'$，所有贡献频率同时满足 $q\nmid k,\ q'\nmid k$，特别是零频完全不存在。具体地，若 $\ell$ 只在行 $i$ 的导子中且 $k_\ell=k\overline{D/\ell}\bmod\ell\ne0$，局部因子为 $\ell^{-1}(e_\ell(k_\ell N\bar b)+1/(\ell-1))$，其中 $e_\ell(z)=\exp(2\pi iz/\ell)$。额外单位掩膜在这一素数上的作用已包含在 (4)。在 $s=f,\ s'=f'$ 且 $D\asymp F^2$ 的平衡盒中，相关的自然频段仍到 $D/T\asymp n^{13/20}$。

在 $V\gg Q$ 的盒中还能排除两种近邻。对固定行，若 $|q-q'|\le \sigma Q$，可用的 $q'$ 至多 $O(\sigma Q+1)$ 个，每个的总质量由 (2) 在 $a=q'$ 上控制。若 $|b/q-b'/q'|\le \sigma V/Q$，则对每个 $q'$ 把 $b'$ 限在长 $O(\sigma V)$ 的区间。证明 (2) 时已给出每个 $b'$ 上 $n^\varepsilon|\Pi_{q'}(b'u;N)|$ 的质量，所以在该区间求和得 $O_\varepsilon(n^\varepsilon(\sigma V/Q+1))$。累加 $q'$ 再乘固定侧的总质量，任一情形的完整相关预算均为

$$
 O_\varepsilon\left(n^\varepsilon TV^2
       \left(\sigma+Q^{-1}+Q/V\right)\right).                 \tag{3a}
$$

在代表盒 $V/Q\asymp n^{7/40}$，取 $\sigma=n^{-1/100}$ 就有幂次节省。

## 3. 实权的逐对绝对相关下界

**命题。** 在代表盒 $J\asymp n^{1/4},\ M\asymp T\asymp n^{3/8},\ Q\asymp n^{9/20},\ F\asymp n^{41/80}$，存在无穷多个偶数 $n$，使 (1) 中异 $q$、两侧导子公因子小于 $n^{1/100}$ 且 $|b_i-b_{i'}|>Vn^{-1/100}$ 的配对满足

$$
 \sum_{i,i'} |C_i C_{i'}|\,|E_{i,i'}|
       \gg \frac{TV^2}{(\log n)^2}.                            \tag{5}
$$

可在两侧 $d=v>U/2$ 的子族中取得 (5)，所以在这些导子上右侧完整的 $v/d$ 加总只有 $v=d$ 一项。可再要求 $(b_i,f_{i'}),(b_{i'},f_i)<n^{1/100}$。每个计入下界的配对的 (1) 已在 $u$ 上完整求和。采用平滑实窗时，它只含 §2 所述的非零频。

**选盒。** 以 $x\to\infty$ 取 $e=1$、$n$ 为 $[x,9x/8]$ 内偶数。把 $j,m,u,q$ 分别取在

$$
 [2,9/4]x^{1/4},\quad [1/4,5/16]x^{3/8},\quad
 [1/2,9/16]x^{3/8},\quad [1,9/8]x^{9/20}.
$$

令 $j,q$ 为素数，$m$ 为平方自由整数。取固定短导子集合 $\mathcal D$ 为 $[5/8,3/4]x^{1/16}$ 内的奇平方自由 $d$，并要求 $\sum_{\ell\mid d,\,\ell\text{ prime}}1/\ell\le C_0$，$C_0$ 是足够大的绝对常数。这个集合有 $\gg x^{1/16}$ 个元素。事实上奇平方自由整数在固定相对长度区间有正密度，由 $\mu^2$ 展开即得。该互反和在区间上的总量 $O(x^{1/16})$，因为可交换求和并用 $\sum_\ell1/\ell^2<\infty$。该限制一并保证 $\varphi(d)/d\gg1$ 和 $\prod_{\ell\mid d}(1-1/(\ell-1))\gg1$。

取 $v=d$，于是对所有 $n\in[x,9x/8]$ 有 $U/2<d\le U$、$f=qd\asymp x^{41/80}\gg\sqrt n$。选入的 $j$ 位于第二带，$w_U(j)=-1$。并且 $jmu\in[x/4,x/2]$，所以若 $n\equiv jmu\pmod f$，则 $c=(n-jmu)/q\asymp x^{11/20}$ 是第三带整数，且 $d\mid c$。两个乘积都在近饱和区，且 $p=mu$ 在真正的 Vaughan 拆分里，满足 $m<u$、两因子均大于 $K$。窗可取锐盒，也可取在上述子区间恒为 1、稍外扩后仍在原带内的实光滑窗，支撑在一个长度 $O(T)<\min q$ 的 $u$ 区间。

**单行命中数。** 对每个 $d\in\mathcal D$，区间内与 $d$ 互素的平方自由 $m$ 至少有 $\gg M$ 个。展开平方自由条件后，主项是区间长度乘以 $\varphi(d)/d\prod_{\ell\nmid d}(1-\ell^{-2})$，误差 $O(\tau(d)\sqrt M)$。与 $d$ 互素的 $u$ 至少有 $\gg T$ 个。即使要求它在真实 $\beta$ 支撑上，也可只计带素因子 $T^{3/5}<\ell\le T^{7/10}$ 的 $u$。此素因子唯一，大于 $K$ 和 $d$ 的所有素因子。数余因子时，主项由素数倒数和在该段的正下界给出，累计误差 $O(\tau(d)T^{7/10})=o(T)$。选定行与 $u$ 后，$f$ 为奇数，且对 $n$ 的平均命中比例是 $1/f+O(1/x)\gg1/f$。命中时，$(n,f)=(jmu,f)=1$，两侧本原核的各个局部因子在命中点为 $1-1/(\ell-1)$。令 $S(n,u)$ 为符合上述范围且命中的行的 $\log q$ 加权数。于是对 $n,u$ 平均有

$$
 \frac{1}{\#\{n\}\,\#\{u\}}\sum_{n,u} S(n,u)
 \gg \frac{JM}{\log x}
          \left(\sum_q\frac{\log q}{q}\right)
          \left(\sum_{d\in\mathcal D}\frac1d\right)
 \gg\frac{V}{\log x}.                                         \tag{6}
$$

素数定理分别给出 $j$ 的 $J/\log x$ 个数下界和带 $\log q/q$ 的固定正质量。$u$ 的平均可在全区间上取得，未被选入的 $u$ 对应零计数。Jensen 不等式给每个目标平均的 $\sum_u S(n,u)^2\gg TV^2/(\log x)^2$。去掉共享 $q$、大交叉公因子和近邻项，只损失 (3) 的 $O(n^{-\eta}TV^2)$（例如先取小 $\varepsilon$，再用 $D_0\asymp n^{1/100}, H_0\asymp Vn^{-1/100}$）。这是因为每个命中核都有常数绝对下界，命中行的 $|C_i|=\log q$。

同样可要求 $|q-q'|>Q n^{-1/100}$ 和 $|b/q-b'/q'|>(V/Q)n^{-1/100}$。从 Jensen 给出的平均中再扣除这两类配对时，(3a) 给同样的幂次误差。

**从一次命中到整对相关。** 对保留的一对行，如果同一个 $u_0$ 同时命中，则它在共同区间内是唯一的。事实上 $q$ 和 $q'$ 各自给 $u$ 一个剩余类，而区间长度小于二者。所有 $u\ne u_0$ 在两侧的 $q$ 局部绝对值各至多 $1/(q-1)$ 和 $1/(q'-1)$。小导子局部均至多 1。两窗在 $u_0$ 为 1，其余处绝对值至多 1。因此

$$
 E_{i,i'}\ \ge\ c_0-O(T/Q^2)\ \ge\ c_0/2                  \tag{7}
$$

对充分大 $x$ 成立，其中 $c_0>0$ 是上述局部乘积的绝对常数下界。同一对至多计一次。把扣除后的 $\sum_u S(n,u)^2$ 用 (7) 转成逐对绝对相关，再取一个达到平均量级的偶数 $n\in[x,9x/8]$。取互不重叠的区间即得所述序列。此外，由 (2) 得逐对绝对和至多 $O_\varepsilon(x^\varepsilon TV^2)$。把这个上界与区间平均下界比较，并把上界中的指数取为 $\varepsilon/2$，则对每个 $\varepsilon>0$，充分大的每个 $[x,9x/8]$ 至少有 $\gg_\varepsilon x^{1-\varepsilon}$ 个偶数达到 (5) 的固定常数倍量级。

**合并同一整数乘积的版本。** 若进一步只取素数 $m$，则 $b=jm$ 在原第二带内只有一个可作 $j$ 的除数。因为 $m>n^{1/3}$ 且 $b>n^{1/3}$，剩下的非平凡除数只有素数 $j$。因此把所有原 $j,m$ 分解合并后，此子族的行系数仍相同。数 $m$ 时多损失一个 $\log n$，故合并后的逐对下界为 $\gg TV^2/(\log n)^4$。

**互素导子版本。** 若只取该区间内的素数 $d$，则 (6) 的最后一项改为 $\gg V/(\log x)^2$。同样的证明给出 $\gg TV^2/(\log n)^4$。由于 $q,d$ 处于不同尺度，删除 $(f,f')\ge n^{1/100}$ 已排除所有共享素因子。同时要求 $m$ 为素数时，合并整数乘积、限制互素导子后的下界为 $\gg TV^2/(\log n)^6$。

## 4. 结论的适用范围

在代表盒 $TV^2\asymp n^{13/8}$。式 (5) 排除了此完成顺序下，对真实宽间距余项在整对 $u$ 求和后使用三角不等式、仍企图得到固定幂次节省的路线。这个障碍在去掉整对零频之后仍然存在。下界允许对数级节省，也允许不同配对、不同导子或不同原盒之间的有符号抵消。原冻结积分的有符号大小仍待确定。直接分散余项中，需要把一部分实际 $j,m,d,q$ 权留在同一个有符号平均内，或者建立足够强、可跨盒累计的对数节省。

有限核验覆盖 216 组带单位掩膜的 CRT 频谱消失、90 组同时命中与整对相关、96 组公因子计数恒等式，以及代表尺度和窗端点的有理数比较。渐近上下界依据正文中的解析证明。[Vaughan 恒等式的相关原始用法](https://arxiv.org/abs/1301.6372)
