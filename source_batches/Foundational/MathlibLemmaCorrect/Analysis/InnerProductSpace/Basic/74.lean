import Mathlib

lemma real_inner_sub_self_right {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ⟪x, x - y⟫_ℝ = ⟪x, x⟫_ℝ - ⟪x, y⟫_ℝ := by
  sorry
