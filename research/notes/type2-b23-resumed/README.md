# Type-II (2,3) research supplement

The target is the frozen Type-II (2,3) tail, `L-goldbach-cut-0b24030c66e5ac8d8507eca1`. It asks for an $o(n)$ bound on the original wide-arc complement for each sufficiently large even $n$. Previous notes give the written wide-arc bound and reduce the study to the remaining signed full-circle coefficient. All historical notes are accessible in this snapshot. [Frozen statement](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [Rounds 11–18](../type2-b23-rounds-11-18/README.md) · [Rounds 19–25](../type2-b23-rounds-19-25/README.md) · [Existing review](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6873)

| Written proof | Scope |
| --- | --- |
| [Two smooth columns](two-smooth-columns.md) | In the exact two-sided Vaughan remainder, two-dimensional Poisson covers entire effective-prime boxes with $3\lambda/2+\rho\le\gamma-5/16-\delta$. A separate expansion gives $3\lambda/2+\rho\le3/16-\delta$ and includes the right-hand logarithmic term. The same note proves the original $F^4/(\log n)^5$ energy lower bound for independently chosen bounded short coefficients. |
| [Long-frequency lower bound and shared Möbius weight](moebius-and-long-frequency.md) | Recomputes the local Gram spectrum and strengthens the lower bound to $F^4/(\log n)^4$ by complex Gaussian phase rounding. The actual coefficients retain one convolution column across the conductors in (A). The argument gives a near-neighbour mixed-pair bound (B) and a uniform restricted Möbius prefix estimate (C)–(D), extending the square-root neighbourhood. |
| [Product frequencies and cross-divisibility](product-frequency-and-cross-divisibility.md) | In (E), cuts off low products of the two original Poisson frequencies in the linear sum. In (G), bounds the full-frequency energy from coprime distinct conductors when one short variable is divisible by the other side's large prime, including widely separated short variables. In the representative box the energy bound has a $5/32$ exponent margin before $n^\varepsilon$. |

The lower bounds concern independent bounded model coefficients. The actual coefficients remain arithmetic and shared. For review, the main questions are the zero-frequency budget in the two-smooth-column reduction, the covariance calculation and rounding in the energy lower bound, and the positions of the true weights and period bounds in (A), (D), (E) and (G). The original task still requires a signed average over the wide short-variable separation range and a uniform treatment of low smooth-volume boxes. Finite arithmetic checks support local identities. These asymptotic statements are written arguments awaiting analytic review.

The independently reviewed Lean tool in #6873 verifies the finite Gram inequality used in round 18, equation (4). The Type-II prime-power replacement in #6618 is a separate Lean tool. Both are prepared for maintainer intake. [Finite Gram tool](../type2-finite-correlation-dispersion.md) · [Prime-power tool](../type2-prime-power-removal.md)

新增解析范围、模型下界与本征算术权的区别见上表。Lean 审核覆盖有限 Gram 步骤和独立的素幂换权。原冻结余项及书面解析证明等待相应审核。

## 2026-12-01 supplement after commit 61aa6cd

| Written proof | Scope |
| --- | --- |
| [Primitive shared columns and dispersion in the original prime variable](primitive-shared-columns-and-prime-dispersion.md) | Combines the complete right Möbius prefix before Poisson and replaces the short-column spectral loss \(1+T/F\) by \(1+T/F^2\). Dispersion in the original prime \(p\) retains the signed left weights and bypasses the smooth-volume parameter. The strengthened quadratic model lower bound uses real signs, avoids the entire set of conductor primes, and survives on widely separated short-column pairs. |
| [Common factors, external zero-free input and the linear model obstruction](prime-dispersion-common-factors-and-linear-obstruction.md) | Bounds common and cross factors, low correlation frequencies and the large-prime local average in the \(p\)-dispersion route. The zero-free half-plane gives a power gain for complete right prefixes. The independent-weight linear model has an \(\Omega(n)\) obstruction with the two original Poisson weights and the \((\log q)\mu(d)\) outer coefficient. |
| [Complete right weights and the mixed zero frequency](prime-dispersion-complete-weights-and-zero-frequency.md) | Recovers the right truncated Möbius weight whenever \(qU/(eR_e)\ge n^\sigma\). The zero frequency in the resulting distinct-\(q\), distinct-\(j\) dispersion is \(O_{\eta,\varepsilon}(n^\varepsilon (U/e)^{-2\eta}PJ^2)\) for any \(0<\eta<1/8\). The left and right arithmetic weights can both be restricted to their large additive conductors. Large common right additive factors can be summed across the full correlation band. |

Only the power estimates from restricted Möbius prefixes use the public zero-free half-plane \(\zeta(s)\ne0\) for \(\Re s>7/8\). The analytic transfer uses the reciprocal zeta bound in a strictly interior strip, Perron's formula and finite Euler factors. Shiu's bound supplies the logarithmic absolute-energy estimate. The remaining analytic statements and model constructions have written proofs with finite checks at the indicated steps. The earlier Lean review applies to the finite Gram tool. The remaining fixed-target gap is the signed nonzero-frequency average for distinct large primes and widely separated actual columns, together with any unclosed boxes in the original parameter range. [OpenAI zero-free theorem and Lean scope](https://github.com/openai/math/blob/main/lean/docs/003.md) · [Shiu](https://geodesic.mathdoc.fr/item/JRAM_1980__313_152201/)

这次补充集中于原素数 \(p\) 分散。共享大素因子、大公因子和重组后的宽间距混合零频已有预算。代表盒的异大素因子非零频仍待结算。强线性模型下界允许每个导子独立指定短权。实际 Möbius 短权仍在导子之间共用。本轮材料为书面解析证明和所列有限核验，冻结引理仍开放。

## Dispersion for nearby and congruent slopes

The [written proof](prime-dispersion-slope-coincidences.md) groups \((q,j)\) by their ratio or a residue label. It bounds nearby \(q\)'s and nearby real slopes \(j/q\) in the full correlation. A separate estimate fixes one true right divisor, groups the large primes in residue classes, and uses the local density of additive fractions in each class. After transfer to the actual Möbius weights, it removes pairs for which either right additive conductor shares a factor at least \(n^{1/32}\) with \(jq'-j'q\), throughout \(173/320<\gamma<9/16\) with fixed endpoint margins, where \(C=n^{\gamma+o(1)}\). The benchmark \(C\asymp n^{11/20}\) allows any fixed positive power as the common-factor threshold.

The new counting estimates use additive large sieve and finite lattice geometry. The application to the complete right weight uses the preceding restoration step and its stated OpenAI zero-free input. A separate left-weight average removes the constant term at the large prime and gives the common reciprocal spectrum in (14), with zero frequency absent between distinct large primes. The signed nonzero-frequency estimate for separated slopes and small common factors, and the original frozen lemma, remain open.

新增证明在不平均目标偶数的条件下，整频结算大素因子近邻、实斜率近邻和右加性导子上的模斜率重合。审核请着重核对式 (7)–(9) 的局部密度及式 (10) 后的真实权转移。

## Twisted characters and multiplicative finite differences

The [new written proof](prime-dispersion-twisted-characters-and-dilations.md) applies the Dirichlet \(7/8\) zero-free half-plane directly to the signed linear remainder. Uniform twisted sums retain the actual truncated Möbius weight and the sharp product endpoints. The argument removes local characters of order at most \(n^{1/16-\delta}\) at the large prime across the original boxes, while retaining the entire small-conductor factor. A second reduction represents the remaining dense spectrum by finite differences along fixed small prime multipliers. The discarded part is \(O_\varepsilon(n^{47/48+\varepsilon})\), and the inverse multiplier is \(O_\kappa(n^\kappa)\) for any preassigned fixed \(\kappa>0\).

The comparison using a separately verified Dirichlet \(1/2\) half-plane is identified in §3. The original frozen lemma and signed cancellation for the dense remainder remain open. The main items for review are the modulus-uniform contour shift in (1)–(4), the complete right prefix in (5)–(7), and the injective exponent box and orthogonality in (12)–(14).

书面增量作用于原高导子线性和。固定偶数的稠密谱已改写成有限膨胀差分，实际膨胀权的抵消仍待证明。

## Near-ratio transport and centered divisibility

The [new proof](prime-dispersion-near-ratio-transport.md) uses ratios of primes from the same short interval. It transports the two terms to one integer column with a common sharp window, common Möbius weight \(w_U+w_{U/Z}\), and a centered prime-divisibility difference. Shiu's divisor moment bound controls the moving product endpoints even where \(P/Q\) has only a superlogarithmic margin. The transfer costs \(O_K(n(\log n)^{-K})\) across the original remaining boxes.

In the high-conductor region \(F\le n^{549/1024-\eta}\) with fixed \(\eta>0\), a direct linear estimate leaves a single prime label with zero additive frequency removed. The joint CRT identity (15) makes the reciprocal phase independent of that label. Completion still reaches the original frequency scale. The signed nonzero-frequency estimate and the frozen lemma remain open.

## Low frequencies after one Poisson completion

The [written proof](prime-reciprocal-low-frequencies.md) removes \(0<|h|\le n^{\min(3/16,\,79/480+2\rho/3)-\delta}\) in the benchmark box when the effective left Möbius step has scale \(n^{\rho+o(1)}\). It uses Vaughan's identity in the original prime column and counts collisions of the combined modular fractions by the divisor bound for integer products. The estimate applies to both the original and single-label completions, including the label-divisible branch. A separate form removes the entire Type-I contribution at a smaller Vaughan cutoff. Section 6 removes the complete zero frequency of the second dispersion in the long Vaughan factor, including same-large-prime modular coincidences. The nonzero correlation after the second completion, the uniform closure of the other boxes, and the original lemma remain open.

## Direct dispersion and a lower bound with the actual arithmetic weights

The [written proof](direct-long-factor-dispersion.md) dispenses with the first Poisson completion and disperses the long Vaughan factor directly. It gives full-frequency bounds for shared or crossed factors and for nearby products. Distinct large primes force exact vanishing at the zero frequency and at all frequencies divisible by either large prime. The reverse bound retains the actual arithmetic coefficients and gives $\gg (X^2/T)/(\log n)^2$ along even targets for the sum of absolute values of complete pair correlations. The pairs can have wide product separation and small common or crossed factors. There are variants with coprime conductors and with the product decompositions grouped in advance. The signed correlation remains open.

The [frequency-band estimate and lower bound](long-factor-frequency-bands.md) remove the whole central band $|k|/[s,s']\le n^{-2/5-\delta}$ in the balanced benchmark. The bound retains unit masks, moving endpoints and the shared product column. A matching reverse test localizes the actual-weight pairwise absolute obstruction to a fixed band of natural size $1/T$.

## The original moving cell and targets divisible by many small primes

The [full proof](moving-cell-moment-and-primorial-targets.md) gives a dyadic second moment $\ll X^{8/3+\varepsilon}$ for the original moving minor-arc coefficient. Combining it with a progression count under the Dirichlet $7/8$ theorem gives simultaneous power saving and positive four-prime mass $\gg n\log\log n$ on a family of highly divisible even targets. The positive subfamily has an explicit asymptotic for every even modulus up to $X^{41/80-\eta}$.

Section 5 also obtains simultaneous $\gg n\log\log n$ positive mass and power saving using only classical zero-free regions. It retains the entire primorial up to $(\log X)^{1/3}$. Choosing a prime or a product of two rough primes in the third band makes the possible exceptional-character main term nonnegative.

## Additive energy, square targets and the verified short-step cut

The [written proof](additive-energy-and-square-targets.md) bounds the sum of the original moving coefficients over a set $D$ by $X^{7/6+\epsilon}E(D)^{1/4}$. On every translated and dilated list of squares this leaves $O_\epsilon(X^{5/12+\epsilon})$ exceptions to the $n^{23/24}$ bound, unconditionally. Under OpenAI's Dirichlet $7/8$ theorem, the original signed full-circle coefficient is small and a four-prime positive subfamily obeys a singular-series asymptotic on the same square targets, with $O_\epsilon(X^{197/400+\epsilon})$ exceptions.

The B23 short-step part is now verified on the original minor arcs. Section 6 gives a separate $O_\epsilon(n^{255/256+\epsilon})$ full-circle bound for that exact part and places both large signed masses in its high-step complement on the same square targets. Section 7 transfers the accepted B22 exterior large-gcd sieve to give a pointwise power saving on B23 collars with denominators polynomially above the cube root. The analytic supplement is awaiting independent review. The complete frozen pointwise estimate remains open.

## Every short window and the cube-root denominator range

The [written proof](short-windows-and-high-step-resonance.md) gives a log-saving mean square for the original moving coefficient in every interval of length at least $X^{4/9+\eta}$. The Dirichlet $7/8$ zero-free half-plane gives a power saving there and a separate pointwise conclusion for the complete original cell. At precision $|s\alpha-b|\le B\log^2(n)/n$, equations (10)–(15) remove the contribution of all denominators $B<s\le n^{2/3-\gamma}$ for each sufficiently large target and each fixed small $\gamma>0$. The remaining frequencies still require a signed estimate. The high-step right polynomial has a genuine energy lower bound on prime-denominator arcs just above the cube root. Its numerator average has a power-saving signed contribution after multiplication by the original left polynomial and target phase.
