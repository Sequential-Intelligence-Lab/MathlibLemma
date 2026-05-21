import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem ENNReal.Lp_add_le_tsum
    {ι : Type*} (f g : ι → ℝ≥0∞)
    {p : ℝ} (hp : 1 ≤ p)
    (hf : Summable fun i => f i ^ p)
    (hg : Summable fun i => g i ^ p) :
    (Summable fun i => (f i + g i) ^ p) ∧
      (∑' i, (f i + g i) ^ p) ^ (1 / p)
        ≤ (∑' i, f i ^ p) ^ (1 / p)
          + (∑' i, g i ^ p) ^ (1 / p) := by
  sorry

/-! 9. Misc: norms of vectors in ℝⁿ and comparison to sup norm -/
