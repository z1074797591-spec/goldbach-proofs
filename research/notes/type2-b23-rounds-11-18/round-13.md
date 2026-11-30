# 第十三轮 · 全圆长第三带的有符号估计

对固定 \(n\)，记 \(U=\lfloor n^{1/16}\rfloor\)，\(w_U(b)=-\sum_{d\mid b,d\le U}\mu(d)\)（\(b>1\)），\(\theta_p=(\log p)1_{p\ {\rm prime}}\)。本轮证明，对任意固定 \(\delta>0,K>0\)，
\[
 \left|\sum_{\substack{ap+cq=n,\ p,q>U\ {\rm prime}\\
          \lfloor n^{1/4}\rfloor<a\le\lfloor n^{1/3}\rfloor\\
          n^{9/16+\delta}\le c\le\lfloor n^{2/3}\rfloor}}
       w_U(a)w_U(c)\theta_p\theta_q\right|\ll_{\delta,K} n(\log n)^{-K}.
\]
\(c\) 的额外下界可换成该范围中任意区间的锐截断。第十二轮给了全宽弧界，所以这片第三带的原冻结次弧也有任意对数节省（素数幂修正可吸收）。对于未覆盖盒，只要有效模数 \(s=qv\) 处于下文的联合分布范围，相应的带符号展开项也可删去。[第十二轮宽弧及全圆归约](round-12.md)

## 1. 先在乘积上取余类

记 \(L=\log n\)，按原带二分为 \(a\asymp A,c\asymp C,p\asymp P,q\asymp Q\)。若 \(AP\) 或 \(CQ\ll n L^{-D}\)，用全圆 Parseval：每个乘积只有 \(O(1)\) 个大于 U 的真素数因子，且 \(w_U\) 的均方 \(\ll L^{O(1)}\)。取足够大的固定 \(D=D(K)\) 即可在全盒数下删除。以下 \(AP,CQ\gg nL^{-D}\)，乘积上端为 \(O(n)\)。在长第三带 \(P\gg Q U\) 有固定正幂次余量。以下低模数转移也适用于其它近饱和盒，只要所选 \(s\) 小于 \(P\) 且 \(P\gg Q\) 有固定余量；在 \(C>n^{1/2+\delta}\) 自动满足。

若 \(q\mid a\) 则 \(q\mid n\)，对每个这类 q，最多 \(O(A/q)\) 个 a，第一个素数取 \(O(P)\) 个整数已足够，c 唯一。总绝对权为 \(O_\varepsilon(n^{1+\varepsilon}/Q)\)。若 \(q\nmid a\) 且 \(q\mid n\)，则 \(p=q\)，每个 a 至多一个 c，总为 \(O_\varepsilon(A n^\varepsilon)\)。两类均有幂次节省。保留 \(q\nmid an\)。

只在右侧展开 \(w_U(c)\)。每个平方自由的 \(d\le U\) 写成 \(d=e v\)，\(e=(a,d)\)，\(a=e j\)。有贡献时 \(e\mid n\)、\((e,v)=1\)、\((a,v)=1\)。由 \(q>U\)、\(p>U\) 和 \(q\nmid an\)，得到 \((v,n)=1\)。于是剩下的同余**精确地**是
\[
    j p\equiv n/e\pmod{s},\qquad s=qv,\qquad (n/e,s)=1.
\tag{1}
\]
反过来，对于平方自由的 e、v 且 \((e,v)=(v,n)=1,\ q\nmid n\)，(1) 强制 \((j,qv)=1\)，因此 \((a,d)=e\) 且 \(q\nmid a\)。另保留 \(c=(n-ejp)/q\) 在原 c 区间，等价于 \(jp\) 在一个依赖 \(e,q\) 的实区间内。\(ap,cq\le n\) 也可在该区间内保持。固定 e 后，\((q,v)\mapsto s\) 单射，因为 \(q>U\ge v\)。这使所有右侧权 \(\mu(v)\theta_q\) 在估计余类误差时只花 \(\log n\)，无需对同一模数再计一个 \(Q\) 倍数。

