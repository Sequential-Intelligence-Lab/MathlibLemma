import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.expect_pow_le_pow_expect
    {ι : Type*} (s : Finset ι)
    (f : ι → ℝ) {p : ℝ}
    (hp : 1 ≤ p) (hf : ∀ i ∈ s, 0 ≤ f i) :
    𝔼 i ∈ s, f i ^ p
      ≥ (𝔼 i ∈ s, f i) ^ p := by
  sorry
