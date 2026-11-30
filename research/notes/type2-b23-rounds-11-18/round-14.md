# 第十四轮 · 双向除数切换与平方根尺度

本轮从第十三轮的固定目标余类误差出发，证明两项归约。第一，原高模数误差中在大素数因子 \(q\) 上为主特征的部分，即使 \(qv>\sqrt{AP/e}\)，仍有任意对数节省。第二，在原全圆系数上进行双向 Vaughan 分拆，切换到另一侧乘积的余类分布，可以消去两侧的 Type-I 项及两者的交叉项。对任意固定小 \(\eta>0\)，所得等价的全圆有符号系数中，两个实际素数因子都 \(\ll_\eta n^{1/2+\eta}\)，对应的两个合数因子都 \(\gg_\eta n^{1/2-\eta}\)。原命题仍需估计这个有符号系数。[第十三轮高模数误差](round-13.md#4-留下的固定目标)

2026-11-30 16:46（北京时间）回读，冻结题和父格均未证、未解决，受信索引仍为 6,227 个模块。上游 \(\texttt{7c8c923a}\) 与此前一致。最近讨论中未发现本题的逐偶数高模数估计。既有审核沿用原入口。[冻结题](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [父格](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3) · [受信索引](https://www.goldbach.tech/verified-imports.json)

## 1. 高模数只需在大素因子上取非主特征

记 \(L=\log n\)、\(U=\lfloor n^{1/16}\rfloor\)、\(J=A/e\)、\(N_0=n/e\)。沿用第十三轮的 \(e\mid n,\ e\le n^{1/24}\)、\(s=qv\)、\((v,en)=1\)、\(q\nmid n\)，以及只依赖 \(e,q\) 的区间 \(I_{e,q}\)。这里 \(m=jp\)，权为 \(w_U(ej)\theta_p\)；\(\theta_p=(\log p)1_{p\ {\rm prime}}\)。因为 \(v\le U<q\)，可用精确恒等式
\[
\begin{split}
 1_{m\equiv N_0\bmod qv}
   -\frac{1_{(m,qv)=1}}{\varphi(qv)}
={}&1_{m\equiv N_0\bmod v}
       \left(1_{m\equiv N_0\bmod q}-\frac{1_{(m,q)=1}}{q-1}\right)\\
  &+\frac{1_{(m,q)=1}}{q-1}
       \left(1_{m\equiv N_0\bmod v}-\frac{1_{(m,v)=1}}{\varphi(v)}\right).
\end{split}
\tag{1}
\]
第二行对应模 q 的主特征与模 v 的非主特征。保留 \(\mu(v)\) 及原高模数截断 \(qv>S_e\) 后，它的贡献仍为 \(O_K(nL^{-K})\)。具体地，已处理长第三带可先删去，因而可在 \(C\le n^{9/16+\delta_0}\) 考虑固定小 \(\delta_0\)。近饱和盒内 \(q\gg J\) 有固定幂次余量。移去第二行的 \(1_{(m,q)=1}\) 时，仅 \(p=q\) 受影响。对 \(v\) 用 \(U/e\) 个整数的上界，对 q 用 \(\sum_{q\asymp Q}\theta_q/(q-1)\ll1\)，单盒代价 \(\ll_\varepsilon n^\varepsilon A U\)，其中已可累计 \(e\mid n\)。余下内和由第十三轮式 (2) 对 \(v\le U\) 直接控制。该式的最大前缀误差允许区间 \(I_{e,q}\) 随 q 变化，也允许只取 \(v>S_e/q\)。乘 q 的调和权并求和 e 与各盒，即得任意对数节省。由 (1)，未解部分可只保留模 q 的非主特征，模 v 上仍保留原同余和原 Möbius 符号。

## 2. 双线性余类分布的对称版本

以下给除数切换所需的版本。设 \(c'=c/g\asymp H=C/g\)，\(q\asymp Q\)，两尺度均有固定幂次下界。左权 \(\alpha_{c'}=w_U(gc')\) 保留盒的锐端点，右权 \(\beta_q\) 只支撑在 \((q,n)=1\)，并有 \(|\beta_q|\ll \tau_k(q)L^k\)（固定 k）。假定对任意固定 \(E,K\)，模数 \(s\le n^{O(1)}\) 的每个诱导自 \(1<f\le L^E\) 的非主特征 \(\chi\)，均有
\[
 \max_z\left|\sum_{q\le z}\beta_q\chi(q)\right|\ll_{E,K} Q L^{-K}.
\tag{2}
\]
记 \(Z=H Q\)。对每个固定 \(B_0,K\)，选足够大的 \(D\)，则在 \(S\le\sqrt Z L^{-D}\) 上，
\[
 \sum_{s\le S}\tau(s)^{B_0}
  \max_{\substack{(b,s)=1\\z}}
  \left|\sum_{\substack{c'q\le z\\c'q\equiv b\bmod s}}\alpha_{c'}\beta_q
    -\frac1{\varphi(s)}
         \sum_{\substack{c'q\le z\\(c'q,s)=1}}\alpha_{c'}\beta_q\right|
 \ll_{B_0,K}\tau(g) Z L^{-K}.
\tag{3}
\]
这里 \(\beta\) 可以为与 n 互素的 von Mangoldt 权，也可以为与 n 互素的 Type-I 权。后一种权为有限个形如 \(\sum_{b h=q,b\le D_0}\lambda_b F(h)\) 的和，\(F(h)=1\) 或 \(\log h\)，\(|\lambda_b|\ll\tau_k(b)L^k\)，且 \(D_0\le Qn^{-\varepsilon_0}\) 有固定余量。对前者，(2) 由 Siegel–Walfisz 以及删去整除 \(sn\) 的素数幂给出。对后者，先固定 b，在 h 上容斥 \((h,sn)=1\)，对每个本原非主特征用完整周期为零及一次分部求和，给 \(O(f L^{O(1)}\tau(sn)D_0)\)。因 \(D_0/Q\) 有固定幂次节省，这也满足 (2)。

为核对 (3) 在合数 \(\beta\) 上的适用性，将第十三轮的证明在两侧都做诱导互素容斥。固定本原导子 \(f\asymp F_0\)，容斥变量 \(d_1,d_2\mid s\) 与 f 互素，保留权重
\[
 \sum_{f[d_1,d_2]\mid s\le S}\frac1{\varphi(s)}
       \ll \frac{L^{O(1)}}{f[d_1,d_2]}.
\]
双列的平方均值分别由 \(\tau(g)^2\tau_k(d_1)^2 (H/d_1)L^{O(1)}\) 和 \(\tau_k(d_2)^2(Q/d_2)L^{O(1)}\) 控制，可增大 k。用第十三轮的对数傅里叶分离处理乘积的锐前缀，再用本原乘法大筛，一个导子层的预算至多
\[
 \tau(g)L^{O(1)}
 \sum_{d_1,d_2\ge1}
  \frac{\tau_k(d_1)\tau_k(d_2)}
       {F_0[d_1,d_2]}
  \sqrt{(H/d_1+F_0^2)(Q/d_2+F_0^2)\,\frac{HQ}{d_1d_2}}
 \ll\tau(g)L^{O(1)}
       (Z/F_0+H\sqrt Q+Q\sqrt H+F_0\sqrt Z).
\]
最弱的 \((d_1,d_2)\) 权为 \(1/([d_1,d_2]\sqrt{d_1d_2})\)。写 \(d_1=d x,d_2=d y,(x,y)=1\)，得到 \(d^{-2}(xy)^{-3/2}\)，含固定阶除数权仍可绝对求和。小导子由 (2) 处理，取 \(D\) 足够大后即得无 \(\tau(s)^{B_0}\) 的版本。为加该权，按 \(\tau(s)\le L^E\) 分段。对余下模数用 Shiu 界，其适用于约分等差类上整段 \(m=c'q\asymp Z\) 的非负除数函数 \(\tau_{k+1}(m)\)。这里 \(\sum_{c'q=m}|\alpha_{c'}\beta_q|\ll \tau(g)\tau_{k+1}(m)L^k\)，因此单个模数的最大偏差 \(\ll \tau(g)Z L^{O(1)}/s\)。再用 \(\sum_{s\le S}\tau(s)^{B_0+j}/s\ll L^{O_{B_0,j}(1)}\)，例如先固定 \(j=1\) 再把 E 取大。这证明 (3)，且对模 s 的最大元允许后续选 \(b=n/g\)。[双线性大筛，Polymath 定理 2.9](https://msp.org/ant/2014/8-9/ant-v8-n9-p03-p.pdf) · [Shiu 的原始上界](https://geodesic.mathdoc.fr/item/JRAM_1980__313_152201/)

## 3. 切换到另一侧乘积以消掉 Type I

沿用四个原盒 \(a\asymp A,c\asymp C,p\asymp P,q\asymp Q\)，且 \(AP,CQ\gg nL^{-D_0}\)。设一侧 p 的权是单个 Type-I 和
\[
        I(p)=\sum_{\substack{b h=p\\b\le Z_1}}\lambda_b F(h),
\]
其中 \(F=1\) 或 \(\log\)，\(\lambda_b\) 满足上述除数上界。可附加 \((p,n)=1\)。另一侧 q 用第 2 节的 \(\beta_q\)，已经附加 \((q,n)=1\)。若
\[
                 A Z_1\le n^{1/2-\epsilon_1}
\tag{4}
\]
有任意固定正余量 \(\epsilon_1\)，则该全圆盒的有符号系数为 \(O_{\epsilon_1,K}(n L^{-K})\)。对换两侧同样成立。这里控制模数的是另一侧乘积 \(CQ\) 的平方根。

若 p 有互素截断，先限制 \((b,n)=1\)，再在 h 上容斥 \(d\mid (h,n)\)，令 \(h=d h'\)。若无截断取 \(d=1\)。对 \(d>n^{\epsilon_1/4}\)，给定 \(a,b,d\) 时用 \(h'\asymp P/(bd)\) 枚举，给定 \(h'\) 后 \(cq=n-a b d h'\) 的每个正整数有 \(\ll_\varepsilon n^\varepsilon\) 个带权分解。若有项，\(P/(bd)\gg1\)，所以每组 \(\ll_\varepsilon n^\varepsilon P/(bd)\)。在 a、b 和 \(d\mid n\) 上求和为 \(O_\varepsilon(n^{1-\epsilon_1/4+\varepsilon})\)。

于是 \(t=a b d\ll n^{1/2-3\epsilon_1/4}\)，且 \(t h'+c q=n\)。由于 \((q,n)=1\)，有项必有 \((q,t)=1\)，故 \((c,t)=g=(t,n)\)。令 \(c=g c'\)、\(s=t/g\)。切换得到
\[
                    c'q\equiv n/g\bmod s,\qquad(n/g,s)=1.
\tag{5}
\]
原 p 盒只要求 \(c'q\) 位于某个依赖 \(a,b,d,g\) 的区间。\(F(d h')\) 作为 \(c'q\) 的函数在该区间上总变差及上界 \(\ll L\)，因此一次 Abel 求和便可使用 (3)。固定 t 后，所有 \(a,b,d\) 的外权绝对和 \(\ll \tau_k(t)L^{O(1)}\)（可增大 k），所以可先求模数误差，再乘相应除数权。若 \(g>n^\kappa\)，其中 \(0<\kappa<1/32\) 固定，则直接数 \(cq\equiv n\bmod t\) 的整数 \(cq\)（每个整数带权分解数为 \(n^{o(1)}\)），上界 \(\ll_\varepsilon n^{1+\varepsilon}/t\)。对 \(t\) 为 \(g\) 倍数及 \(g\mid n\) 求和，得 \(O_\varepsilon(n^{1-\kappa+\varepsilon})\)。

对 \(g\le n^\kappa\)，式 (5) 的模数 \(s\le O(AZ_1 n^{\epsilon_1/4}/g)\) 处于 \(\sqrt{(C/g)Q}\) 以下有固定幂次余量。应用 (3)，再用 \(\tau_k(g s)\le\tau_k(g)\tau_k(s)\)，对 g 的预算为 \(nL^{-K}\sum_{g\mid n}\tau_k(g)^{O(1)}/g\)。最后一个和只花固定次 \(\log\log n\)，可提高 K 支付。

约分主项还需使用 c 的原符号。固定 q 后，对 \(c'\) 的原区间用第十三轮的互素前缀界
\[
 \max_{I}\left|\sum_{\substack{c'\in I\\(c',s)=1}}w_U(gc')\right|
 \ll_K (C/g)\tau(g)L^{-K}+U\tau(g)\tau(s).
\]
这里 \(I\) 走 c' 盒的子区间，\(g\le n^\kappa\) 保证 \(U/g\) 有正幂下界。上式也允许乘 \(F(d h')\)，只再花 \(O(L)\)。乘 \(\sum_q|\beta_q|\ll Q L^{O(1)}\) 并除以 \(\varphi(s)\)，主项首段对 t、g 的和仍是 \(nL^{-K}\) 乘带除数权的调和和。端点段至多 \(O_\varepsilon(Q U n^\varepsilon)\)，因为每个 g 的模数和为 \(\sum_s \tau(s)^{O(1)}/\varphi(s)\ll L^{O(1)}\)，再对 \(g\mid n\) 付 \(n^\varepsilon\)。\(Q U\ll n U/C\) 有固定幂次节省。以上给出了保留原锐端点的 Type-I 删除。

## 4. 把两个素数因子同时缩到平方根尺度

用 \(B(f,g)\) 记原盒的全圆系数，其中 p、q 权分别为 f、g，两个原 \(w_U\) 均保留（此处 B 是双线性泛函）。可给原来两个素数加上 \((pq,n)=1\)，误差为 \(O_\varepsilon(n^{15/16+\varepsilon})\)：若素数 \(p\mid n,p>U\)，则 \(cq\) 在长度 n 的区间中为 p 的倍数，每个 \(cq\) 与 \(n-cq\) 的带权分解数至多 \(n^\varepsilon\)。对 \(p\mid n,p>U\) 求和，q 侧同理。原两侧由 \(\theta\) 换成 \(\Lambda\) 的素数幂误差沿用第一轮。

取 \(0<\delta<1/100\)，令 \(Y=n^\delta\)、\(X_2=n^{1/2-2\delta}/A\)。整数截断取下整。对 \(\Lambda(p)\) 使用
\[
 \Lambda=\Lambda_{\le Y}
       +\underbrace{\mu_{\le X_2}*\log
                    -\mu_{\le X_2}*\Lambda_{\le Y}*1}_{I_2}
       +(\mu_{>X_2}*1)*\Lambda_{>Y}.
\tag{6}
\]
由 \(\Lambda=\mu*\log,\ \log=\Lambda*1\) 可直接推出该式。p 的原近饱和盒远大于 Y。\(I_2\) 的短因子 \(\le X_2Y\)，满足 \(A X_2Y=n^{1/2-\delta}\)。标记 \(R_2(p)=\sum_{b\ell=p,\ \ell>Y}w_{X_2}(b)\Lambda(\ell)\)，其中 \(w_{X_2}=\mu_{>X_2}*1\)，自动 \(b>X_2\)。所有权都保留与 n 互素的掩膜。若 \(C\le n^{1/2-3\delta}\)，右侧同理用 \(X_3=n^{1/2-2\delta}/C\) 得 \(I_3,R_3\)；否则右侧直接取 \(I_3=0,R_3=\Lambda\)，原 q 已 \(\ll n^{1/2+3\delta}\)。

两侧一起展开时，显式恒等式为
\[
 B(\Lambda,\Lambda)
  =B(R_2,R_3)+B(I_2,\Lambda)+B(\Lambda,I_3)-B(I_2,I_3).
\]
最后三项都由第 3 节处理。交叉项的另一侧是带互素截断的 Type-I，满足第 2 节 (2)，故无需用 \(R_2\) 或 \(R_3\) 的小导子性质。各切点留固定余量，共计对数多个盒，累计仍有任意对数节省。

在 \(R_2\) 中，\(p=b\ell\)，故 \(\ell\ll n^{1/2+2\delta}\)、\(a b\gg n^{1/2-2\delta}\)。右侧同理或直接由 \(C>n^{1/2-3\delta}\) 得 \(q\ll n^{1/2+3\delta}\)。把新 \(\Lambda(\ell),\Lambda(r)\) 恢复为真素数权也有幂次节省：固定一个 \(\ell>Y\) 的真素数幂，另一边的乘积在模 \(\ell\) 的一个类，解的绝对权和 \(\ll_\varepsilon n^{1+\varepsilon}/\ell\)。因为各乘积的原分解重数及所带 Möbius 绝对权均为 \(n^{o(1)}\)。而 \(\sum_{\ell>Y,\ \ell\text{ 为真素数幂}}\Lambda(\ell)/\ell\ll Y^{-1/2}L^{O(1)}\)。由此，剩余算式可写成
\[
 \sum_{\substack{(a b)\ell+(c d)r=n\\
                  \ell,r\ {\rm prime},\ (\ell r b d,n)=1}}
 w_U(a)w_U(c)\,w_{X_2}(b)w_{X_3}(d)\,\theta_\ell\theta_r
\tag{7}
\]
并将原盒的尺度和乘积截断应用于 \(p=b\ell,\ q=d r\)，此时这两个乘积允许为合数。右侧未分拆的盒解释为 \(d=1,\ w_{X_3}(d)\) 由单位点质量替代。取 \(3\delta<\eta\)，(7) 中两个素数均 \(\ll n^{1/2+\eta}\)，两个外侧合数因子均 \(\gg n^{1/2-\eta}\)。量词仍是逐个 n，且 (7) 与原冻结结论等价到已量化的 \(o(n)\) 误差。[Vaughan 恒等式，Heath-Brown 原文](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/D6C21FF61C1489E5856AA5ED276CB0A9/S0008414X00033307a.pdf/prime-numbers-in-short-intervals-and-a-generalized-vaughan-identity.pdf)

## 5. 新系数中的短素数子区与剩余障碍

若两侧均分拆，可继续精确估计 (7) 的低 \(\ell r\) 子区。设有效素数的盒上端为 \(E_2,E_3\)，取固定 \(\zeta>0\)。只要
\[
             AC X_2 X_3 E_2 E_3\le n^{1-\zeta},
\tag{8}
\]
整块 (7) 有任意对数节省。这允许按 \(\ell,r\) 取对数多个盒。对固定 \(a,c,\ell,r\) 记 \(A_0=a\ell,C_0=cr,h_0=(A_0,C_0)\)。\(h_0\mid n\) 才有解。原盒给 b、d 两个区间，整数解 \(b=b_0+(C_0/h_0)j,\ d=d_0-(A_0/h_0)j\)，j 的实区间长 \(\mathcal H\le n h_0/(A_0 C_0)\)。展开 \(w_{X_2}(b),w_{X_3}(d)\) 为短 μ 相乘。相应 \(v\le X_2,z\le X_3\) 必与 n 互素。若 \((v,C_0)=(z,A_0)=(v,z)=1\)，则 \(v\mid b,z\mid d\) 选出模 \(vz\) 的唯一 j 类；否则原纤维为空。在 \(\ell_0\mid n\) 的素因子上，\((bd,n)=1\) 的局部允许比例与 v、z 无关，记其积为 \(\mathcal P\in[0,1]\)。若某条线性形式恒为零则纤维为空；其余每个素数排除至多两类。由 CRT 和容斥，计数为 \(\mathcal H\mathcal P/(vz)+O(3^{\omega(n)})\)。Mertens 给
\[
 \sum_{\substack{v\le X_2\\(v,n C_0)=1}}\frac{\mu(v)}v
       \sum_{\substack{z\le X_3\\(z,n A_0 v)=1}}\frac{\mu(z)}z
       \ll_K L^{-K},
\]
因为 \(X_3\ge n^{\delta}/2\)。主项对 \(h_0\mid n\) 分组后只付调和和：\(\ell,r\) 与 n 互素，故 \(h_0\mid(a,c)\)。原 \(w_U\) 的倍数类绝对平均用 \(\tau(h_0)L^{O(1)}\) 控制，连同两素数的加权调和和给 \(O_K(nL^{-K})\)。容斥误差为 \(O_\varepsilon(n^\varepsilon A C X_2 X_3 E_2 E_3)\)，由 (8) 支付。

余下可同时从第 1 节的模 q 非主误差和式 (7) 两个精确入口研究。Pascadi 的行列式定理 5.3 与 Dong–Robles–Zeindler 定理 1.3 在等尺度上只允许两列带任意算术权，另一对变量需光滑。式 (7) 中四个变量均带真实算术权；简单展开外侧 Möbius 后，需平滑的变量长度又会缩短。OpenAI 的两点 Chowla 预印本处理固定非比例仿射式上的普通相关，也没有提供这里随 n 变化的反射目标和真素数权。因此这两类输入尚未结算 (7) 的其余尺度。[Pascadi 定理 5.3](https://arxiv.org/html/2611.34917v1#S5.SS3) · [Dong–Robles–Zeindler 定理 1.3](https://arxiv.org/html/2601.00292v3) · [两点 Chowla 预印本](https://github.com/openai/math/tree/main/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026)

## 6. 精确到对数因子的平方根截断

下述版本消除 (4) 中的固定幂次余量，并把第 4 节的平方根邻域缩到固定次对数。此处在 Type-I 转移之前允许 p、q 与 n 有公因子。固定 \(t=a b\)，令 \(g=(t,n)\)。有 \(c q\equiv n\bmod t\) 时，设
\[
        d=(q,t),\quad d\mid g,\quad g_0=g/d,\quad
        q=d q',\quad c=g_0 c',\quad s=t/g .
\]
由于 \((q',t/d)=1\)，有 \((c,t/d)=(n/d,t/d)=g_0\)。除以 g 后得到
\[
                c'q'\equiv n/g\bmod s,\qquad (q',g_0)=1 .
\tag{9}
\]
反过来，(9) 的右端为约分类，故 \((q',s)=1\)，与额外的 \((q',g_0)=1\) 合起来强制 \((q,t)=d\)，恢复原同余。这是无遗漏、无重复的 g、d 分层。

仍以 \(g>n^\kappa\) 的整数乘积计数删去大 g。对 \(g\le n^\kappa,d\mid g\)，两列是
\[
   w_U(g_0 c'),\qquad \beta(dq')1_{(q',g_0)=1},
   \qquad c'\asymp C/g_0,\quad q'\asymp Q/d .
\]
它们的乘积尺度为 \(CQ/g\)。当 \(\beta=\Lambda\)，\(d=1\) 的小导子用普通 Siegel–Walfisz 与删去整除 \(g_0s\) 的素数幂；\(d>1\) 时，只有以整除 d 的同一个素数为底的幂有权，且总前缀权 \(O(L^2)\)。当 \(\beta\) 为支持短因子 \(b_1\le D_0\) 的 Type-I 权，固定短因子 \(b_1\) 后，条件 \(b_1\mid d q'\) 化为 \(q'=(b_1/(b_1,d))j\)。对 j 的本原非主特征做完整周期求和和互素容斥，逐短因子预算 \(f n^\varepsilon L^{O(1)}\)。从而只要 \(D_0\le Qn^{-\epsilon_0}\) 且 \(\kappa<\epsilon_0/2\)，就满足 (2) 在 \(Q/d\) 尺度的版本。大导子用第 2 节双容斥，归一系数额外只花 \(\tau(d)^{O(1)}\)。约分主项改以 \(g_0\) 代替 g，对 c' 的受限 Mertens 前缀照用。对 \(d\mid g\) 求和只增加 \(\tau(g)^{O(1)}\)，最终仍按 g 的调和和结算。

因此无互素截断的 Type-I 传递在
\[
                   A Z_1\le c_1\sqrt{CQ}\,L^{-D}
\tag{10}
\]
成立，\(c_1\) 为固定小正数，D 随所需节省选定。事实上 \(s\ll A Z_1/g\le\sqrt{CQ/g}\,L^{-D}\)，并无第 3 节对 h 的大公因子容斥代价。右侧对称。原 \(AP,CQ\gg nL^{-D_0}\) 时，取
\[
  Y=L^{J_0},\qquad X_2=\sqrt n/(A L^{J_1}),\qquad
  X_3=\sqrt n/(C L^{J_1}),
\]
选 \(J_1>J_0+D+D_0/2+O(1)\)。\(X_3<L^2\) 时右侧直接保留原 \(\Lambda(q)\)，已有 \(q\ll \sqrt n L^{J_1+2}\)。其余情况两侧都用 (6)，三项 Type-I 传递全由 (9)–(10) 控制；在需要 (2) 的交叉项中 \(D_0\) 所指的右短因子上限为 \(X_3Y\ll Q n^{-1/3}\)（相应左上限也有同样幂次余量）。原 p、q 盒均远大于 Y。

这次新余项没有对 b、d 的互素过滤。其真素数幂仍可删除，即使 Y 只长对数。对固定真素数幂 \(\ell\)，设 \(\mathfrak a=a b,\ m=(c d)r=n-\ell\mathfrak a\)，全部带权分解可由 \(L^{O(1)}\tau_k(\mathfrak a)\tau_k(m)\) 控制，k 固定。用 Cauchy–Schwarz 分开两者的平方和。令 \(g=(\ell,n)\)，则 \(m/g\) 在模 \(\ell/g\) 的约分类，且 \(\ell/g\ll\sqrt n L^{J_1+2}/g\ll (n/g)^{3/5}\)。由 Shiu 和普通除数矩，绝对总权为
\[
           \ll (n/\ell)\,\tau_k(g)\,L^{O(1)}.
\]
对 \(\ell\) 是素数幂，\(\tau_k(g)\ll L^{O(1)}\)。再用 \(\sum_{\ell>Y,\ \ell\text{ 为真素数幂}}\Lambda(\ell)/\ell\ll Y^{-1/2}L^{O(1)}\)，取 \(J_0\) 足够大即可。对有效素数 \(\ell\mid n,\ \ell>Y\) 可用同一估计与 \(\sum_{\ell\mid n,\ell>Y}\theta_\ell/\ell\le L/Y\) 删去，右侧同理。

综上，对任意指定 K，原系数与保留原盒的式 (7) 相差 \(O_K(n L^{-K})\)，其中只对两个有效素数保留与 n 互素的限制。两个实际素数均 \(\ll\sqrt n L^{O_K(1)}\)，两个合数因子均 \(\gg\sqrt n L^{-O_K(1)}\)。若进一步限制有效素数在 \([\sqrt n L^{-M},\sqrt n L^M]\)（M 固定），则 \(b/X_2,d/X_3\) 至多固定次幂的 L。可在这段精确地用
\[
                 w_{X_2}(b)=\sum_{\substack{j\mid b\\j<b/X_2}}\mu(b/j)
\]
以及另一侧的同式。此时两个新 Möbius 长序列的补因子只长对数，适合将补因子固定后研究行列式的有符号统计。有效素数显著小于平方根的区间也仍待控制，不能凭该互补式推及全带。

## 7. 新余项仍需两种符号抵消

平方根截断后，即使有效素数都小于 \(n^{1/2-\epsilon_2}\)（某个固定 \(\epsilon_2>0\)），逐项绝对权也可能至少为线性。具体取 \(Z\to\infty\)，限制 \(n\in[Z,3Z/2]\)，\(a,c,d\) 为奇素数，其对数尺度区间（以 Z 为底）分别为
\[
  [13/48,7/24],\qquad [3/8,19/48],\qquad [1/5,11/50].
\]
正贡献再取 b 为奇素数、尺度 \([1/4,13/48]\)。负贡献取 \(b=u v\)，u、v 分别为奇素数且尺度在 \([1/8,31/240]\)、\([2/15,11/80]\)。两个区间不交，故这种 b 的分解唯一。两种情形的 b 都超过 \(X_2\)，d 超过 \(X_3\)，而 \(u,v<X_2\)。这些不等式在第 4 节的任意 \(0<\delta<1/100\) 或第 6 节的对数切点下都有固定余量。原带 a、c 端点有固定余量，两侧都实际分拆，且有 \(w_U(a)=w_U(c)=w_{X_3}(d)=-1\)。b 为素数时 \(w_{X_2}(b)=-1\)，b 为上述半素数时 \(w_{X_2}(b)=+1\)。

给定 \(a,b,c,d\)，选奇素数 \(\ell,r\) 使 \(ab\ell,cd r\in[Z/2,3Z/4]\)。这给偶数 \(n=ab\ell+cd r\)。此处 \(\ell\) 的尺度介于 \(7/16+o(1)\) 与 \(23/48+o(1)\)，r 介于 \(1-19/48-11/50+o(1)\) 与 \(17/40+o(1)\)。两者尺度分离，且不会整除 n；b、d 也与 n 互素，因为其素因子与另一侧的三个素数尺度分离。\(b\ell,d r\) 是原可计入的 p、q 位置，且两边乘积均与 n 同阶。由素数定理，对固定 \(a,b,c,d\)，有效素数的 \(\sum\theta_\ell\theta_r\gg Z^2/(abcd)\)。由素数 Mertens 和，a、c、d 的加权调和和有常数下界，b 侧两种选法的调和和也都有常数下界（半素数方案用两个素数区间的调和和相乘）。故在 \(n\in[Z,3Z/2]\) 的偶数中，正质量和负质量各自合计都为 \(\gg Z^2\)。各自沿无穷多个偶数至少为线性。因而除数切换和平方根截断降低了尺度，却仍需在累加前保留符号。

同时核对了 Li 的 2026 年新结果。定理 1.4 接近平方根的 Type-II 估计要求固定非零余类，其两列另有粗糙性和模数分解条件。这里余类 \(n/g\) 随 n 到达乘积尺度，两个新合数因子也带原指定除数与截断 Möbius 权，不能直接使用该结果。[Li，定理 1.4](https://arxiv.org/abs/2611.29075)

用有理数复核了 295,880 个 CRT 投影值，用整数复核了 279,312 个非互素除数切换情形和 21,600 个短纤维局部密度，并以素数赋值核对了 105,360 个 Vaughan 恒等式系数。正、负质量下界的尺度不等式也通过精确有理数核对。这些检查针对有限算式，解析证明见上。2026-11-30 17:00（北京时间）再次回读，冻结题和父格仍开放，十个旧审核均无评论及采纳答复。
