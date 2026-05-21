import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.expect_abs_le_Lp
    {ι : Type*} (s : Finset ι)
    (f : ι → ℝ) {p : ℝ}
    (hp : 1 ≤ p) :
    𝔼 i ∈ s, |f i| ≤
      (𝔼 i ∈ s, |f i| ^ p) ^ (1 / p) := by
  sorry
