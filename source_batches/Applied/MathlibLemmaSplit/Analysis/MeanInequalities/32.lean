import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem ENNReal.Lp_le_Lq_finset
    {ι : Type*} (s : Finset ι) (f : ι → ℝ≥0∞)
    {p q : ℝ} (hp : 1 ≤ p) (hpq : p ≤ q)
    (hf : ∀ i ∈ s, f i < ⊤) :
    (∑ i ∈ s, f i ^ q) ^ (1 / q)
      ≤ (∑ i ∈ s, f i ^ p) ^ (1 / p) := by
  sorry
