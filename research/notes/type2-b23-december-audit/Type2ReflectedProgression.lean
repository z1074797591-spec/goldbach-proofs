import Mathlib.Algebra.Group.AddChar

namespace Conjectures.Goldbach

open Finset

/-- A reflection on an affine image tests equality of the two restricted
characters. The ambient characters can differ on other cosets. -/
theorem Type2ReflectedProgression {G H R : Type*}
    [AddCommGroup G] [Fintype G] [AddCommGroup H] [CommRing R] [IsDomain R]
    (f : G →+ H) (a n : H) (χ ψ : AddChar H R) :
    ∑ k : G, χ (a + f k) * ψ (n - a - f k) =
      if χ.compAddMonoidHom f = ψ.compAddMonoidHom f
      then χ a * ψ (n - a) * (Fintype.card G : R) else 0 := by
  classical
  let δ := χ.compAddMonoidHom f - ψ.compAddMonoidHom f
  have hterm (k : G) :
      χ (a + f k) * ψ (n - a - f k) = (χ a * ψ (n - a)) * δ k := by
    rw [sub_eq_add_neg (n - a), AddChar.map_add_eq_mul, AddChar.map_add_eq_mul]
    simp only [δ, AddChar.sub_apply, AddChar.compAddMonoidHom_apply, map_neg]
    ac_rfl
  simp_rw [hterm]
  rw [← mul_sum, AddChar.sum_eq_ite]
  by_cases he : χ.compAddMonoidHom f = ψ.compAddMonoidHom f
  · simp [δ, he]
  · simp [δ, he, sub_eq_zero]

end Conjectures.Goldbach
