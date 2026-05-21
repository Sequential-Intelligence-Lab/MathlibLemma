import Mathlib

lemma Real.rpow_mean_le_mean_rpow_add
    (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) {p : ℝ} (hp1 : 1 ≤ p) :
    (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) ≤
      ∑ i ∈ s, w i * z i + 1 := by
  sorry
