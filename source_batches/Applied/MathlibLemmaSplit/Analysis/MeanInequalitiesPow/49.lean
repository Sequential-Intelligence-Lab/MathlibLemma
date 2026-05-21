import Mathlib

lemma NNReal.strict_mono_power_mean
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1)
    {p q : ℝ} (hp1 : 1 < p) (hpq : p < q)
    (hne : ∃ i j ∈ s, z i ≠ z j) :
    (∑ i ∈ s, w i * z i ^ q) ^ (1 / q) <
      (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) := by
  sorry
