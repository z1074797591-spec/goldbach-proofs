# Type-II conductor budget / Type-II 导子求和

## Finite-sum theorem

The module [Type2ConductorBudget.lean](../../lean/Conjectures/Goldbach/Type2ConductorBudget.lean) uses Mathlib and has zero community dependencies. Suppose \(G,F,K\) are finite sets of integers, \(F,K\) are positive, and \(E_f\ge0\). Under the common cap \(gfk\le B\),

\[
\sum_{\substack{g\in G,\ f\in F,\ k\in K\\g>0,\ gfk\le B}}
       \frac{gf}{k}E_f
\;\le\; B|G|\left(\sum_{k\in K}k^{-2}\right)\left(\sum_{f\in F}E_f\right).
\]

Fixing \(f,k\), the auxiliary theorem `conductorRow_le` bounds the row before multiplying by \(E_f\). It uses at most \(\min(|G|,\lfloor B/(fk)\rfloor)\) entries, each at most \(B/k^2\). The energy may come from any nonnegative sequence. The gcd set can be thinned or restricted to a dyadic interval.

模数分解为 \(r=gfk\) 时，\(g\) 是公因子，\(f\) 是本原特征导子，\(k\) 是有效模数相对于导子的倍率。有限和保留整个限制 \(gfk\le B\)。固定 \(f,k\) 后，每一项的 \(gf/k\) 至多为 \(B/k^2\)，而 \(g\) 的选择数至多为 \(\min(|G|,\lfloor B/(fk)\rfloor)\)。主定理再对任意非负导子能量求和。

## Analytic application / 解析应用

The application concerns a fixed target \(n\) in the critical box of the Type-II \((2,3)\) cell. Write \(U=n^{1/16}\) up to rounding, \(A,C,B\asymp n^{1/3}\) and \(P,Q\asymp n^{2/3}\). In each band subtract the reduced-residue model
\(r\,{\bf1}_{(p,r)=1}/\varphi(r)\) from the prime log-weight. Use separable smooth box weights, allowing logarithmically smoothed product endpoints. For all \(r\le B\), the central arc about \(b/r\) has radius \(\min(w/r,T/n)\), where \(w\ll B\log^2 n/n\) and \(1\le T\le \exp(c\sqrt{\log n})\) for a sufficiently small absolute \(c>0\).

The signed, integrated product of the two prime errors over these central arcs is
\[
O_{K,\varepsilon}\!\big(n(\log n)^{-K}+n^{35/36+\varepsilon}\big).
\]
This is a pointwise statement in \(n\). Lean verifies the displayed finite-sum bound. The analytic application uses the following paper proof with classical prime-distribution estimates.

