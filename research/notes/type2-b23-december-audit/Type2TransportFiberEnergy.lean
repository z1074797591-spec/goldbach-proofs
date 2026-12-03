import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

open Finset

namespace Conjectures.Goldbach

/-- Combining coefficients along finite fibers costs at most the largest fiber size. -/
theorem Type2TransportFiberEnergy {α β : Type*} [DecidableEq β] (s : Finset α)
    (f : α → β) (a : α → ℂ) (M : ℕ)
    (hM : ∀ b ∈ s.image f, (s.filter (fun x => f x = b)).card ≤ M) :
    (∑ b ∈ s.image f, ‖∑ x ∈ s.filter (fun x => f x = b), a x‖ ^ 2)
      ≤ (M : ℝ) * ∑ x ∈ s, ‖a x‖ ^ 2 := by
  classical
  calc
    _ ≤ ∑ b ∈ s.image f, (M : ℝ) * ∑ x ∈ s.filter (fun x => f x = b), ‖a x‖ ^ 2 := by
      apply sum_le_sum
      intro b hb
      let t := s.filter (fun x => f x = b)
      have hcard : (t.card : ℝ) ≤ M := by exact_mod_cast hM b hb
      have hc : (∑ x ∈ t, ‖a x‖) ^ 2 ≤ (t.card : ℝ) * ∑ x ∈ t, ‖a x‖ ^ 2 := by
        simpa using sum_mul_sq_le_sq_mul_sq t (fun _ => (1 : ℝ)) (fun x => ‖a x‖)
      calc
        ‖∑ x ∈ t, a x‖ ^ 2 ≤ (∑ x ∈ t, ‖a x‖) ^ 2 :=
          pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le t a) 2
        _ ≤ _ := hc.trans (mul_le_mul_of_nonneg_right hcard (sum_nonneg fun _ _ => sq_nonneg _))
    _ = _ := by
      rw [← mul_sum, sum_fiberwise_of_maps_to]
      exact fun x hx => mem_image_of_mem f hx

/-- Removing the two unit dilations preserves the local product. -/
theorem Type2TransportTwoUnitCoordinates {R : Type*} [CommMonoid R]
    (t u : Rˣ) (x y : R) :
    (↑(t * u)⁻¹ : R) * (((t : R) * x) * ((u : R) * y)) = x * y := by
  calc
    _ = (↑(t * u)⁻¹ : R) * ((↑(t * u) : R) * (x * y)) := by
      rw [Units.val_mul]
      ac_rfl
    _ = _ := by simp [← mul_assoc, ← Units.val_mul]

end Conjectures.Goldbach
