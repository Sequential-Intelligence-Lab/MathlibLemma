import Mathlib

lemma real_inner_add_right_cancel {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y z : E} :
    ⟪x, y + z⟫_ℝ = ⟪x, y + x⟫_ℝ → ⟪x, z⟫_ℝ = ⟪x, x⟫_ℝ := by
  sorry
