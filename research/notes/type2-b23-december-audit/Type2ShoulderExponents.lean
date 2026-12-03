import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Type2ShoulderExponents

noncomputable section

def poissonThreshold (growth scale : ℝ) : ℝ :=
  2 * scale - 11 / 24 - growth - max 0 (scale - 1 / 3 + 2 * growth)

def burgessThreshold (growth scale : ℝ) : ℝ :=
  3 * scale / 2 - 25 / 96 - growth / 2 -
    (9 / 4) * max 0 (scale - 1 / 3 + 2 * growth)

def threshold (growth scale : ℝ) : ℝ :=
  max (poissonThreshold growth scale) (burgessThreshold growth scale)

private theorem max_growth {base growth : ℝ} (hgrowth : 0 ≤ growth) :
    max 0 (base + 2 * growth) ≤ max 0 base + 2 * growth := by
  apply max_le
  · linarith [le_max_left (0 : ℝ) base]
  · linarith [le_max_right (0 : ℝ) base]

theorem poisson_loss {growth : ℝ} (hgrowth : 0 ≤ growth) (scale : ℝ) :
    poissonThreshold 0 scale - 3 * growth ≤ poissonThreshold growth scale := by
  simp only [poissonThreshold, mul_zero, add_zero]
  linarith [max_growth (base := scale - 1 / 3) hgrowth]

theorem burgess_loss {growth : ℝ} (hgrowth : 0 ≤ growth) (scale : ℝ) :
    burgessThreshold 0 scale - 5 * growth ≤ burgessThreshold growth scale := by
  simp only [burgessThreshold, mul_zero, add_zero]
  linarith [max_growth (base := scale - 1 / 3) hgrowth]

theorem threshold_loss {growth : ℝ} (hgrowth : 0 ≤ growth) (scale : ℝ) :
    threshold 0 scale - 5 * growth ≤ threshold growth scale := by
  unfold threshold
  rcases le_total (poissonThreshold 0 scale) (burgessThreshold 0 scale) with h | h
  · rw [max_eq_right h]
    exact (burgess_loss hgrowth scale).trans (le_max_right _ _)
  · rw [max_eq_left h]
    linarith [poisson_loss hgrowth scale,
      le_max_left (poissonThreshold growth scale) (burgessThreshold growth scale)]

theorem shoulder_margin {left right : ℝ}
    (hleft : 1 / 4 ≤ left) (hleftUpper : left ≤ 1 / 3) (hright : 1 / 3 ≤ right) :
    1 / 3 + 1 / 4096 + 1 / 512 <
      (threshold (1 / 4096) left - 1 / 1024) +
      (threshold (1 / 4096) right - 1 / 1024) := by
  have hleftBase : 11 / 96 ≤ threshold 0 left := by
    have hb : 11 / 96 ≤ burgessThreshold 0 left := by
      unfold burgessThreshold
      rw [show left - 1 / 3 + 2 * (0 : ℝ) = left - 1 / 3 by ring,
        max_eq_left (sub_nonpos.mpr hleftUpper)]
      linarith
    exact hb.trans (le_max_right _ _)
  have hrightPoisson : right - 1 / 8 ≤ threshold 0 right := by
    have hp : right - 1 / 8 = poissonThreshold 0 right := by
      unfold poissonThreshold
      rw [show right - 1 / 3 + 2 * (0 : ℝ) = right - 1 / 3 by ring,
        max_eq_right (sub_nonneg.mpr hright)]
      ring
    exact hp.le.trans (le_max_left _ _)
  have hrightBurgess : 47 / 96 - 3 * right / 4 ≤ threshold 0 right := by
    have hb : 47 / 96 - 3 * right / 4 = burgessThreshold 0 right := by
      unfold burgessThreshold
      rw [show right - 1 / 3 + 2 * (0 : ℝ) = right - 1 / 3 by ring,
        max_eq_right (sub_nonneg.mpr hright)]
      ring
    exact hb.le.trans (le_max_right _ _)
  have hrightBase : 19 / 84 ≤ threshold 0 right := by
    linarith only [hrightPoisson, hrightBurgess]
  linarith only [hleftBase, hrightBase, threshold_loss (by norm_num : 0 ≤ (1 / 4096 : ℝ)) left,
    threshold_loss (by norm_num : 0 ≤ (1 / 4096 : ℝ)) right]

end

end Type2ShoulderExponents
