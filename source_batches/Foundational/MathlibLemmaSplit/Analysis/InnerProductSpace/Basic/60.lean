import Mathlib

lemma inner_eq_zero_of_norm_add_sq_eq_norm_sq_add_norm_sq {𝕜 E : Type*}
    [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} (h : ‖x + y‖ ^ 2 = ‖x‖ ^ 2 + ‖y‖ ^ 2) :
    ⟪x, y⟫_𝕜 = 0 := by
  sorry
