import Mathlib.Algebra.Ring.GeomSum

open Finset

namespace Conjectures.Goldbach

/-- An additive-character fiber has full mass at a trivial root and zero mass otherwise. -/
theorem Type2FourierAliasFull {R : Type*} [CommRing R] [IsDomain R]
    [DecidableEq R] (z : R) (length : ℕ) (hroot : z ^ length = 1) :
    (∑ j ∈ range length, z ^ j) = if z = 1 then (length : R) else 0 := by
  split_ifs with h
  · simp [h]
  · have hprod : (∑ j ∈ range length, z ^ j) * (z - 1) = 0 := by
      rw [geom_sum_mul, hroot, sub_self]
    exact (mul_eq_zero.mp hprod).resolve_right (sub_ne_zero.mpr h)

/-- Removing the one lift of exponent zero gives the centered divisibility factor. -/
theorem Type2FourierAliasFold {R : Type*} [CommRing R] [IsDomain R]
    [DecidableEq R] (z a : R) (length : ℕ) (hpos : 0 < length)
    (hroot : z ^ length = 1) :
    (∑ j ∈ (range length).erase 0, a * z ^ j) =
      a * ((if z = 1 then (length : R) else 0) - 1) := by
  have hmem : 0 ∈ range length := mem_range.mpr hpos
  have hsum := sum_erase_add (range length) (fun j => z ^ j) hmem
  rw [← mul_sum]
  congr 1
  rw [Type2FourierAliasFull z length hroot] at hsum
  simpa using eq_sub_of_add_eq hsum

end Conjectures.Goldbach
