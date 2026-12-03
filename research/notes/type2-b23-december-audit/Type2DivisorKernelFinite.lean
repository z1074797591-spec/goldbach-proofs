import Mathlib.NumberTheory.Divisors

open Finset

namespace Conjectures.Goldbach

/-- Reindex the complementary-divisor sum by its product. The common cutoff is on that product. -/
theorem Type2DivisorKernelFinite {A : Type*} [AddCommMonoid A]
    (m cap : ℕ) (f : ℕ → ℕ → A) :
    (∑ b ∈ m.divisors, ∑ r ∈ Icc 1 (cap / (m / b)), f ((m / b) * r) r) =
      ∑ q ∈ Icc 1 cap, ∑ b ∈ (m.divisors.filter (· ∣ q)), f q (q / b) := by
  classical
  let g (b : ℕ) := ∑ r ∈ Icc 1 (cap / b), f (b * r) r
  have hswap : (∑ b ∈ m.divisors, g (m / b)) = ∑ b ∈ m.divisors, g b := by
    exact (Nat.sum_divisorsAntidiagonal (fun _ b => g b)).symm.trans
      (Nat.sum_divisorsAntidiagonal' (fun _ b => g b))
  have hbox {b : ℕ} (hb : b ∈ m.divisors) :
      g b = ∑ q ∈ ((Icc 1 cap).filter (b ∣ ·)), f q (q / b) := by
    have hbpos := Nat.pos_of_mem_divisors hb
    apply sum_bij (fun r _ => b * r)
    · intro r hr
      obtain ⟨hrpos, hrle⟩ := mem_Icc.mp hr
      have hprod : b * r ≤ cap := by
        rw [Nat.mul_comm]
        exact (Nat.le_div_iff_mul_le hbpos).mp hrle
      exact mem_filter.mpr ⟨mem_Icc.mpr ⟨Nat.mul_pos hbpos hrpos, hprod⟩, dvd_mul_right b r⟩
    · intro r₁ _ r₂ _ heq
      exact Nat.eq_of_mul_eq_mul_left hbpos heq
    · intro q hq
      obtain ⟨hqrange, r, rfl⟩ := mem_filter.mp hq
      obtain ⟨hqpos, hqle⟩ := mem_Icc.mp hqrange
      refine ⟨r, mem_Icc.mpr ⟨Nat.pos_of_ne_zero ?_, ?_⟩, rfl⟩
      · rintro rfl
        simp at hqpos
      · apply (Nat.le_div_iff_mul_le hbpos).mpr
        rwa [Nat.mul_comm]
    · intro r _
      rw [Nat.mul_div_cancel_left _ hbpos]
  change (∑ b ∈ m.divisors, g (m / b)) = _
  rw [hswap]
  calc
    _ = ∑ b ∈ m.divisors, ∑ q ∈ ((Icc 1 cap).filter (b ∣ ·)), f q (q / b) :=
      sum_congr rfl (fun _ hb => hbox hb)
    _ = _ := by
      simp_rw [sum_filter]
      exact sum_comm

end Conjectures.Goldbach
