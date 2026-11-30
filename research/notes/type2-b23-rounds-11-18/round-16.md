# 第十六轮 · 中尺度导子投影与本原 Kloosterman 和

对固定目标 \(n\) 的平滑盒 \(s x+t u_1\cdots u_j=n\)，本轮把第十五轮的非零 Poisson 余项改写为一个大导子投影。若 \(g=(s,n)\)、\(Z=T\prod_i M_i\)，则有效模数是 \(m=s/g\)。在任意固定 \(K>0\) 下，可删除本原导子 \(1<f\le\sqrt{Z/g}(\log n)^{-D}\) 的全部贡献，误差为 \(O_K(n(\log n)^{-K})\)，其中 \(D\) 依赖 \(K\) 和盒的固定参数。主特征与第十五轮消去的完全零频一致到幂次误差。结论包含名义模数 \(s\asymp n^{2/3}\) 的中尺度盒。剩下的大导子和在附带除数权的模数上仍需抵消。[第十五轮第 7 节](round-15.md#7-任意固定列数的零频统一消去)

## 1. 假设和结论

记 \(L=\log n\)，\(e(z)=e^{2\pi i z}\)。研究盒的有符号系数为
\[
B_n=\sum_{sx+t\prod_{i=1}^j u_i=n}
 \alpha_s\beta_t F_0(x)\prod_{i=1}^j F_i(u_i),\qquad j\ge2.
\tag{1}
\]
范围依次为 \(s\asymp S,t\asymp T,x\asymp X,u_i\asymp M_i\)。正数盒允许固定倍数的二分区间。\(F_i\) 为紧支撑光滑权，任意固定阶的尺度归一导数为固定次 \(L\)。假设 \(X,M_i\ge n^\xi\)（\(\xi>0\) 固定），\(SX,Z\) 与 \(n\) 相差至多固定次 \(L\)，且两列满足 \(|\alpha_s|,|\beta_t|\ll L^{C}\tau_k(\cdot)\)。其中 \(\alpha_s\) 有第十五轮式 (5) 的结构，含原 \(w_U(a)=\sum_{d\mid a,d>U}\mu(d)\)，\(U=\lfloor n^{1/16}\rfloor\)。\(s,t\) 的区间端点可以保留在系数内。\(n\) 逐点固定，所需常数对盒及其端点一致。下文将 \(F_i\) 的固定阶导数常数和盒参数视为已固定。

任选 \(0<\rho<\xi/10\)。可先限制在 \(g=(s,n)\le n^\rho\)、\(D_2(s)=\prod_p p^{\lfloor v_p(s)/2\rfloor}\le n^\rho\)、\(|\alpha_s|\le L^{B}\)。对每个 \(K\) 选足够大的 \(B,D\) 后，(1) 等于第 2 节定义的特征展开中满足
\[
       f>\sqrt{Z/g}\,L^{-D},\qquad f\mid m=s/g
\tag{2}
\]
的贡献，加 \(O_K(nL^{-K})\)。截去 \(D_2(s)>n^\rho\) 是为后续本原和保留一个结构条件，低导子估计本身也适用于未作这一截断的盒。\(D_2(s)\le n^\rho\) 时，\(f\) 中所有指数至少为二的素数幂之积至多为 \(n^{3\rho}\)。

## 2. 精确的非互素分层

在 (1) 消去 \(x\)，留下 \(t\prod_i u_i\equiv n\pmod s\) 以及光滑权 \(F_0((n-t\prod_i u_i)/s)\)。先取 \(d_0=(t,s)\)，再按 \(u_1,\ldots,u_{j-1}\) 的顺序，取
\[
 q_{-1}=s,\qquad d_i=(u_i,q_{i-1}),\quad q_i=q_{i-1}/d_i\ (0\le i<j),\qquad u_0=t.
\]
依次除以 \(d_i\) 后，除过的变量在后续模数上都是单位。因此 \(d_0\cdots d_{j-1}\mid g\)。最后一个变量满足 \((u_j,q_{j-1})=d_j=g/(d_0\cdots d_{j-1})\)。写 \(q_j=m=s/g\)、\(v_i=u_i/d_i\)，原同余等价于
\[
 \left(v_i,q_i\right)=1\ (0\le i\le j),\qquad
 \prod_{i=0}^j v_i\equiv n/g\pmod m,
 \qquad d_0\cdots d_j=g .
\tag{3}
\]
反向由 \((v_i,q_i)=1\) 恢复每一步的精确公因子，再乘回 \(g\) 恢复原同余。于是这些层无遗漏且无重数。模 \(m=1\) 时约分同余自动成立，特征展开只有主特征。

在每个层内，对 (3) 使用模 \(m\) 的特征正交。令 \(f\mid m\) 为 \(\chi\bmod m\) 的本原导子。该项带有 \(\overline{\chi(n/g)}/\varphi(m)\) 和各变量的 \(\chi(v_i)\)。额外的互素掩膜可写作 \((v_i,q_i/m)=1\)。当固定 \(g,d_0,\ldots,d_j\) 时，各 \(q_i/m\) 已固定。因 \(f\) 可远小于 \(m\)，这里的导子截断和按原 (s\) 大小切分会覆盖不同项。

## 3. 异常模数及主特征

按 \(r=sx\) 归组原整数和，\(r\) 与 \(n-r\) 的绝对分解权各由固定阶除数函数乘固定次 \(L\) 控制。若 \(g>n^\rho\)，便在 \(r\) 中强制某个 \(d\mid n,d>n^\rho\) 整除。若 \(D_2(s)>n^\rho\)，则 \(r\) 是某个 \(d^2\) 的倍数且 \(d>n^\rho\)。取点态除数界并求和，两个集合各为 \(O_\varepsilon(n^{1-\rho+\varepsilon})\)，分别使用 \(\sum_{d\mid n,d>n^\rho}1/d\ll\tau(n)n^{-\rho}\) 和 \(\sum_{d>n^\rho}d^{-2}\ll n^{-\rho}\)。对于 \(|\alpha_s|>L^B\)，以 \(L^{-B}|\alpha_s|^2\) 控制被删权，归组后用 Cauchy–Schwarz 与普通除数矩，得到 \(O(nL^{C_1-B})\)，\(C_1\) 与 \(B\) 无关。

固定 \(s,t\)，令 \(h=(s,t)=d_0\mid n\)。记 \(W(\boldsymbol u)=F_0((n-t\prod_i u_i)/s)\prod_i F_i(u_i)\)。在第 2 节一个固定 \(d_1,\ldots,d_j\) 层的主特征中，把各坐标的互素整数和替换为密度乘积分，所得系数为
\[
 \frac1{\varphi(m)}\prod_{i=1}^j\frac{\varphi(q_i)}{q_i d_i}
                  \int_{\mathbb R^j} W(\boldsymbol u)\,d\boldsymbol u .
\tag{4}
\]
这个密度可在每个 \(u_i\) 的一个模 \(q_0=s/h\) 完整周期上算出。分层后各 \(v_i\) 的周期长度 \(q_0/d_i\) 都是 \(q_i\) 的倍数，每个非主特征在完整的单位组上和为零。把 (4) 对各层求和，就得到模 \(q_0\) 的乘积同余解数除以 \(q_0^j\) 乘积分，恰为第十五轮的完全零频。

在保留的 \(g\le n^\rho\) 上，用互素容斥与一维求和积分比较，逐个坐标替换。每次替换误差为 \(O(\tau(q_i)L^{O(1)})\) 乘其余坐标的长度。这里 \(M_i/d_i\gg n^{\xi-\rho}\)，且 \(W\) 的混合归一导数也为固定次 \(L\)，由 \(SX,Z\) 的假设得到。因此固定一层的误差至多
\[
 \ll_\varepsilon \frac{n^\varepsilon}{\varphi(m)}
       \prod_i \frac{M_i}{d_i}\sum_i\frac{d_i}{M_i}.
\]
对 \(s,t\) 和层求和，使用 \(1/\varphi(m)\ll_\varepsilon g n^\varepsilon/S\) 及 \(d_i/\prod_{ell=1}^j d_\ell\le1\)，得到 \(O_\varepsilon(n^{1+\rho-\xi+\varepsilon})\)。

为在第十五轮的零频结论中使用原 \(\alpha_s\) 的倍数前缀，先恢复异常 \(s\) 的积分密度。整个零频密度绝对值至多 \((h/s)\tau_j(s)L^{O(1)}\prod_i M_i\)，由第十五轮式 (12) 的逐层密度界可得。对 \(|\alpha_s|>L^B\) 再用 \(L^{-B}|\alpha_s|^2\) 和倍数类除数矩，按 \(h\mid n\)、\(h\mid s,t\) 求和，得到 \(O(nL^{C_2-B})\)。对前两个异常集合同时在 \(s\) 上施加 \([h,d]\mid s\) 或 \([h,d^2]\mid s\)，得到 \(O_\varepsilon(n^{1-\rho+\varepsilon})\)。恢复后的零频由第十五轮第 7 节给 \(O_K(nL^{-K})\)。故限制后的主特征同样有任意对数节省。

## 4. 平方根以下的全部非主导子

固定 \(g,d_0,\ldots,d_j\)。将 \(F_0((n-z)/s)\) 在正变量 \(z=t\prod_i u_i\) 上作 Mellin 分离。先乘一个在本盒 \(z/Z\) 范围上为一的紧支撑光滑函数。其 Mellin 核在 \(s\) 上有统一界 \(L^{O_A(1)}(1+|\omega|)^{-A}\)，因为 \(SX\gg nL^{-O(1)}\) 且 \(Z\ll nL^{O(1)}\)。分离后每个 \(v_i\) 只另乘 \(v_i^{i\omega}\)，可把常量相位并入核。对于绝对值估计先用核的统一上界再对 \(\omega\) 积分。将 \(v_0,\ldots,v_{j-1}\) 合成一个卷积列，\(v_j\) 留作一个平滑列，它们的长度分别为
\[
 R=\frac{T\prod_{i<j,,i\ge1}M_i}{d_0\cdots d_{j-1}},\qquad
 V=\frac{M_j}{d_j},\qquad RV=Z/g=:Z_g .
\]
两列均 \(\gg n^{\xi-\rho}\)。若记两列为 \(A_b,C_v\)，则 \(|A_b|\ll L^{O(1)}\tau_k(d_0)\tau_{k+j}(b)\)，\(C_v\) 为带 Mellin 相位的平滑权。\(q_i/m\) 引入的额外互素条件都可纳入固定列的定义。卷积列乘模 \(m\) 的特征，已经等价于每个原变量分别乘该特征。

先考虑 \(1<f\le L^{J_0}\)。对平滑列中与 \(m\) 互素的限制做容斥，重标后按模 \(f\) 的完整周期求和并作部分求和。每个导子为 \(f>1\) 的项至多 \(\tau(m)f L^{O(1)}(1+|\omega|)\)。每个 \(m\) 上这些特征的数目至多 \(\tau(m)L^{J_0}\)，而卷积列的总质量 \(\ll_\varepsilon Rn^\varepsilon\)。按 \(m\asymp S/g\) 使用 \(1/\varphi(m)\) 的调和预算，再对各 \(g\mid n\) 和约分选择求和。由于 \(R\le Z/M_j\)，小导子总量为 \(O_\varepsilon(n^{1-\xi+\varepsilon}L^{O(J_0+1)})\)。\(J_0\) 固定且可以任意提高。

其余按导子箱 \(f\asymp F\) 估计。由模 \(f\) 的本原特征 \(\chi_*\) 诱导的模 \(m\) 的和，可在两列分别展开 \(1_{(b,m)=1},1_{(v,m)=1}\)。对应容斥变量 \(d,e\mid m\) 与 \(f\) 互素，否则 \(\chi_*\) 直接给零。重标 \(b=db',v=ev'\) 后，固定 \(d,e,f\) 可先在 \(m\) 上求权，因 \(f[d,e]\mid m\) 而有
\[
 \sum_{m\asymp S/g\, :\ f[d,e]\mid m}\frac{|alpha_{gm}|}{\varphi(m)}
       \ll \frac{L^{B+O(1)}}{f[d,e]} .
\tag{5}
\]
这里的截断 \(|\alpha_{gm}|\le L^B\) 已由第 3 节在原和中支付。盒端点、\((s,n)=g\) 和平方因子截断都允许在 (5) 内保留。通过 (5)，剩余两个序列只依赖固定的 \(d,e,g,d_i,\omega\)。其平方范数分别 \(\ll (R/d)\tau_k(d_0)^2\tau_{k+j}(d)^2 L^{O(1)}\) 和 \(\ll (V/e)L^{O(1)}\)，由普通除数矩得出。空支撑直接略去。

对本原特征施行 Cauchy–Schwarz 和乘法大筛，导子箱上界为
\[
 \begin{aligned}
 &\tau_k(d_0) L^{C_3(B)}\sum_{d,e\ge1}
 \frac{\tau_{k+j}(d)}{F[d,e]}
   \sqrt{(R/d+F^2)(V/e+F^2)RV/(de)}\\
 &\hspace{12mm}\ll \tau_k(d_0) L^{C_3(B)}
   \left(\frac{Z_g}{F}+\frac{Z_g}{\sqrt V}+\frac{Z_g}{\sqrt R}
                          +F\sqrt{Z_g}\right).
 \end{aligned}
\tag{6}
\]
最弱的容斥分母是 \([d,e]\sqrt{de}\)。写 \(d=h'a,e=h'b\)、\((a,b)=1\)，它化为 \(h'^2(ab)^{3/2}\)，带固定阶除数权仍绝对收敛。乘法大筛的 \(f/\varphi(f)\) 权至少为一，故 (6) 可用无此权的上界。\(C_3(B)\) 独立于 \(J_0,D\)。[Montgomery–Vaughan 的乘法大筛](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf)

在 \(L^{J_0}\ll F\ll\sqrt{Z_g} L^{-D}\) 上，(6) 第一项与末项分别节省 \(L^{J_0}\) 与 \(L^D\)，其余项由 \(R,V\) 的正幂长度给出幂次节省。导子箱数为 \(O(L)\)，\(d_i\) 分配数以及权 \(\tau_k(d_0)\) 均可并入固定阶除数权。剩下的 \(g\) 预算是 \(\sum_{g\mid n}\tau_c(g)^C/g\ll(\log\log n)^{O(1)}\)。该界由 Euler 折积和把素数分在 \(p\le L^2\) 及其补集得到。先选 \(B\) 支付异常项，再选 \(J_0,D\) 支付 (6) 与盒数。合并主特征和异常项，证明 (2)。证明仅用 \(n/g\) 为约分类，绝对值估计没有给它增加固定移位或大小条件。

## 5. 剩余本原和的双频公式

在 (2) 的项内，把两列光滑因子同时对本原导子 \(f\) 完成。固定 Mellin 参数与第 2 节的分层，重新记所选两个变量为 \(v_1,v_2\)。对其 \((v_i,q_i)=1\) 展开容斥，令 \(v_i=e_i z_i\)，\(e_i\mid q_i,(e_i,f)=1\)。设 \(H_i(z_i)\) 为相应光滑权，长度为 \(M_i/(d_i e_i)\)。其余变量的约分乘积记为 \(b\)，保留其原权和互素掩膜。若 \((b,f)=1\)，本原 Poisson 公式给
\[
 \sum_{z_i}H_i(z_i)\chi_*(z_i)
      =\frac{\tau_f(\chi_*)}{f}
         \sum_{k_i\ne0}\widehat H_i(k_i/f)\overline{\chi_*(k_i)},\qquad
 \tau_f(\chi_*)=\sum_{z\bmod f}\chi_*(z)e(z/f).
\tag{7}
\]
两个频率都必须与 \(f\) 互素。每个原实变量可按 \(|k_i|\le n^\varepsilon f d_i e_i/M_i\) 截断，Mellin 参数先用足够阶衰减截到 \(|\omega|\le n^{\varepsilon/4}\)，其余部分有任意幂次尾差。这样截取只用于继续估计，(7) 本身是精确式。

置 \(K_f(z)=S(1,z;f)\)，\(z\) 在单位组上，并令
\[
 K_f^*(z)=\frac1{\varphi(f)}
              \sum_{\chi_*\bmod f}^{*}\tau_f(\chi_*)^2\overline{\chi_*(z)}.
\]
于是固定 \((s,g,d_i,f,e_i,b)\) 后，两列完成的核是
\[
 \frac{\varphi(f)}{\varphi(m) f^2}
    \sum_{k_1k_2\ne0\, :\, (k_1k_2,f)=1}
        \widehat H_1(k_1/f)\widehat H_2(k_2/f)
        K_f^*\!\left((n/g)k_1 k_2\,\overline{b e_1 e_2}\bmod f\right).
\tag{8}
\]
式 (8) 外面仍有带符号的 \(\alpha_s\)、原 \(\beta_t\)、容斥权及其余平滑权。\(b\) 的各因子与 \(m\) 互素的条件仍保留。用 \(\tau_f(\chi)^2=\sum_{z\in(\mathbb Z/f)^\times}K_f(z)\chi(z)\) 与本原特征容斥，可把 \(K_f^*\) 写成精确的有限投影
\[
 K_f^*(x)=\sum_{l\mid f}\frac{\mu(f/l)\varphi(l)}{\varphi(f)}
       \sum_{z\in(\mathbb Z/f)^\times\, :\, z\equiv x\bmod l} K_f(z).
\tag{9}
\]
对 \(p^r\parallel f\)，设 \(c=f/p^r\)、\(x_p=x\bar c^{\,2}\pmod{p^r}\)。CRT 把 (9) 分解为局部乘积。当 \(r=1\)，该因子为 \(K_p(x_p)-1/(p-1)\)，因为 \(\sum_{z\in(\mathbb Z/p)^\times}K_p(z)=1\)。当 \(r\ge2\)，该因子为 \(K_{p^r}(x_p)\)，因为对每个单位类 \(z\bmod p^{r-1}\)，沿其 \(p\) 个提升的和为零。最后一项直接由加性指数在提升变量上的完整周期消去。这包含 \(p=2,r=1\) 给零的情形。由复合模数 Weil 界，\(|K_f^*(x)|\ll_\varepsilon f^{1/2+\varepsilon}\)。[Bettin–Chandee 附录 A 的复合模数 Weil 界](https://arxiv.org/pdf/1502.00769)

## 6. 中心盒的剩余区与单模数限制

在 \(j=2\) 的 (8) 内还有一个可删除范围。记 \(T'=T/d_0\)、\(V_i=M_i/(d_i e_i)\)。对固定 \(g,d_i,e_i\) 与导子箱 \(f\asymp F\)，若只取 \(0<|k_1k_2|\le H\)，有两条界
\[
 \ll_\varepsilon n^\varepsilon T' V_1V_2\frac{H}{\sqrt F},\qquad
 \ll_\varepsilon n^\varepsilon V_1V_2\sqrt{T'H}\quad(H,T'\ll F^2).
\tag{10}
\]
第一条用 (8) 的 Weil 界和 \(O(H\log(2H))\) 个频率对。每个 \(m\) 的 \(1/\varphi(m)\ll n^\varepsilon/m\)，\(f\mid m\) 至多 \(n^\varepsilon\) 个选法，两个 Fourier 权分别为 \(O(V_i L^{O(1)})\)。对 \(m\asymp S/g\) 的求和与归一模数抵消。

第二条回到 (7) 的本原特征和，保留两个频率的乘积。对整个导子箱取公共上界 \(|k_i|\le 2n^\varepsilon F/V_i\)，再按符号和二分长度切分。\(\widehat H_i(k_i/f)\) 的上界及在每个频率区间的全变差均为 \(\ll n^{O(\varepsilon)} V_i L^{O(1)}\)。上界用积分范数，全变差用 \(\partial_{k_i}\widehat H_i(k_i/f)\ll V_i^2 L^{O(1)}/f\) 与区间长度。两次部分求和后，留下按 \(|k_1 k_2|\le H\) 合成的长度至多 \(H\) 的序列，其系数由除数函数控制，平方范数 \(\ll H L^{O(1)}\)。各前缀端点通过积分保留，先用统一的偏导上界控制积分权，再在每组固定端点上使用大筛。\(|\tau_f(\chi_*)|^2=f\) 给额外系数 \(1/f\)。对 \(t'=t/d_0\) 的 \((t',m)=1\) 再展开一次容斥 \(d\mid m\)，重标后的长度为 \(T'/d\)，平方范数 \(\ll n^\varepsilon T'/d\)。在 \(m\) 上用 (5) 的 \(f d\) 倍数预算，额外的 \(e_i\mid q_i\) 只缩小这部分模数集合。于是大筛步骤至多
\[
 \frac{n^\varepsilon V_1V_2}{F^2}
 \sum_{d\ge1}\frac{\sqrt{(T'/d+F^2)(T'/d)(H+F^2)H}}{d}
 \ll n^\varepsilon V_1V_2\sqrt{T'H},
\]
其中 \(d^{-3/2}\) 可求和。所有小幂可按最终的 \(\varepsilon\) 选取。因 \(F^2\gg Z_g L^{-2D}\)、\(Z_g/T'=M_1M_2/(d_1d_2)\gg n^{2\xi-\rho}\)，第二条可用于 \(H\le T'n^{-\delta}\)。合并 (10)，可删除 \(|k_1k_2|\le n^{-\delta}\max(\sqrt F,T')\)。逐层的主预算 \(T' V_1V_2=Z_g/(e_1e_2)\)，两次容斥的调和和、\(g\mid n\) 和各盒累计后仍有幂次节省。

在 \(S\asymp n^{2/3}\)、\(T,M_1,M_2\asymp n^{1/3}\) 的典型盒，(2) 给出 \(m/f\ll n^{1/6}L^{D}/\sqrt g\)。当 \(g=d_i=e_i=1\) 且 \(f\asymp s\)，两列的自然双频长度仍各为 \(n^{1/3}\)。删除范围的频率积达到 \(n^{1/3-\delta}\)，当 \(F\) 靠近平方根时大于逐模数 Weil 使用的 \(F^{1/2}n^{-\delta}\)。最大尺度的自然频率积可到 \(n^{2/3+o(1)}\)，还需要估计长双频包。

在素数导子上，可以检验放弃双频乘积权的结构会损失多少。令 \(p\) 为奇素数、\(\mathcal T\subset (\mathbb Z/p)^\times\) 的大小为 \(J\)，并置 \(A_p(z)=K_p^*(z)/\sqrt p\)。由加性正交，\(\sum_z |A_p(z)|^2\asymp p\)，和在单位组上取值，并且 \(|A_p(z)|\le 3\)。确切地，未中心化时沿所有 \(z\bmod p\) 的平方和为 \(p(p-1)\)，去掉 \(z=0\) 减一，减去单位组均值再减少 \(1/(p-1)\)。取独立的随机符号 \(\varepsilon_t\)，对每个 \(z\) 考虑 \(Y_z=\sum_{t\in\mathcal T}\varepsilon_t A_p(z\bar t)\)。其二阶矩为 \(\sigma_z^2=\sum_t|A_p(z\bar t)|^2\)，四阶矩至多 \(3\sigma_z^4\)，故 \(\mathbb E|Y_z|\ge\sigma_z/\sqrt3\)。再用 \(\sigma_z\le3\sqrt J\) 以及 \(\sum_z\sigma_z^2\asymp pJ\)，得到 \(\mathbb E\sum_z|Y_z|\gg p\sqrt J\)。取一组达到该下界的符号，并取 \(|\eta_z|\le1\) 使 \(\eta_zY_z=|Y_z|\)，即有
\[
          \left|\sum_{t\in\mathcal T}\sum_z
                       \varepsilon_t\eta_z A_p(z\bar t)\right|\gg p\sqrt J .
\tag{11}
\]
在常见尺度 \(J\asymp p^{1/2}\)、\(M_1M_2\asymp p\)、\(m=f=p\) 的归一化下，允许任意独立有界权可给单模数 \(p^{3/4}\) 级，而逐模数达到线性总预算所需的尺度为 \(p^{1/2}\)。式 (11) 的权按该素数选择。它只约束把实际频率乘积权替成任意有界序列的逐模数方法。原问题仍保留由 \(\widehat H_1\widehat H_2\) 给出的乘积结构，以及跨 \(s\) 的原 Möbius 权。

## 7. 和原命题的关系及核对记录

第十二轮的原宽弧结论与第十五轮的已处理盒继续适用。对第十五轮两个中等光滑列的剩余盒，本轮得到 (2)、(8) 的精确入口。两侧都含原截断权时可以交换两侧，得到另一种等价入口。要同时限制两侧导子，需要另外证明两个投影在同一表达式中的组合，不能从两种单侧估计直接相乘。第十四轮在平方根附近的真实素数余项仍可作为独立路线，特别是两侧余因子都只有对数补因子的情形。[第十四轮平方根归约](round-14.md#6-精确到对数因子的平方根截断)

对于 (8) 中 \(j=2\) 的单位层，可检验一个跨模数的谱论入口。若 \(t\) 平方自由且 \((f,t)=(k_2 n,t)=1\)，CRT 给
\[
 S(k_1 t,k_2 n;ft)
     =\mu(t)S(k_1,k_2 n\bar t;f).
\tag{12}
\]
一般的 CRT 因子为 \(c_t(k_2 n\bar f)\)，上述条件使它等于 \(\mu(t)\)。在右边 \((k_1,f)=1\) 时，右侧 Kloosterman 和用变量伸缩化为 \(S(1,n k_1 k_2\bar t;f)\)。这个变换适用于 (9) 的未中心化和，在处理投影时还需带上各局部修正。正的自然频率箱中，谱论自变量 \(\sqrt{k_1 t\,k_2 n}/(ft)\) 与 \(\sqrt{n/(TM_1M_2)}\) 同阶，故在近饱和中心盒可处于常数尺度。此时第二整数指标 \(k_2 n\) 仍随目标增长，且模 \(ft\) 带有来自 \(f\mid m\) 与 \(\alpha_s\) 的约束。应用谱平均必须保留这两处结构。以每个 \(t\) 单独平均并替换所有系数为一般有界权，无法从式 (12) 本身推出所需节省。[Drappeau 的带等差模数 Kloosterman 估计](https://arxiv.org/abs/1504.05549)

核对了 Walsh 定理 1.1 的条件。它给固定非零移位的普通除数函数相关的首项，误差常数依赖移位。这里要求逐个增长的目标 \(n\)，带独立因子端点和 Möbius 符号，并需绝对 \(o(n)\) 误差。论文第 1.2.4 节的潜在统一范围也只提及 \(|h|\ll x^{1-\varepsilon}\)，因此该定理尚不能结算 (8)。原始冻结引理仍待证明。[Walsh，定理 1.1 及第 1.2.4 节](https://arxiv.org/html/2610.40439v1)

有限恒等式复核包括 \(1\le s\le10\)、至多三个平滑因子的 249,183 个公因子分层实例，同一范围 822 个局部密度实例，以及 \(2\le f\le60\) 的 1,101 个本原 Kloosterman 投影实例。投影核把两边写成有理系数多项式并对分圆多项式取余，检查了素数幂和混合模数。另用指数类的整数计数核对 (12) 所用的 CRT 乘法 4,880 次。解析估计为书面证明。2026-11-30 17:43（北京时间）读回任务台，冻结题与父格均为未证、未解决。本轮工作保存在本地研究档案。[冻结任务](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [父格](https://www.goldbach.tech/api/task?lemma=L-goldbach-frontier-type2-b2-b3)
