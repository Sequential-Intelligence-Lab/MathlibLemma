import Mathlib

lemma Real.eq_of_arith_mean_eq_rpow_mean {p : ℝ} {w z : ι → ℝ}
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) (hp1 : 1 < p)
    (hmean :
      ∑ i ∈ s, w i * z i = (∑ i ∈ s, w i * z i ^ p) ^ (1 / p)) :
    (∀ i j ∈ s, z i = z j) := by
  sorry
