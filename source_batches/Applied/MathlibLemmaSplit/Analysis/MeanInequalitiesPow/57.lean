import Mathlib

lemma NNReal.max_le_power_mean
    (z : ι → ℝ≥0) (hs : s.Nonempty) (p : ℝ) (hp1 : 1 ≤ p) :
    s.sup' hs z ≤ (∑ i ∈ s, (1 / (Nat.card s)) * z i ^ p) ^ (1 / p) := by
  sorry
