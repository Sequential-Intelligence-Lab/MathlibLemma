import Mathlib

lemma Real.rpow_arith_mean_le_arith_mean_rpow_strict
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 < w i)
    (hw' : ∑ i ∈ s, w i = 1) (hz : ∀ i ∈ s, 0 ≤ z i)
    {p : ℝ} (hp1 : 1 < p) (hne : ∃ i j ∈ s, z i ≠ z j) :
    (∑ i ∈ s, w i * z i) ^ p < ∑ i ∈ s, w i * z i ^ p := by
  sorry
