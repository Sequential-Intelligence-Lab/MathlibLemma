import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.inner_le_Lp_mul_Lq_zero_iff
    {ι : Type*} (s : Finset ι) {p q : ℝ}
    (hpq : p.HolderConjugate q)
    (f g : ι → ℝ)
    (hf : ∀ i ∈ s, 0 ≤ f i)
    (hg : ∀ i ∈ s, 0 ≤ g i) :
    (∑ i ∈ s, f i * g i) = 0
      ↔ (∀ i ∈ s, f i = 0) ∨ (∀ i ∈ s, g i = 0) := by
  sorry
