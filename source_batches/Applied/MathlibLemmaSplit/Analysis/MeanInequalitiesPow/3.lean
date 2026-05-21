import Mathlib

lemma Real.eq_of_pow_arith_mean_eq_arith_mean_pow {w z : ι → ℝ}
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) {p : ℝ} (hp1 : 1 < p)
    (h :
      (∑ i ∈ s, w i * z i) ^ p = ∑ i ∈ s, w i * z i ^ p) :
    (∀ i j ∈ s, z i = z j) := by
  sorry
