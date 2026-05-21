import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.Lp_le_L∞_finset
    {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    {p : ℝ} (hp : 1 ≤ p) :
    (∑ i ∈ s, |f i| ^ p) ^ (1 / p)
      ≤ (s.sup fun i => |f i|) *
        (s.card : ℝ) ^ (1 / p) := by
  sorry
