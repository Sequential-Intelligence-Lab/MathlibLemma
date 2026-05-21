import Mathlib

lemma Real.continuous_rpow_mean_in_exponent
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    Continuous fun p : ℝ => (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) := by
  sorry
