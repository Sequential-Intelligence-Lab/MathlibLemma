import Mathlib

lemma norm_inner_eq_sqrt_real_inner_self {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ‖⟪x, y⟫_ℝ‖ = √(⟪x, y⟫_ℝ ^ 2) := by
  sorry
