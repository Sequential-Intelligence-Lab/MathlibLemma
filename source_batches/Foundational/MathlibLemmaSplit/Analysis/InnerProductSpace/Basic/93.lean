import Mathlib

lemma real_inner_sub_eq_add_inner_sub_inner {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z : E) :
    ⟪x - y, z⟫_ℝ =
      ⟪x, z⟫_ℝ - ⟪y, z⟫_ℝ := by
  sorry
