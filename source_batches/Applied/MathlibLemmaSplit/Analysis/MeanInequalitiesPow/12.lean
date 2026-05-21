import Mathlib

lemma Real.geom_mean_le_harm_mean
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    (∏ i in s, z i ^ (w i)) ≤
      (∑ i ∈ s, w i / z i)⁻¹ := by
  sorry
