import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic

open Finset

namespace GoldbachType2Research

theorem coordinateVariation {ι : Type*} (s : Finset ι) (z : ι → ℂ) (F : ℂ →+ ℝ)
    (hF : ∀ u, |F u| ≤ ‖u‖) :
    (∑ i ∈ s, |F (z i)|) ≤
      ‖∑ i ∈ s.filter (fun i => 0 ≤ F (z i)), z i‖ +
      ‖∑ i ∈ s.filter (fun i => ¬ 0 ≤ F (z i)), z i‖ := by
  classical
  let plus := s.filter (fun i => 0 ≤ F (z i))
  let minus := s.filter (fun i => ¬ 0 ≤ F (z i))
  have hp : (∑ i ∈ plus, |F (z i)|) = F (∑ i ∈ plus, z i) := by
    rw [map_sum]
    apply sum_congr rfl
    intro i hi
    exact abs_of_nonneg (mem_filter.mp hi).2
  have hm : (∑ i ∈ minus, |F (z i)|) = -F (∑ i ∈ minus, z i) := by
    rw [map_sum, ← sum_neg_distrib]
    apply sum_congr rfl
    intro i hi
    exact abs_of_neg (lt_of_not_ge (mem_filter.mp hi).2)
  calc
    _ = (∑ i ∈ plus, |F (z i)|) + (∑ i ∈ minus, |F (z i)|) :=
      (sum_filter_add_sum_filter_not _ _ _).symm
    _ ≤ _ := by
      rw [hp, hm]
      exact add_le_add ((le_abs_self _).trans (hF _)) ((neg_le_abs _).trans (hF _))

/-- A uniform signed bound on every subfamily controls its total variation.
In particular, arbitrary choices of singleton windows cannot be expected
to give cancellation independently of the variation. -/
theorem someSubsetControlsVariation {ι : Type*} (s : Finset ι) (z : ι → ℂ) :
    ∃ t ⊆ s, (∑ i ∈ s, ‖z i‖) ≤ 4 * ‖∑ i ∈ t, z i‖ := by
  classical
  by_contra! h
  have coord (F : ℂ →+ ℝ) (hF : ∀ u, |F u| ≤ ‖u‖) :
      2 * (∑ i ∈ s, |F (z i)|) < ∑ i ∈ s, ‖z i‖ := by
    have h1 := h (s.filter (fun i => 0 ≤ F (z i))) (filter_subset _ _)
    have h2 := h (s.filter (fun i => ¬ 0 ≤ F (z i))) (filter_subset _ _)
    linarith only [h1, h2, coordinateVariation s z F hF]
  have hr := coord Complex.reCLM.toLinearMap.toAddMonoidHom Complex.abs_re_le_norm
  have hi := coord Complex.imCLM.toLinearMap.toAddMonoidHom Complex.abs_im_le_norm
  have hs : (∑ i ∈ s, ‖z i‖) ≤ (∑ i ∈ s, |(z i).re|) + ∑ i ∈ s, |(z i).im| := by
    rw [← sum_add_distrib]
    exact sum_le_sum (fun i _ => Complex.norm_le_abs_re_add_abs_im (z i))
  change 2 * (∑ i ∈ s, |(z i).re|) < ∑ i ∈ s, ‖z i‖ at hr
  change 2 * (∑ i ∈ s, |(z i).im|) < ∑ i ∈ s, ‖z i‖ at hi
  linarith only [hr, hi, hs]

end GoldbachType2Research
