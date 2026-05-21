import Mathlib

lemma ENNReal.rpow_arith_mean_le_arith_mean_rpow_strict
    (w z : ι → ℝ≥0∞) (hw' : ∑ i ∈ s, w i = 1) {p : ℝ}
    (hp1 : 1 < p) (hne : ∃ i j ∈ s, z i ≠ z j) :
    (∑ i ∈ s, w i * z i) ^ p < ∑ i ∈ s, w i * z i ^ p := by
  sorry
