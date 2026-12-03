import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.Tactic

open scoped BigOperators

namespace Conjectures.Goldbach.Type2FareyOverlap_aux

theorem overlap_length_le (q s δ : ℝ) (hq : 0 < q) (hs : 0 < s)
    (hδq : δ * q ≤ 1) (hδs : δ * s ≤ 1) :
    (δ * (q + s) - 1) / (q * s) ≤ min (δ / q) (δ / s) := by
  apply le_min
  · apply (div_le_iff₀ (mul_pos hq hs)).mpr
    have hr : δ / q * (q * s) = δ * s := by field_simp
    rw [hr, mul_add]
    linarith
  · apply (div_le_iff₀ (mul_pos hq hs)).mpr
    have hr : δ / s * (q * s) = δ * q := by field_simp
    rw [hr, mul_add]
    linarith

/-- Möbius inversion of complete denominator sums after excluding small
reduced denominators. The first divisor coordinate is the complementary index. -/
theorem truncate_denominators {R : Type*} [NonAssocRing R] (P : ℕ → R) (S q : ℕ)
    (hq : S < q) :
    (∑ dr ∈ q.divisorsAntidiagonal, (ArithmeticFunction.moebius dr.1 : R) *
      (∑ s ∈ dr.2.divisors, if S < s then P s else 0)) = P q := by
  have h := ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq
    (f := fun s => if S < s then P s else 0)
    (g := fun d => ∑ s ∈ d.divisors, if S < s then P s else 0)
  simpa only [ite_eq_left hq] using h.mp (fun _ _ => rfl) q ((Nat.zero_le S).trans_lt hq)

end Conjectures.Goldbach.Type2FareyOverlap_aux

namespace Conjectures.Goldbach

/-- If distinct rational centers of order at most Q have intersecting open
arcs of common normalized radius δ, their cross determinant has magnitude one. -/
theorem Type2FareyOverlap (Q q s : ℕ) (a b : ℤ) (δ x : ℝ)
    (hq : 0 < q) (hs : 0 < s) (hqQ : q ≤ Q) (hsQ : s ≤ Q)
    (hδ : 0 ≤ δ) (hQδ : δ * (Q : ℝ) ≤ 1)
    (hne : (a : ℝ) / q ≠ (b : ℝ) / s)
    (hxa : |x - (a : ℝ) / q| < δ / q)
    (hxb : |x - (b : ℝ) / s| < δ / s) :
    |a * (s : ℤ) - b * (q : ℤ)| = 1 ∧ Q < q + s := by
  have hqR : 0 < (q : ℝ) := by exact_mod_cast hq
  have hsR : 0 < (s : ℝ) := by exact_mod_cast hs
  have hqQ' : (q : ℝ) ≤ Q := by exact_mod_cast hqQ
  have hsQ' : (s : ℝ) ≤ Q := by exact_mod_cast hsQ
  have htriangle : |(a : ℝ) / q - (b : ℝ) / s| < δ / q + δ / s := by
    calc
      |(a : ℝ) / q - (b : ℝ) / s| =
          |((a : ℝ) / q - x) + (x - (b : ℝ) / s)| := by congr 1; ring
      _ ≤ |(a : ℝ) / q - x| + |x - (b : ℝ) / s| := abs_add_le _ _
      _ < δ / q + δ / s := by rw [abs_sub_comm ((a : ℝ) / q) x]; exact add_lt_add hxa hxb
  have hprod : 0 < (q : ℝ) * s := mul_pos hqR hsR
  have hleft : ((a : ℝ) / q - (b : ℝ) / s) * ((q : ℝ) * s) =
      (a : ℝ) * s - (b : ℝ) * q := by
    field_simp [hqR.ne', hsR.ne']
  have hright : (δ / (q : ℝ) + δ / (s : ℝ)) * ((q : ℝ) * s) = δ * ((q : ℝ) + s) := by
    field_simp [hqR.ne', hsR.ne']; ring
  have hdet : |(a : ℝ) * s - (b : ℝ) * q| < δ * ((q : ℝ) + s) := by
    have h := mul_lt_mul_of_pos_right htriangle hprod
    rwa [← abs_of_pos hprod, ← abs_mul, hleft, abs_of_pos hprod, hright] at h
  have hδsum : δ * ((q : ℝ) + s) ≤ 2 := by
    rw [mul_add]
    linarith [mul_le_mul_of_nonneg_left hqQ' hδ, mul_le_mul_of_nonneg_left hsQ' hδ]
  have hsmall : |a * (s : ℤ) - b * (q : ℤ)| < 2 := by
    exact_mod_cast hdet.trans_le hδsum
  have hnonzero : a * (s : ℤ) - b * (q : ℤ) ≠ 0 := by
    intro heq
    apply hne
    apply (div_eq_div_iff hqR.ne' hsR.ne').mpr
    exact_mod_cast sub_eq_zero.mp heq
  have hone := Int.one_le_abs hnonzero
  have heq : |a * (s : ℤ) - b * (q : ℤ)| = 1 := by omega
  refine ⟨heq, ?_⟩
  have heqR : |(a : ℝ) * s - (b : ℝ) * q| = 1 := by exact_mod_cast heq
  by_contra hsum
  have hsumR : (q : ℝ) + s ≤ Q := by exact_mod_cast le_of_not_gt hsum
  have hbound := (mul_le_mul_of_nonneg_left hsumR hδ).trans hQδ
  linarith

end Conjectures.Goldbach
