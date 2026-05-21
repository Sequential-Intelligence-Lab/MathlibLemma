import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.expect_log_le_log_expect
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (f : ι → ℝ) (hf : ∀ i ∈ s, 0 < f i) :
    𝔼 i ∈ s, Real.log (f i)
      ≤ Real.log (𝔼 i ∈ s, f i) := by
  sorry

/-! 8. Inequalities for `tsum` versions in ℝ, NNReal, ENNReal -/