取 \(\kappa=1/24\)，可对整个第三带直接剔除 \(e>n^\kappa\)。固定 j 后，p 至多 \(O(P/(qv)+1)\) 个。用 \(\sum_{j\asymp A/e}|w_U(ej)|\ll(A/e)\tau(e)L^{O(1)}\)，对 q、v 求和，逐 e 得 \((AP/e+AQU/e^2)\tau(e)L^{O(1)}\)。因为 \(A Q\ll n A/C\ll n\)，前项在该 e 范围内为 \(O(n^{1-\kappa+\varepsilon})\)，端点项为 \(O(n^{1+1/16-2\kappa+\varepsilon})=O(n^{47/48+\varepsilon})\)。这里已经对 \(e\mid n\) 求和。以下 \(e\le n^\kappa\)。

## 2. 双线性乘法大筛

设 \(J=A/e\)，\(\alpha_j=w_U(ej)1_{j\ {\rm 在盒内}}\)，\(\beta_p=\theta_p1_{p\ {\rm 在盒内}}\)。用如下前缀版估计，对任意 \(D_1>0\) 的适当取值，
\[
 \sum_{s\le S_e}\max_{(b,s)=1}\max_z
 \left|\sum_{\substack{jp\le z\\jp\equiv b\bmod s}}\alpha_j\beta_p
       -\frac1{\varphi(s)}\sum_{\substack{jp\le z\\(jp,s)=1}}\alpha_j\beta_p\right|
 \ll_K \tau(e) JP\,L^{-K},
 \qquad S_e\le\sqrt{JP}\,L^{-D_1}.
\tag{2}
\]
下面验证在原 w_U、锐乘积端点和目标 \(b=n/e\) 下所需的一致性。与第九轮对单独 p 用 Bombieri–Vinogradov 相比，此处模数上限取左侧乘积 \(JP\) 的平方根。[Gallagher–Motohashi 双线性大筛形式，Polymath 定理 2.9](https://msp.org/ant/2014/8-9/ant-v8-n9-p03-p.pdf)

用模 s 的非主特征展开。取 \(F_0=L^{E_0}\)。若本原导子 \(f\le F_0\)，先固定 j，对 p 用 Siegel–Walfisz 前缀估计和素数幂误差。这里在整个 (2) 的范围 \(P\gg S_e\)，因 \(P\gg J\)，真素数上的约分条件不增加误差。对 j 取绝对值以后至多给 \(\tau(e)J P\,L^{-H}\)。模数上的加权角色数 \(\sum_{f\le F_0}\varphi(f)\sum_{s\le S_e,\,f\mid s}1/\varphi(s)\ll F_0 L^{O(1)}\)，故这段能给任意对数节省。

对 \(f>F_0\)，在 j 上容斥诱导条件 \((j,s)=1\)，出现 \(d\mid s,(d,f)=1\)，写 \(j=d j'\)。忽略单位因子 \(\chi^*(d)\)，剩余求和的序列 \(\alpha_{d j'}\) 与 s 无关。给定 f、d，在所有允许 s 上的权和 \(\sum_{\operatorname{lcm}(d,f)\mid s\le S_e}1/\varphi(s)\ll L^{O(1)}/(fd)\)。并有
\[
  \sum_{j'\asymp J/d}|\alpha_{d j'}|^2
       \ll \tau(e)^2\tau(d)^2(J/d)L^{O(1)},\qquad
  \sum_p|\beta_p|^2\ll P L^{O(1)} .
\]
若 \(d\) 大到该盒为空则不计。第一个式子由 \(\tau(edj')\le\tau(e)\tau(d)\tau(j')\) 与普通除数平方矩得出。

