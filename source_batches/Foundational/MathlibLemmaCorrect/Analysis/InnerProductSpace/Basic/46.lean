import Mathlib

lemma real_inner_add_left_cancel {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y z : E} :
    ⟪x + y, z⟫_ℝ = ⟪x + z, z⟫_ℝ → ⟪y, z⟫_ℝ = ⟪z, z⟫_ℝ := by
  sorry
