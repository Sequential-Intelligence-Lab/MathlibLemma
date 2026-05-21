import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem NNReal.geom_mean_le_rpow_mean
    {ι : Type*} (s : Finset ι) (f : ι → ℝ≥0)
    (hs : s.Nonempty) (p : ℝ) (hp : 0 < p) :
    (∏ i ∈ s, f i) ^ (1 / (s.card : ℝ))
      ≤ (∑ i ∈ s, f i ^ p) ^ (1 / (p * (s.card : ℝ))) := by
  sorry
