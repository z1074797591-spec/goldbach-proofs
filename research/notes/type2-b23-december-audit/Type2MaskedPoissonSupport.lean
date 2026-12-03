import Mathlib.Data.Nat.ModEq
import Mathlib.NumberTheory.ArithmeticFunction.Moebius

open Finset

namespace Conjectures.Goldbach

/-- Invert a scalar weight of a positive greatest common divisor. -/
theorem Type2GcdMaskInversion {R : Type*} [NonAssocRing R]
    (a b : ℕ) (hg : 0 < Nat.gcd a b) (w : ℕ → R) :
    (∑ k ∈ (Nat.gcd a b).divisors,
      ∑ d ∈ k.divisors, (ArithmeticFunction.moebius (k / d) : R) * w d) = w (Nat.gcd a b) := by
  let f (k : ℕ) := ∑ p ∈ k.divisorsAntidiagonal,
    (ArithmeticFunction.moebius p.1 : R) * w p.2
  have h : ∀ m > 0, (∑ k ∈ m.divisors, f k) = w m :=
    (ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq).mpr (fun _ _ => rfl)
  calc
    _ = ∑ k ∈ (Nat.gcd a b).divisors, f k := by
      apply sum_congr rfl
      intro k _
      exact (Nat.sum_divisorsAntidiagonal'
        (fun x y => (ArithmeticFunction.moebius x : R) * w y)).symm
    _ = _ := h (Nat.gcd a b) hg

/-- A primitive numerator fixes at most one denominator in a single period. -/
theorem Type2MaskedPoissonDenominatorUnique {a k h lo u v : ℕ} (hk : a.Coprime k)
    (hu : u ∈ Ico lo (lo + a)) (hv : v ∈ Ico lo (lo + a))
    (hku : Nat.ModEq a (k * u) h) (hkv : Nat.ModEq a (k * v) h) : u = v := by
  have huv := Nat.ModEq.cancel_left_of_coprime hk (hku.trans hkv.symm)
  obtain ⟨hlu, huu⟩ := mem_Ico.mp hu
  obtain ⟨hlv, huv'⟩ := mem_Ico.mp hv
  have hs : Nat.ModEq a (lo + (u - lo)) (lo + (v - lo)) := by
    rwa [Nat.add_sub_of_le hlu, Nat.add_sub_of_le hlv]
  have hdiff := (Nat.ModEq.add_left_cancel' lo hs).eq_of_lt_of_lt
    (show u - lo < a by omega) (show v - lo < a by omega)
  omega

/-- Subtract the adjacent valuation intervals to detect divisibility of a product. -/
theorem Type2ValuationIntervalDifference (a x y : ℕ) :
    (min a x + 1 - (a - y)) - (min a x + 1 - max 1 (a + 1 - y)) =
      if a ≤ x + y then 1 else 0 := by
  split <;> omega

end Conjectures.Goldbach
