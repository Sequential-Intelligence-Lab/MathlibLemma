import Mathlib

lemma NNReal.power_mean_le_min
    (z : ι → ℝ≥0) (hs : s.Nonempty) (p : ℝ) (hp0 : p ≤ 0) :
    (∑ i ∈ s, (1 / (Nat.card s)) * z i ^ p) ^ (1 / p) ≤
      s.inf' hs z := by
  sorry
