import Mathlib

lemma Real.arith_mean_le_rpow_mean_iff
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) {p : ℝ} (hp1 : 1 < p) :
    ∑ i ∈ s, w i * z i ≤ (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) ∧
      (∑ i ∈ s, w i * z i = (∑ i ∈ s, w i * z i ^ p) ^ (1 / p)
        ↔ ∀ i j ∈ s, z i = z j) := by
  sorry
