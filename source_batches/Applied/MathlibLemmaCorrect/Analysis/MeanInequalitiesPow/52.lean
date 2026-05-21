import Mathlib

lemma NNReal.geom_mean_le_arith_mean
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1) :
    (∏ i in s, z i ^ (w i.toReal)) ≤
      ∑ i ∈ s, w i * z i := by
  sorry
