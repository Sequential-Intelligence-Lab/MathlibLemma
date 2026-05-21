import Mathlib

lemma real_inner_add_right_iff {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y z w : E} :
    ⟪x, y + z⟫_ℝ = ⟪x, y + w⟫_ℝ ↔ ⟪x, z⟫_ℝ = ⟪x, w⟫_ℝ := by
  sorry
