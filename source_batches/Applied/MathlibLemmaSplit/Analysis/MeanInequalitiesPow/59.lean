import Mathlib

lemma NNReal.power_mean_antitone_neg_exponent
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1)
    {p q : ℝ} (hp0 : p ≤ 0) (hpq : p ≤ q) :
    (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) ≥
      (∑ i ∈ s, w i * z i ^ q) ^ (1 / q) := by
  sorry
