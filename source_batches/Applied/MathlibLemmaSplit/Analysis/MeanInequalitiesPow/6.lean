import Mathlib

lemma Real.strict_mono_rpow_mean_in_exponent
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 < w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) {p q : ℝ} (hp1 : 1 < p) (hpq : p < q)
    (hne : ∃ i j ∈ s, z i ≠ z j) :
    (∑ i ∈ s, w i * z i ^ q) ^ (1 / q) < (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) := by
  sorry
