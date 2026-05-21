import Mathlib

lemma ENNReal.eq_of_rpow_mean_eq
    (w z : ι → ℝ≥0∞) (hw' : ∑ i ∈ s, w i = 1)
    {p : ℝ} (hp1 : 1 < p)
    (h : (∑ i ∈ s, w i * z i) ^ p = ∑ i ∈ s, w i * z i ^ p) :
    ∀ i j ∈ s, z i = z j := by
  sorry
