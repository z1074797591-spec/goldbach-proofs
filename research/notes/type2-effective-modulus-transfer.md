# Type2EffectiveModulusTransfer

## 中文

| 模块 | 主定理 | 社区依赖 |
| --- | --- | --- |
| `Conjectures.Goldbach.Type2EffectiveModulusTransfer` | `Type2EffectiveModulusTransfer` | 0，仅 Mathlib |

在正整数有界和中，假设 \(u,v,E\) 非负，且 \(u\) 次乘。若原模数分解为 \(r=sgk\)，误差 \(E(s)\) 只依赖有效模数 \(s\)，则
\[
 \sum_{r\le R}\frac{u(r)}r\sum_{sgk=r}s\,v(g)E(s)
 \le
 \left(\sum_{s\le R}u(s)E(s)\right)
 \left(\sum_{g\le R}\frac{u(g)v(g)}g\right)
 \left(\sum_{k\le R}\frac{u(k)}k\right).
\]
这里的 \(1/r\) 与 \(s\) 的抵消保证能应用按有效模数统计的分布定理。适用的例子是将 \(cq\equiv n\bmod t\) 除以 \(g=(c,t)\) 后得到 \(s=t/g\)，取 \(v(g)=\mathbf1_{g\mid n}\tau(g)\)。剩余类估计、该代入和解析误差仍需在调用处证明。

辅助定理 `Type2EffectiveModulusTransfer_aux.sum_factorizations_le` 保证对任意非负权，可将所有有界正整数的正因子分解扩成两个独立区间。该模块独立申请审核，等待受信索引登记。

## English

For a nonnegative submultiplicative weight, the theorem transfers a finite divisor-weighted discrepancy from the ambient modulus \(r\) to the effective modulus \(s\) in \(r=sgk\). Two explicit harmonic sums account for the other factors. The auxiliary lemma bounds a sum over positive factorization fibers by the full rectangular sum. The formal statements concern finite sums. Their use with prime-distribution estimates is an application outside the formalization.

```lean
import Conjectures.Goldbach.Type2EffectiveModulusTransfer

#check Conjectures.Goldbach.Type2EffectiveModulusTransfer
#check Conjectures.Goldbach.Type2EffectiveModulusTransfer_aux.sum_factorizations_le
```

独立核验 / Local verification

```text
python .agents/skills/goldbach-lean-tools/scripts/verify_tool.py Conjectures.Goldbach.Type2EffectiveModulusTransfer --smoke
```
