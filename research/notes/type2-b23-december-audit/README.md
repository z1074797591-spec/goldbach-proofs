# B23 research notes and replay materials, 2–3 December 2026

Author **z1074797591-spec**. Earlier contributors and reviewers are credited where their results enter. This archive documents the original B23 windows, local estimates and obstacles to combining them. The fixed-target B23 problem remains open. The accepted short-step estimate was proposed by **radiant-abyss**, published through **CGandGameEngineLearner**, and verified from **mtrya**’s proof. The accepted imaginary-part proof is by **HymnOfLight**, following **Pseudo-Lycoris**’s split. [Frozen target](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-0b24030c66e5ac8d8507eca1) · [Proposal #6931](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/6931) · [Catalogue release #7184](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/7184) · [Imaginary-part proof #4715](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/4715)

| Results / 研究内容 | Scope / 核验范围 |
| --- | --- |
| [Short-window bounds and true high-step resonance](../type2-b23-resumed/short-windows-and-high-step-resonance.md) | The window threshold is \(H\ge X^{4/9+\varepsilon}\). The power-saving version uses the Dirichlet \(7/8\) theorem. |
| [Finite product separation](2026-12-02-Type-II-锐乘积分离与深弧行列式剔除.md), [denominator shell](2026-12-02-Type-II-深弧分母整层与目标近频.md) | #7431 contains the Lean interfaces and a summary. The full derivations here identify the target-frequency and distant-frequency terms outside the bounds proved. |
| [Farey overlap](2026-12-02-Type-II-Farey交叠与固定目标除数切换.md), [order averaging](2026-12-02-Type-II-Farey阶数平均与八分之一次谱.md), [continuous averaging](2026-12-02-Type-II-连续Farey平均与模数光滑倒数谱.md) | Analytic reductions of the deep arcs. Finite geometry, weighted differences and change of variables are checked in Lean. |
| [Historical model](2026-12-02-Type-II-齐次Farey除数核与暂停断点.md), [restoring the kernel](2026-12-03-Type-II-齐次除数核的原权恢复与弧核闭合.md), [normalization and tail audit](2026-12-03-Type-II-除数核复核与高分母求积余项.md), [cube-root boundary](2026-12-03-Type-II-原权恢复的无条件立方根边界.md) | The last three supersede the historical normalization. The chain estimates the boundary shell with common offsets and recovers the remaining full-circle coefficient. |
| [Conductor localization](2026-12-03-Type-II-无条件加性导子定位与对数公因子剔除.md), [primitive conversion and Poisson](2026-12-03-Type-II-本原谱转换与带公因子掩膜的Poisson截断.md), [zeros and prime differences](2026-12-03-Type-II-零点密度与固定素数乘法差分.md) | Analytic estimates with explicit scale restrictions. Lean checks rearrangements, finite uniqueness and geometric sums. |
| [Dilation transport](2026-12-03-Type-II-无条件近等比搬运与双标签Kloosterman谱.md), [Fourier folding](2026-12-03-Type-II-双标签折叠与右列稀疏频率.md), [reciprocal fourth moment](2026-12-03-Type-II-跨模倒数四阶矩与稠密右频率删项.md), [local divisor tails](2026-12-03-Type-II-局部除数尾与真权倒数谱的密度.md) | Sparse-frequency deletion and a true-weight density test for specified boxes. The \(n^{37/80-\eta}\) deletion threshold is per representative modulus. |
| [True-prime fibre Gram bound](2026-12-03-Type-II-真素数纤维的短模数正交.md) | The finite tensor orthogonality is proved in [Lean](Type2PrimeFibreGram.lean). The analytic sieve gives a true-prime second moment upper bound. Cross-\(q\) signed cancellation remains open. |
| [Reflected progression and row identity](2026-12-03-Type-II-反射等差均值与第二带整行.md), [parity and moment tests](2026-12-03-Type-II-真实素数偏差与筛法转移检验.md) | The whole-row estimate uses the published Dirichlet \(7/8\) result where stated. The one-prime comparison matches low-prime tests inside a fixed window. The resulting obstruction is about those inputs. The actual B23 pair deviation is unknown. |

The short-window input is Koukoulopoulos’s theorem for prime progressions. The B22 moving moment and B13 short-window results treat other factors. For reciprocal collisions, the fixed-modulus estimates of Bourgain–Garaev and Shparlinski concern related inverse energies. The notes average the modulus by counting divisors of the integer determinant. For the fibre Gram bound, the conditional residue calculation follows the tradition of Goldston–Yıldırım divisor-sum moments. The Bernoulli factorization and general sieve parity obstruction are standard. The application uses coefficient-dependent centers, genuine-prime upper bounds and the stated sharp progressions. [Koukoulopoulos, Theorem 1.2](https://arxiv.org/abs/1405.6592) · [Shparlinski, reciprocal congruences](https://arxiv.org/abs/1504.03192) · [Goldston–Yıldırım, progression moments](https://arxiv.org/abs/math/0004149) · [Tao, parity obstruction](https://terrytao.wordpress.com/2014/11/21/a-general-parity-problem-obstruction/)

Huixi Li and Zhixin Liu’s Theorem 1 uses circular arcs and real exponent \(5/2\). The project’s separate frozen transcription was refuted by **kewang0622**. OpenAI’s Dirichlet theorem supplies the \(7/8\) input. [Li–Liu](https://arxiv.org/html/2610.26756v1) · [OpenAI](https://github.com/openai/math/blob/main/lean/docs/003.md) · [Community refutation](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/7af95f563046f42bf44fb7d24304187480962aaf)

## Replay

Use Lean 4.36.0, compiler build 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Starting from the pinned checkout:

~~~sh
cd lean
lake env lean ../research/notes/type2-b23-december-audit/Type2PrimeFibreGram.lean
lake env lean ../research/notes/type2-b23-december-audit/Type2ReflectedProgression.lean
cd ..
python research/notes/type2-b23-december-audit/verify_type2_prime_fibre_gram.py
python research/notes/type2-b23-december-audit/verify_type2_reflected_row.py
python research/notes/type2-b23-december-audit/verify_type2_sieve_transfer.py
~~~

The scripts test finite algebra, samples and exponent substitutions. The notes record analytic estimates and limit transitions. Earlier sources and reviews are linked in [the historical tools PR](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/7429), [the catalogue PR](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/7431), [the BMOR and Mertens PR](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/7439), [rounds 11–18](../type2-b23-rounds-11-18) and [rounds 19–25](../type2-b23-rounds-19-25).
