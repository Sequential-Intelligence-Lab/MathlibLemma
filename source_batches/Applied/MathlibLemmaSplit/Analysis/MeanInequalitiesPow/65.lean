import Mathlib

lemma ENNReal.power_mean_monotone
    (w z : ι → ℝ≥0∞) (hw' : ∑ i ∈ s, w i = 1)
    {p q : ℝ} (hp1 : 1 ≤ p) (hpq : p ≤ q) :
    (∑ i ∈ s, w i * z i ^ q) ^ (1 / q) ≤
      (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) := by
  sorry
