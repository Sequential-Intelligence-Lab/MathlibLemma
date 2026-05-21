import Mathlib

lemma Real.hasDerivAt_log_rpow_mean
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) {p : ℝ} (hp : p ≠ 0) :
    HasDerivAt
      (fun p => Real.log ((∑ i ∈ s, w i * z i ^ p) ^ (1 / p)))
      ( (∑ i ∈ s, w i * z i ^ p * Real.log (z i)) / (∑ i ∈ s, w i * z i ^ p)
        - Real.log (∑ i ∈ s, w i * z i ^ p) / p )
      p := by
  sorry
