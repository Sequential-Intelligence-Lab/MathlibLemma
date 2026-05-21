import Mathlib

lemma real_inner_mul_self_eq_zero_iff {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y : E} :
    ⟪x, y⟫_ℝ * ⟪x, y⟫_ℝ = 0 ↔ ⟪x, y⟫_ℝ = 0 := by
  sorry
