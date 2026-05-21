import Mathlib

lemma Real.geom_mean_eq_exp_log_mean
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    (∏ i in s, z i ^ (w i)) =
      Real.exp (∑ i ∈ s, w i * Real.log (z i)) := by
  sorry
