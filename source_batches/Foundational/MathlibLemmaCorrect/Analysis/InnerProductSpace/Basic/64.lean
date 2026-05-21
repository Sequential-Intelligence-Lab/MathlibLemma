import Mathlib

lemma real_inner_eq_zero_of_norm_add_eq_norm_sub {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y : E} (h : ‖x + y‖ = ‖x - y‖) :
    ⟪x, y⟫_ℝ = 0 := by
  sorry
