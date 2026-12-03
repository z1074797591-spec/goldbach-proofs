import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic

namespace Conjectures.Goldbach.Type2ContinuousFareyWeight_aux

theorem triangle_scale (u : ℝ → ℝ) (a d : ℝ) :
    (∫ x in a..a + d, (a + d - x) * u x) =
      d ^ 2 * ∫ y in (0 : ℝ)..1, (1 - y) * u (a + d * y) := by
  have hc := intervalIntegral.smul_integral_comp_add_mul
    (f := fun x => (a + d - x) * u x) (a := (0 : ℝ)) (b := 1) d a
  simp only [mul_zero, add_zero, mul_one, smul_eq_mul] at hc
  have hinner :
      (∫ y in (0 : ℝ)..1, (a + d - (a + d * y)) * u (a + d * y)) =
        d * ∫ y in (0 : ℝ)..1, (1 - y) * u (a + d * y) := by
    rw [← intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_congr
    intro y _
    ring
  rw [← hc, hinner, pow_two, mul_assoc]

end Conjectures.Goldbach.Type2ContinuousFareyWeight_aux

namespace Conjectures.Goldbach

open Type2ContinuousFareyWeight_aux

/-- Rescale the continuously averaged adjacent-arc weight to a fixed integration interval. -/
theorem Type2ContinuousFareyWeight (u : ℝ → ℝ) (q s : ℝ) (hq : 0 < q) (hs : 0 < s) :
    (∫ x in max q s..q + s, (q + s - x) * u x) / (q * s) =
      (min q s / max q s) *
        ∫ y in (0 : ℝ)..1, (1 - y) * u (max q s + min q s * y) := by
  rcases le_total s q with h | h
  · rw [max_eq_left h, min_eq_right h, triangle_scale]
    field_simp [hq.ne', hs.ne']
  · rw [max_eq_right h, min_eq_left h]
    rw [show q + s = s + q by ring, triangle_scale]
    field_simp [hq.ne', hs.ne']

end Conjectures.Goldbach
