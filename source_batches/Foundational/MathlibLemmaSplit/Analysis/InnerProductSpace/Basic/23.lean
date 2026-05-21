import Mathlib

lemma real_inner_mul_self_le_inner_self_mul_inner_self {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ⟪x, y⟫_ℝ ^ 2 ≤ ⟪x, x⟫_ℝ * ⟪y, y⟫_ℝ := by
  sorry
