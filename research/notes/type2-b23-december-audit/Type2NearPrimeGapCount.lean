import Mathlib.NumberTheory.Divisors
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic

open Finset

namespace GoldbachType2Research

/-- Tuples are indexed as the positive gap h, the coefficient c of the smaller
cofactor, the larger cofactor p, and its coefficient a. -/
def positiveGapSolutions (n D C A : ℕ) : Finset (ℕ × ℕ × ℕ × ℕ) :=
  ((Icc 1 D) ×ˢ ((Icc 1 C) ×ˢ ((Icc 1 n) ×ˢ (Icc 1 A)))).filter
    (fun x => x.1 < x.2.2.1 ∧ x.2.2.2 * x.2.2.1 + x.2.1 * (x.2.2.1 - x.1) = n)

/-- The positive-gap solutions inject into the divisor fibres of n + c*h.
A restriction to primes or further intervals only reduces the cardinality. -/
theorem positiveGapSolutionCount {n D C A R : ℕ} (hn : 0 < n)
    (hR : ∀ h ∈ Icc 1 D, ∀ c ∈ Icc 1 C, ((n + c * h).divisors).card ≤ R) :
    (positiveGapSolutions n D C A).card ≤ D * C * R := by
  classical
  let fibre (hc : ℕ × ℕ) :=
    (n + hc.2 * hc.1).divisors.image (fun p => (hc.1, hc.2, p))
  let target := ((Icc 1 D) ×ˢ (Icc 1 C)).biUnion fibre
  let project (x : ℕ × ℕ × ℕ × ℕ) := (x.1, x.2.1, x.2.2.1)
  have inside (x : ℕ × ℕ × ℕ × ℕ) (hx : x ∈ positiveGapSolutions n D C A) :
      project x ∈ target := by
    obtain ⟨h, c, p, a⟩ := x
    have hh := mem_product.mp (mem_filter.mp hx).1
    have hc := mem_product.mp hh.2
    obtain ⟨hgap, heq⟩ := (mem_filter.mp hx).2
    change h < p at hgap
    change a * p + c * (p - h) = n at heq
    refine mem_biUnion.mpr ⟨(h,c), mem_product.mpr ⟨hh.1,hc.1⟩, mem_image.mpr ⟨p, ?_, rfl⟩⟩
    refine Nat.mem_divisors.mpr ⟨⟨a + c, ?_⟩, by omega⟩
    calc
      n + c * h = a * p + c * (p - h) + c * h := by rw [heq]
      _ = p * (a + c) := by
        rw [add_assoc, ← mul_add, Nat.sub_add_cancel hgap.le]
        ring
  have inj : Set.InjOn project (↑(positiveGapSolutions n D C A) : Set (ℕ × ℕ × ℕ × ℕ)) := by
    rintro ⟨h, c, p, a⟩ hx ⟨h', c', p', a'⟩ hy he
    change (h, c, p) = (h', c', p') at he
    have hh : h = h' := (Prod.mk.inj he).1
    have hc : c = c' := (Prod.mk.inj (Prod.mk.inj he).2).1
    have hp : p = p' := (Prod.mk.inj (Prod.mk.inj he).2).2
    subst h'
    subst c'
    subst p'
    have hxF := (mem_filter.mp (show (h, c, p, a) ∈ positiveGapSolutions n D C A from hx)).2
    have hyF := (mem_filter.mp (show (h, c, p, a') ∈ positiveGapSolutions n D C A from hy)).2
    change h < p ∧ a * p + c * (p - h) = n at hxF
    change h < p ∧ a' * p + c * (p - h) = n at hyF
    have heq : a * p = a' * p := by omega
    have ha : a = a' := Nat.eq_of_mul_eq_mul_right (by omega) heq
    rw [ha]
  calc
    _ ≤ target.card := card_le_card_of_injOn project inside inj
    _ ≤ ∑ hc ∈ (Icc 1 D) ×ˢ (Icc 1 C), (fibre hc).card := card_biUnion_le
    _ ≤ ∑ _hc ∈ (Icc 1 D) ×ˢ (Icc 1 C), R := by
      apply sum_le_sum
      intro hc hhc
      exact card_image_le.trans (hR hc.1 (mem_product.mp hhc).1 hc.2 (mem_product.mp hhc).2)
    _ = _ := by simp [Nat.card_Icc, mul_assoc]

end GoldbachType2Research
