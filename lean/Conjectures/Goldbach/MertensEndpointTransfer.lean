import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

namespace Conjectures.Goldbach.MertensEndpointTransfer_aux

private theorem log_add_div_le {c u v : ℝ} (hu : 0 < u) (huv : u ≤ v) (hc : c ≤ u) :
    Real.log u + c / u ≤ Real.log v + c / v := by
  have hv := hu.trans_le huv
  have hlog := Real.log_le_sub_one_of_pos (div_pos hu hv)
  rw [Real.log_div hu.ne' hv.ne'] at hlog
  have hdiv : c / u - c / v ≤ 1 - u / v := by
    calc
      _ = (c / u) * (1 - u / v) := by
        field_simp [hu.ne', hv.ne']
      _ ≤ 1 * (1 - u / v) :=
        mul_le_mul_of_nonneg_right ((div_le_one hu).2 hc)
          (sub_nonneg.mpr ((div_le_one hv).2 huv))
      _ = _ := one_mul _
  linarith only [hlog, hdiv]

end Conjectures.Goldbach.MertensEndpointTransfer_aux

namespace Conjectures.Goldbach

open MertensEndpointTransfer_aux

/-- An inclusive upper estimate at natural arguments gives the corresponding strict upper
estimate at real arguments, with the same error constant. -/
theorem MertensEndpointTransfer {N : ℕ} {B c : ℝ}
    (hN : 1 < (N : ℝ)) (hc : c ≤ Real.log (N : ℝ))
    (h : ∀ n : ℕ, N ≤ n →
      (∑ p ∈ (Finset.range (n + 1)).filter Nat.Prime, (1 : ℝ) / p) ≤
        Real.log (Real.log n) + B + c / Real.log n)
    {x : ℝ} (hx : (N : ℝ) ≤ x) :
    (∑ p ∈ (Finset.range ⌈x⌉₊).filter Nat.Prime, (1 : ℝ) / p) ≤
      Real.log (Real.log x) + B + c / Real.log x := by
  have hn : N ≤ ⌊x⌋₊ := Nat.le_floor hx
  have hn' : (N : ℝ) ≤ (⌊x⌋₊ : ℕ) := Nat.cast_le.mpr hn
  have hfloor := Nat.floor_le (by linarith : 0 ≤ x)
  have ht : Real.log (Real.log (⌊x⌋₊ : ℕ)) + c / Real.log (⌊x⌋₊ : ℕ) ≤
      Real.log (Real.log x) + c / Real.log x :=
    log_add_div_le (Real.log_pos (hN.trans_le hn'))
      (Real.log_le_log (by linarith) hfloor) (hc.trans (Real.log_le_log (by linarith) hn'))
  have hsub : (Finset.range ⌈x⌉₊).filter Nat.Prime ⊆
      (Finset.range (⌊x⌋₊ + 1)).filter Nat.Prime :=
    Finset.filter_subset_filter _ (Finset.range_subset_range.mpr (Nat.ceil_le_floor_add_one x))
  refine (Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => by positivity)).trans ?_
  have hf := h ⌊x⌋₊ hn
  linarith only [hf, ht]

end Conjectures.Goldbach
