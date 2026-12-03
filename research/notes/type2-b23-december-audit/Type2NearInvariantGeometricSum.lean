import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic

open Finset

namespace Conjectures.Goldbach

/-- A unit phase close to one contributes a large sum on a finite interval. -/
theorem Type2NearInvariantGeometricSum (z : ℂ) (n : ℕ) (hz : ‖z‖ = 1)
    (hclose : (n : ℝ) * ‖z - 1‖ ≤ 1) :
    (n : ℝ) / 2 ≤ ‖∑ j ∈ range n, z ^ j‖ := by
  have hpowers : ∀ j : ℕ, ‖z ^ j - 1‖ ≤ (j : ℝ) * ‖z - 1‖ := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
        have heq : z ^ (j + 1) - 1 = z ^ j * (z - 1) + (z ^ j - 1) := by
          rw [pow_succ]
          ring
        rw [heq]
        refine (norm_add_le _ _).trans ?_
        rw [norm_mul, norm_pow, hz, one_pow, one_mul, Nat.cast_succ, add_mul, one_mul]
        linarith
  have hindices : ∀ m : ℕ, (∑ j ∈ range m, (j : ℝ)) = (m : ℝ) * ((m : ℝ) - 1) / 2 := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
        rw [sum_range_succ, ih, Nat.cast_succ]
        ring
  let value : ℂ := ∑ j ∈ range n, z ^ j
  have hsub : ∑ j ∈ range n, (z ^ j - 1) = value - (n : ℂ) := by
    simp [value, sum_sub_distrib]
  have herror : ‖value - (n : ℂ)‖ ≤ (n : ℝ) * ((n : ℝ) - 1) / 2 * ‖z - 1‖ := by
    rw [← hsub]
    refine (norm_sum_le _ _).trans ((sum_le_sum fun j _ => hpowers j).trans ?_)
    rw [← sum_mul, hindices]
  by_cases hn : n = 0
  · simp [hn]
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have herror' : ‖value - (n : ℂ)‖ ≤ ((n : ℝ) - 1) / 2 := by
    calc
      _ ≤ (n : ℝ) * ((n : ℝ) - 1) / 2 * ‖z - 1‖ := herror
      _ = (((n : ℝ) - 1) / 2) * ((n : ℝ) * ‖z - 1‖) := by ring
      _ ≤ (((n : ℝ) - 1) / 2) * 1 := by
        exact mul_le_mul_of_nonneg_left hclose (by linarith)
      _ = _ := mul_one _
  have hreverse := norm_sub_norm_le (n : ℂ) value
  rw [Complex.norm_natCast, norm_sub_rev] at hreverse
  change (n : ℝ) / 2 ≤ ‖value‖
  linarith

end Conjectures.Goldbach
