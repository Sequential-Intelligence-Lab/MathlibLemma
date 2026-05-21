import Mathlib

lemma real_inner_eq_zero_iff_norm_add_sq_eq {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ⟪x, y⟫_ℝ = 0 ↔ ‖x + y‖ ^ 2 = ‖x‖ ^ 2 + ‖y‖ ^ 2 := by
  sorry
