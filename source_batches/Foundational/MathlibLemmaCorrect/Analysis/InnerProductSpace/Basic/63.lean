import Mathlib

lemma inner_eq_zero_of_norm_add_eq_norm_sub {𝕜 E : Type*}
    [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} (h : ‖x + y‖ = ‖x - y‖) :
    re ⟪x, y⟫_𝕜 = 0 := by
  sorry
