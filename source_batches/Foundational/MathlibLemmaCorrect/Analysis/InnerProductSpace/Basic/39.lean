import Mathlib

lemma real_inner_add_add_left {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z w : E) :
    ⟪x + y, z + w⟫_ℝ =
      ⟪x, z⟫_ℝ + ⟪x, w⟫_ℝ + ⟪y, z⟫_ℝ + ⟪y, w⟫_ℝ := by
  sorry
