# BMOR and Mertens Lean tools

| Module | Main declaration and application | Community dependencies |
| --- | --- | --- |
| [BmorBracketTransfer](../../lean/Conjectures/Goldbach/BmorBracketTransfer.lean) | For a monotone sum $S$, a main term $M$, and $l\le n\le u$, transfers a lower endpoint budget $M(l)-S(l)\le a$ and an upper endpoint budget $S(u)-M(u)\le b$ to $\lvert S(n)-M(n)\rvert\le\max(a+M(n)-M(l),b+M(u)-M(n))$. The auxiliary `psi_error_of_bracket` specializes to $M(n)=n/\varphi(q)$. | 0 |
| [MertensEndpointTransfer](../../lean/Conjectures/Goldbach/MertensEndpointTransfer.lean) | Transfers an inclusive integer upper bound for the reciprocal prime sum at $n\ge N$ to a strict real upper bound at $x\ge N$, with the same error constant $c$. The hypotheses are $1<N$ and $c\le\log N$. This directly applies to compatible inclusive upper estimates, with their original assumptions on the integer inequality. | 0 |
| [MertensTailFromEighteen](../../lean/Conjectures/Goldbach/MertensTailFromEighteen.lean) | Under the explicit hypothesis that $\zeta(s)\ne0$ for $\Re(s)>1/2$, $s\ne1$, proves the strict reciprocal prime sum has absolute error at most $6.1\cdot10^{-6}/\log x$ for every $x\ge10^{18}$. | 5 |

BMOR 的固定网格归约已有更广的受信版本 `Cut7a3cd005bede4837e4b5d9e3`。拟收录的工具独立暴露带参数的夹逼，可用不同侧的误差预算和任意主项。研究台 `L-goldbach-cut-c1e9ee5bea81cca90ce3166c` 仍需完整格点证书。原四段筛掩码基准只核验余数，用于估算内核计算量。[既有固定网格](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/4646) · [BMOR 原文](https://personal.math.ubc.ca/~bennett/BeMaObRe-IJM-2018.pdf)

Mertens 的端点转移先用 $\lceil x\rceil\le\lfloor x\rfloor+1$ 比较有限和，再比较 $\log(\log x)+c/\log x$。尾段沿用 hongkangni 的受信 $x\ge10^{19}$ 证明的 Abel 转移方法，在新增区间 $[10^{18},10^{19})$ 以较宽的常数支付 $\theta$ 误差。它保留 ζ 零点前提。已收录的 $x\ge10^{19}$ 结果在其原适用区保有更紧的常数。论文中的无条件显式结果与本包的 Lean 定理分别适用。[既有尾段及原作者](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/4d5e24aee67751837c663a1d2814a09de2ff7af6) · [Johnston–Starichkova](https://arxiv.org/html/2208.01229v3#S3.Thmlemma2)

These modules expose reusable transfers and a conditional analytic tail. The BMOR certificate remains an input. The Mertens tail depends on `RhSchoenfeldPsi`, `ExplicitPsiSubTheta` and `Taskc98e29c7c40440bfed306184`, with two further transitive community dependencies. It does not require importing `Main` to state or check the conditional theorem.

From the repository root, use `python .agents/skills/goldbach-lean-tools/scripts/verify_tool.py Conjectures.Goldbach.<Module> --smoke` on Lean 4.36.0 and Mathlib `fc4f59e5`. A downstream file can import any of the modules and inspect its main declaration as follows.

```lean
import Conjectures.Goldbach.BmorBracketTransfer
import Conjectures.Goldbach.MertensEndpointTransfer
import Conjectures.Goldbach.MertensTailFromEighteen

#check @Conjectures.Goldbach.BmorBracketTransfer_aux.psi_error_of_bracket
#check @Conjectures.Goldbach.MertensEndpointTransfer
#check @Conjectures.Goldbach.MertensTailFromEighteen
```

The local checks concern the stated Lean declarations. Maintainer review and admission to the trusted index are pending.
