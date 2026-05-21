import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.expect_mul_le_Lp_Lq
    {ι : Type*} (s : Finset ι)
    (f g : ι → ℝ) {p q : ℝ}
    (hpq : p.HolderConjugate q) :
    𝔼 i ∈ s, f i * g i
      ≤ (𝔼 i ∈ s, |f i| ^ p) ^ (1 / p) *
        (𝔼 i ∈ s, |g i| ^ q) ^ (1 / q) := by
  sorry
