import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.expect_geometric_mean_le_expect_arith_mean
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (f : ι → ℝ) (hf : ∀ i ∈ s, 0 ≤ f i) :
    (∏ i ∈ s, f i) ^ (1 / (s.card : ℝ))
      ≤ 𝔼 i ∈ s, f i := by
  sorry
