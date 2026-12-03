import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

open scoped BigOperators

namespace Conjectures.Goldbach.Type2FareyRampDifference_aux

def ramp {R : Type*} [Ring R] (q : ℕ) (u : ℕ → R) (x : ℕ) : R :=
  ∑ k ∈ Finset.range q, ((q : R) - (k : R)) * u (x + k)

theorem first_difference {R : Type*} [CommRing R] (q : ℕ) (u : ℕ → R) (x : ℕ) :
    ramp q u (x + 1) - ramp q u x =
      (∑ k ∈ Finset.range q, u (x + 1 + k)) - (q : R) * u x := by
  cases q with
  | zero => simp [ramp]
  | succ q =>
    unfold ramp
    rw [Finset.sum_range_succ, Finset.sum_range_succ', Finset.sum_range_succ]
    simp only [Nat.cast_succ, Nat.cast_zero, Nat.add_zero, sub_zero, add_sub_cancel_left,
      one_mul]
    have hs :
        (∑ k ∈ Finset.range q, ((q : R) + 1 - (k : R)) * u (x + 1 + k)) =
        (∑ k ∈ Finset.range q, ((q : R) + 1 - ((k : R) + 1)) * u (x + (k + 1))) +
          (∑ k ∈ Finset.range q, u (x + 1 + k)) := by
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro k _
      rw [show x + (k + 1) = x + 1 + k by omega]
      ring
    rw [hs]
    ring

/-- Finite sums against an affine weight depend only on the first two moments. -/
theorem affine_weight_eq_of_moments {R : Type*} [CommRing R] (s : Finset ℤ)
    (u v : ℤ → R) (a b : R)
    (hmass : ∑ j ∈ s, u j = ∑ j ∈ s, v j)
    (hmoment : ∑ j ∈ s, (j : R) * u j = ∑ j ∈ s, (j : R) * v j) :
    (∑ j ∈ s, (a - b * (j : R)) * u j) = ∑ j ∈ s, (a - b * (j : R)) * v j := by
  simp only [sub_mul, mul_assoc, Finset.sum_sub_distrib, ← Finset.mul_sum, hmass, hmoment]

end Conjectures.Goldbach.Type2FareyRampDifference_aux

namespace Conjectures.Goldbach

open Type2FareyRampDifference_aux

/-- Second difference of a discrete triangular weight. The interior terms
telescope to two boundary samples and a first difference at the starting point. -/
theorem Type2FareyRampDifference {R : Type*} [CommRing R] (q : ℕ) (u : ℕ → R) (x : ℕ) :
    ramp q u (x + 2) - 2 * ramp q u (x + 1) + ramp q u x =
      u (x + q + 1) - u (x + 1) - (q : R) * (u (x + 1) - u x) := by
  have htel :
      (∑ k ∈ Finset.range q, u (x + 1 + 1 + k)) -
        (∑ k ∈ Finset.range q, u (x + 1 + k)) = u (x + q + 1) - u (x + 1) := by
    rw [← Finset.sum_sub_distrib]
    simpa only [Nat.add_zero, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using
      (Finset.sum_range_sub (fun k => u (x + 1 + k)) q)
  calc
    ramp q u (x + 2) - 2 * ramp q u (x + 1) + ramp q u x =
        (ramp q u ((x + 1) + 1) - ramp q u (x + 1)) -
          (ramp q u (x + 1) - ramp q u x) := by
      rw [show x + 1 + 1 = x + 2 by omega]
      ring
    _ = _ := by
      rw [first_difference, first_difference]
      linear_combination htel

end Conjectures.Goldbach
