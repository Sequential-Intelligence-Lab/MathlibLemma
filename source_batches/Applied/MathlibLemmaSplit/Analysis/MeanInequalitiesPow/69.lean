import Mathlib

lemma ENNReal.rpow_le_of_le_one_mean
    (w z : ι → ℝ≥0∞) (hw' : ∑ i ∈ s, w i = 1)
    {p : ℝ} (hp1 : 1 ≤ p)
    (hmean : ∑ i ∈ s, w i * z i ≤ 1) :
    (∑ i ∈ s, w i * z i ^ p) ≤ 1 := by
  sorry
