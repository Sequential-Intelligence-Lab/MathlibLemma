import Mathlib

lemma real_inner_self_ne_zero {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x : E} :
    ⟪x, x⟫_ℝ ≠ 0 ↔ x ≠ 0 := by
  sorry
