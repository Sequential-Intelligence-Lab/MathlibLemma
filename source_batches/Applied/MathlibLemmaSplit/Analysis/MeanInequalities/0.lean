import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.geom_mean_le_arith_mean_weighted_strict_of_exists_lt
    {ι : Type*} (s : Finset ι) (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i)
    (hstrict : ∃ i ∈ s, ∃ j ∈ s, z i < z j) :
    ∏ i ∈ s, z i ^ w i < ∑ i ∈ s, w i * z i := by
  sorry