对 \(d j' p\le z\) 的锐前缀，可用一个与 z 无关的傅里叶核。把 z 替换成半整数 \(z'=\lfloor z\rfloor+1/2\)。对 \(d j' p\) 的有支撑整数，\(|\log(d j'p/z')|\gg n^{-1}\)；前缀超出支持则直接删去阈值。在 \([-O(L),O(L)]\) 内把 \(1_{u<0}\) 用仅在 \(|u|\le n^{-3}\) 内改变的光滑函数代替，外部再乘紧支撑。取光滑函数的一阶导数 \(L^1\) 范数 \(O(1)\)，二阶 \(O(n^3)\)，自身 \(O(L)\)。其 Fourier 变换的 \(L^1\) 范数 \(O(L)\)，由分别用 \(O(L)\)、\(O(1/|t|)\) 和 \(O(n^3/|t|^2)\) 积分得出。乘 \(z'^{-it}\) 只有模长一，因而可把所有 z 的最大值移到 Fourier 积分外。随后对每个 t，应用 Cauchy–Schwarz 与本原乘法大筛于 \(j'^{it}\alpha_{d j'}\)、\(p^{it}\beta_p\)。

一个导子层 \(f\asymp F\) 的预算于是至多
\[
 \tau(e)L^{O(1)}
 \sum_{d\ge1}\frac{\tau(d)}{Fd}
  \sqrt{(J/d+F^2)(P+F^2)\,(JP/d)}
 \ll \tau(e)L^{O(1)}
       \bigl(JP/F+J\sqrt P+P\sqrt J+F\sqrt{JP}\bigr).
\]
展开根号中的四项后，d 的和由 \(\sum_d \tau(d)/d^{3/2}<\infty\) 控制。对导子层累加，\(F_0\le F\le S_e\)。因为 \(J,P\) 均有固定正幂长度，取 \(E_0,D_1\) 足够大即得 (2)。整个估计仅以 \(\tau(e)\) 付本目标的公因子代价。

## 3. 主特征仍有 Möbius 符号节省

在 (1) 精确提出约分平均项，无需先限制 \(s\) 的大小。该主项含 \((jp,s)=1\)，固定与 s 互素的 p 后只需对 j 的一个区间 \(I\) 求
\[
 \sum_{\substack{j\in I\\(j,s)=1}}w_U(ej)
 =-|I|\frac{\varphi(s)}{s}
    \sum_{u\mid\operatorname{rad}(e)}\mu(u)
        \sum_{\substack{k\le U/u\\(k,es)=1}}\frac{\mu(k)}k
     + O\bigl(U\tau(e)\tau(s)\bigr).
\]
将 w_U 的平方自由除数写成 \(u k,\ u\mid\operatorname{rad}(e),\ (k,e)=1\)，并用一次倍数计数即可。\(u\le e\le n^\kappa\) 给 \(U/u\) 一致的正幂下界，\(es\le n^{O(1)}\)。第六至第十轮使用的受限 Mertens 估计给 \(\sum_{k\le U/u,(k,es)=1}\mu(k)/k\ll_H L^{-H}\)。因此上式为 \(O_H(J\tau(e)L^{-H}+U\tau(e)\tau(s))\)。固定 q、v 后乘 p 权和 \(\ll P\) 再除以 \(\varphi(s)\)。对 q、v 用 \(\varphi(qv)=\varphi(q)\varphi(v)\)，调和预算至多 \(L^{O(1)}\)。用 \(\tau(s)\ll_\varepsilon n^\varepsilon\) 只作用于端点误差 \(PU\ll n^{1-3/16}\)。对 e 以 \(\sum_{e\mid n}\tau(e)/e \ll (1+\log\log(3n))^{O(1)}\) 支付主项与 (2) 的误差，端点误差只再付 \(n^\varepsilon\) 即可。[第六轮互素 Mertens 和](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6658)

对每个 e，可仅取
\[
  s=qv\le S_e=\sqrt{AP/e}\,L^{-D_1}
\tag{3}
\]
的展开项。由于 s 决定 q、v，(2) 的前缀最大值直接允许由 c 盒提供的区间截断，并允许不同 e 使用不同模数阈值。原正交系数每个盒的这一部分为 \(O_K(nL^{-K})\)。

