import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.sum_mul_le_L1_L∞
    {ι : Type*} (s : Finset ι)
    (f g : ι → ℝ) :
    ∑ i ∈ s, |f i * g i|
      ≤ (∑ i ∈ s, |f i|) *
        (s.sup fun i => |g i|) := by
  sorry
