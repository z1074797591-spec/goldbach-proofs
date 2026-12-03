import Mathlib.NumberTheory.Divisors

open Finset

namespace Conjectures.Goldbach

/-- Split a bounded divisor sum into a reduced denominator and its complementary factor. -/
theorem Type2CoprimePrefixReindex {R : Type*} [AddCommMonoid R]
    (cap modulus : ℕ) (f : ℕ → ℕ → R) :
    (∑ v ∈ ((Icc 1 cap).filter (Nat.Coprime · modulus)),
      ∑ d ∈ v.divisors, f d (v / d)) =
    ∑ d ∈ ((Icc 1 cap).filter (Nat.Coprime · modulus)),
      ∑ r ∈ ((Icc 1 (cap / d)).filter (Nat.Coprime · modulus)), f d r := by
  classical
  simp_rw [← Nat.sum_divisorsAntidiagonal]
  let good := (Icc 1 cap).filter (Nat.Coprime · modulus)
  let tail (d : ℕ) := (Icc 1 (cap / d)).filter (Nat.Coprime · modulus)
  rw [Finset.sum_sigma' good (fun v => v.divisorsAntidiagonal) (fun _ p => f p.1 p.2),
    Finset.sum_sigma' good tail f]
  refine sum_bij' (fun x _ => ⟨x.2.1, x.2.2⟩)
    (fun x _ => ⟨x.1 * x.2, (x.1, x.2)⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨v, d, r⟩ hv
    obtain ⟨hv', hdr⟩ := mem_sigma.mp hv
    obtain ⟨hvRange, hvUnit⟩ := mem_filter.mp hv'
    obtain ⟨hmul, hvne⟩ := Nat.mem_divisorsAntidiagonal.mp hdr
    have hPos : 0 < d * r := by rwa [hmul, Nat.pos_iff_ne_zero]
    have hd : 0 < d := Nat.pos_of_ne_zero (left_ne_zero_of_mul hPos.ne')
    have hr : 0 < r := Nat.pos_of_ne_zero (right_ne_zero_of_mul hPos.ne')
    have hbound : d * r ≤ cap := hmul ▸ (mem_Icc.mp hvRange).2
    have hunit : d.Coprime modulus ∧ r.Coprime modulus :=
      Nat.coprime_mul_iff_left.mp (hmul ▸ hvUnit)
    refine mem_sigma.mpr ⟨mem_filter.mpr ⟨mem_Icc.mpr ⟨hd, ?_⟩, hunit.1⟩,
      mem_filter.mpr ⟨mem_Icc.mpr ⟨hr, ?_⟩, hunit.2⟩⟩
    · exact (Nat.le_mul_of_pos_right d hr).trans hbound
    · exact (Nat.le_div_iff_mul_le hd).mpr (by simpa only [Nat.mul_comm] using hbound)
  · rintro ⟨d, r⟩ hdr
    obtain ⟨hd', hr'⟩ := mem_sigma.mp hdr
    obtain ⟨hdRange, hdUnit⟩ := mem_filter.mp hd'
    obtain ⟨hrRange, hrUnit⟩ := mem_filter.mp hr'
    obtain ⟨hd, _⟩ := mem_Icc.mp hdRange
    obtain ⟨hr, hrCap⟩ := mem_Icc.mp hrRange
    have hprod : 0 < d * r := Nat.mul_pos hd hr
    have hbound : d * r ≤ cap := by
      rw [Nat.mul_comm]
      exact (Nat.le_div_iff_mul_le hd).mp hrCap
    exact mem_sigma.mpr ⟨mem_filter.mpr ⟨mem_Icc.mpr ⟨hprod, hbound⟩,
      Nat.coprime_mul_iff_left.mpr ⟨hdUnit, hrUnit⟩⟩,
      Nat.mem_divisorsAntidiagonal.mpr ⟨rfl, hprod.ne'⟩⟩
  · rintro ⟨v, d, r⟩ hv
    have hmul : d * r = v := (Nat.mem_divisorsAntidiagonal.mp (mem_sigma.mp hv).2).1
    exact congrArg (fun t => (⟨t, (d, r)⟩ : Sigma fun _ : ℕ => ℕ × ℕ)) hmul
  · intro x _
    rfl
  · intro x _
    rfl

end Conjectures.Goldbach