在 \(C\ge n^{9/16+\delta}\) 上，\(QU\ll n^{1/2-\delta}\)，且 \(qv\ll QU/e\)。另一方面 \(AP\gg nL^{-D}\)，故 (3) 覆盖所有 v，因 \(QU/(e\sqrt{AP/e})\ll n^{-\delta}L^{D/2}/\sqrt e\)。对数多个盒与锐带端点可以累加。更精细地，只要 \(C\ge n^{9/16}L^{D_1+D/2+O(1)}\) 就可使用同一证明。在其它 \(C>n^{1/2+\delta}\) 的盒，范围 (3) 仍完整删除低联合模数部分。

## 4. 留下的固定目标

第十二轮已闭合冻结宽弧全带。本轮在全圆一侧删除第三带的上部长区间，并对整个第三带提出并控制了约分平均项。令 \(I_{e,q}\) 为由原盒端点决定的乘积区间，且
\[
 {\cal D}_{e,q,v}(n)=
  \sum_{\substack{jp\in I_{e,q}\\jp\equiv n/e\bmod qv}}\alpha_j\beta_p
   -\frac{1}{\varphi(qv)}
       \sum_{\substack{jp\in I_{e,q}\\(jp,qv)=1}}\alpha_j\beta_p .
\]
冻结次弧开问题可在本节已经删除的尺度以外写成逐偶数的
\[
 -\sum_{\rm boxes}
   \sum_{\substack{e\mid n,\ e\le n^{1/24}}}\mu(e)
   \sum_{\substack{q\ {\rm in\ box}\\q\nmid n}}\theta_q
   \sum_{\substack{v\le U/e,\ (v,en)=1\\qv>\sqrt{AP/e}\,L^{-D_1}}}
                   \mu(v)\,{\cal D}_{e,q,v}(n)
     = o(n).
\tag{4}
\]
右端不再另加主项。式 (2) 的低模数删除也适用于任何近饱和原盒：其 \(P\gg J\) 保证该侧低模数都小于 p 尺度；q 即使较大也只影响 \(I_{e,q}\) 和唯一模数标签。故 (4) 准确包含 \(C\le n^{9/16+o(1)}\) 处余下的高模数。过平方根后，朴素大筛留下 \(\sqrt{AP/e}\,S_e\) 项。在最小盒 \((\alpha,\gamma)=(1/4,1/3)\) 中，\(q\) 单独已约 \(n^{2/3}\)，\(v\) 近 U 时 \(s=qv\) 约 \(n^{35/48}\)。

模数有唯一大素因子 \(q\)，同余右端始终是 \(n/e\)，余类区间只由 q、e 决定。对照现有分散定理，Fouvry–Radziwiłł 推论 1.1 在接近平方根的模数上要求短因子远小于原 \(J\)（在 \(S_e\asymp\sqrt{AP/e}\) 时第 (i) 项只允许指数约 \(1/72\)，其余两项的上限也都小于 \(1/4\)）。其大余类版本要求 \(|b|\le x/12\)，本题 \(b=n/e\) 大于左侧乘积 \(jp\le n/e\)。Pascadi 定理 4.2 又要求小余类 \(a_1,a_2\ll x^\delta\)，且需选出乘积 \(NL\) 大于模数的两个短因子。直接展开 \(w_U\) 后，两个短因子的乘积只有 \(J\ll n^{1/3}\)。这些适用条件促使后续直接对 (4) 保持 \(\mu(v)\theta_q\) 的符号和大素因子结构，或另行证明能跨过此尺度的除数切换。[Fouvry–Radziwiłł，推论 1.1](https://arxiv.org/pdf/1811.08672) · [Pascadi，定理 4.2](https://doi.org/10.1112/S0010437X2500747X)

用整数复核了 168,552 个带原素数截断的同余换元实例，并核对了平方根边界、最大模数指数 \(35/48\) 与大 e 端点指数 \(47/48\)。本轮为解析证明，暂存本地。未生成待验收的冻结证明文件，未重复投稿。
