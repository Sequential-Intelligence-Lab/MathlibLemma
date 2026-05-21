import Mathlib

lemma real_inner_eq_iff_norm_sq_eq {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] {x y : E} :
    ⟪x, y⟫_ℝ = ⟪x, x⟫_ℝ ↔
      ‖y - x‖ ^ 2 = 0 := by
  sorry
