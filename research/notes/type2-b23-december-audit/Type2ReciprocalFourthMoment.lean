import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Ring

open Finset

namespace Conjectures.Goldbach

/-- Clear four unit denominators in a reciprocal collision over any commutative ring. -/
theorem Type2ReciprocalCollision {R : Type*} [CommRing R] (a b c d : Rˣ) :
    ((↑a⁻¹ : R) + (↑b⁻¹ : R) = (↑c⁻¹ : R) + (↑d⁻¹ : R)) ↔
      (((a : R) + (b : R)) * ((c : R) * (d : R)) =
        ((c : R) + (d : R)) * ((a : R) * (b : R))) := by
  let u : Rˣ := a * b * c * d
  have cancel (x : Rˣ) (y : R) : (↑x⁻¹ : R) * ((x : R) * y) = y := by
    rw [← mul_assoc, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_mul]
  have lhs :
      ((↑a⁻¹ : R) + (↑b⁻¹ : R)) * (u : R) =
        ((a : R) + (b : R)) * ((c : R) * (d : R)) := by
    simp only [u, Units.val_mul, add_mul]
    calc
      (↑a⁻¹ : R) * ((a : R) * (b : R) * (c : R) * (d : R)) +
          (↑b⁻¹ : R) * ((a : R) * (b : R) * (c : R) * (d : R)) =
          (↑a⁻¹ : R) * ((a : R) * ((b : R) * ((c : R) * (d : R)))) +
          (↑b⁻¹ : R) * ((b : R) * ((a : R) * ((c : R) * (d : R)))) := by ac_rfl
      _ = _ := by simp only [cancel, add_comm]
  have rhs :
      ((↑c⁻¹ : R) + (↑d⁻¹ : R)) * (u : R) =
        ((c : R) + (d : R)) * ((a : R) * (b : R)) := by
    simp only [u, Units.val_mul, add_mul]
    calc
      (↑c⁻¹ : R) * ((a : R) * (b : R) * (c : R) * (d : R)) +
          (↑d⁻¹ : R) * ((a : R) * (b : R) * (c : R) * (d : R)) =
          (↑c⁻¹ : R) * ((c : R) * ((d : R) * ((a : R) * (b : R)))) +
          (↑d⁻¹ : R) * ((d : R) * ((c : R) * ((a : R) * (b : R)))) := by ac_rfl
      _ = _ := by simp only [cancel, add_comm]
  constructor
  · intro h
    rw [← lhs, ← rhs, h]
  · intro h
    have hc := congrArg ((↑u⁻¹ : R) * ·) (lhs.trans (h.trans rhs.symm))
    simpa only [mul_comm _ (u : R), cancel] using hc

/-- Fixed rational sums of two reciprocals give a product with a fixed integer value. -/
theorem Type2ReciprocalPairFactorization (a b x y : ℤ) (h : a * x * y = b * (x + y)) :
    (a * x - b) * (a * y - b) = b ^ 2 := by
  calc
    (a * x - b) * (a * y - b) = a * (a * x * y - b * (x + y)) + b ^ 2 := by ring
    _ = _ := by rw [h, sub_self, mul_zero, zero_add]

/-- For fractions with a shared denominator factor, every nonzero determinant,
including after an integer translation, has magnitude at least that factor. -/
theorem Type2CommonFactorCircularDeterminant {h f g : ℤ} (hf : h ∣ f) (hg : h ∣ g)
    (a b k : ℤ) :
    h ∣ a * g - b * f - (k * f) * g ∧
      (a * g - b * f - (k * f) * g ≠ 0 →
        h ≤ |a * g - b * f - (k * f) * g|) := by
  have hd : h ∣ a * g - b * f - (k * f) * g :=
    dvd_sub (dvd_sub (dvd_mul_of_dvd_right hg a) (dvd_mul_of_dvd_right hf b))
      (dvd_mul_of_dvd_right hg (k * f))
  exact ⟨hd, fun hne => Int.le_of_dvd (abs_pos.mpr hne) ((dvd_abs _ _).mpr hd)⟩

end Conjectures.Goldbach
