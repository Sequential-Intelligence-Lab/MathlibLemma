import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.L∞_le_Lp_finset
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (f : ι → ℝ) {p : ℝ} (hp : 1 ≤ p) :
    s.sup (fun i => |f i|)
      ≤ (∑ i ∈ s, |f i| ^ p) ^ (1 / p) := by
  sorry

/-! 10. Further small generic inequalities that could be useful elsewhere -/
