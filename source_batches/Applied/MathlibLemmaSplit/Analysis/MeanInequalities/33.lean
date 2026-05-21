import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.powerMean_mono_finset
    {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    (hf : ∀ i ∈ s, 0 ≤ f i) {p q : ℝ}
    (hqp : q ≤ p) :
    (∑ i ∈ s, f i ^ p) ^ (1 / p)
      ≤ (∑ i ∈ s, f i ^ q) ^ (1 / q) := by
  sorry

/-! 7. Expectations (`Finset.expect`) combined with Lᵖ and Hölder -/
