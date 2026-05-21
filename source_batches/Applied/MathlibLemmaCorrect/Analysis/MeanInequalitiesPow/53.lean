import Mathlib

lemma NNReal.arith_mean_le_rpow_mean_iff
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1)
    {p : ℝ} (hp1 : 1 < p) :
    ∑ i ∈ s, w i * z i ≤
        (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) ∧
      ((∑ i ∈ s, w i * z i =
        (∑ i ∈ s, w i * z i ^ p) ^ (1 / p))
        ↔ ∀ i j ∈ s, z i = z j) := by
  sorry
