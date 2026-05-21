import Mathlib

lemma real_inner_sub_self_left {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ⟪x - y, x⟫_ℝ = ⟪x, x⟫_ℝ - ⟪y, x⟫_ℝ := by
  sorry