1. With \(g=(a,r)\), write \(m=r/g=fk\), where \(f\) is the conductor of the character modulo \(m\). Expanding the additive phase on the unit group of \(m\) gives the Parseval factor \(\varphi(r)|\tau_m(\bar\chi)|^2/\varphi(m)^2\). The Gauss sum squared is at most \(f\). On the \(a\) side, the expansion of the short Möbius sum and Pólya–Vinogradov give \(U\sqrt f\) up to divisor and logarithmic factors. On the prime side the induced character agrees with its primitive character throughout the box because \(p>r\). The resulting conductor weight is \(U^2gf/k\). The finite-sum bound and the multiplicative large sieve yield a nonprincipal squared integral of \(O_\varepsilon(n^{19/24+\varepsilon}|G|)\). The integer model makes a smaller contribution by Pólya–Vinogradov. The principal coefficient uses the prime number theorem and a divisor expansion of the model. Its squared integral is \(O_K(n(\log n)^{-K})\) uniformly in \(G\). Smooth summation by parts costs \(T^5\) times logarithms in the squared integral, including the window length. For the principal coefficient this is absorbed by the prime number theorem error \(\exp(-c_0\sqrt{\log n})\) when \(c\) is small. The unrestricted opposite side has energy \(O(n(1+T)^3(\log n)^{O(1)})\), from Parseval for the actual prime sum and periodic completion for the residual model. [Gauss sums and character sums](https://doi.org/10.1017/CBO9780511618314.011) · [Large sieve](https://doi.org/10.1017/9781009445030.005)
2. When \(g_1g_2>Y\), summing the reduced numerator first gives \(c_r(ap+cq-n)\). Each \(t\mid r\) term restricts \(p\) and then \(q\) to reduced classes whose modulus product is \(t/(a,c,t)\), or gives no contribution. Brun–Titchmarsh bounds the absolute mass in those classes. After multiplication by \(t\) and by the full arc length, the budget for fixed \(r,g_1,g_2\) is \(O_\varepsilon(n^{1+\varepsilon}(B/r)(h,n)/(g_1g_2))\), where \(h=(g_1,g_2)\). Sum \(r^{-1}\) over multiples of \([g_1,g_2]\). With \(g_1=h x,g_2=h y\), use \(\sum_{xy>Z}x^{-2}y^{-2}\ll(1+\log(2Z))/Z\) for \(Z\ge1\) and expand \((h,n)\) by Euler's totient. The resulting bound is \(O_\varepsilon(n^{1+\varepsilon}B/Y)\) over the **full** wide arcs.
3. If one gcd is at most \(n^{11/72}\), Cauchy–Schwarz against the unrestricted side gives the claimed bound. If both exceed \(n^{11/72}\) and one exceeds \(n^{5/24-\eta}\), apply the full-width estimate with \(Y=n^{13/36-\eta}\). For the intervening dyadic rectangles let \(D_1,D_2\) be their lower scales. Use the full-width estimate when \(D_1D_2>n^{13/36}\). Otherwise the product of the two nonprincipal square roots is at most \(n^{19/24+\varepsilon}\sqrt{D_1D_2}\le n^{35/36+\varepsilon}\). Every remaining side has squared energy with a power saving apart from its principal piece, which has arbitrary logarithmic savings. Choose \(\eta>0\) inside the final epsilon budget.

On the outer wings, completing either reduced-residue model by Poisson gives squared integral \(O(n(\log n)^{O(1)}/T+n^{-2})\). The nonzero lattice modes are at distance at least \(1/(2r)\) from the phase, since \(r|a\beta|\le O(Aw)=o(1)\). Integration by parts gives the zero-mode decay \((1+n|\beta|)^{-1}\). Squaring and integrating over \(|\beta|>T/n\) gives \(O(1/(nT))\) before the box and denominator weights. This yields arbitrary logarithmic savings for the outer model terms at \(T=\exp(c\sqrt{\log n})\). The same bound from \(\beta=0\) gives \(O(n(\log n)^{O(1)})\) for the model energy over the full arcs.

For a mixed term in the central window, use the error-side energy if \(g_2=(c,r)\le n^{1/12}\). This has nonprincipal squared integral \(O_\varepsilon(n^{7/8+\varepsilon})\). If \(g_2>n^{1/12}\), complete the model and expand the Ramanujan sum. The progression modulus \(s=t/(c,t)\) for \(t\mid r\) divides \(r/g_2\), so \(s\le B/n^{1/12}\) lies strictly inside Bombieri–Vinogradov. The effective-modulus transfer sums these moduli with a divisor weight. Thus both mixed terms are \(O_K(n(\log n)^{-K})\) across the full wide arcs. Together with the prior pure-model estimate, this controls the original central wide-arc integral of the critical box at the displayed rate. [Effective-modulus transfer](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6661)

保留 \(gfk\le B\) 后，非主特征的平方能量对公因子集合基数只作一次增长。二分矩形结算给出 \(35/36\) 指数，大公因子乘积部分的估计覆盖全宽弧。外翼的约分模型可用 Poisson 完成删去。中央窗的混合项按误差侧公因子切分，低公因子用导子能量，高公因子用有效模数法和 Bombieri–Vinogradov，故原真实素数乘积的中央宽弧积分也满足上述上界。余下的是外翼上的真实素数相关、全圆系数及非临界盒。

## Verification / 核验

Pinned Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Run the repository tool verification from its root.

~~~sh
python .agents/skills/goldbach-lean-tools/scripts/verify_tool.py Conjectures.Goldbach.Type2ConductorBudget --smoke
~~~
