import Mathlib

lemma real_inner_nonpos_of_norm_add_le {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y : E} (h : ‖x + y‖ ≤ max ‖x‖ ‖y‖) :
    ⟪x, y⟫_ℝ ≤ 0 := by
  sorry
