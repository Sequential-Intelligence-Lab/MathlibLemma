import Mathlib

lemma real_inner_add_left_iff {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y z w : E} :
    ⟪x + y, z⟫_ℝ = ⟪x + w, z⟫_ℝ ↔ ⟪y, z⟫_ℝ = ⟪w, z⟫_ℝ := by
  sorry
