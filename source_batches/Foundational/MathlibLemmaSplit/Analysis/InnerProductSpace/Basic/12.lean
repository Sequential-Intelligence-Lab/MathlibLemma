import Mathlib

lemma inner_eq_zero_iff_norm_add_sq_eq {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : E) :
    ⟪x, y⟫_𝕜 = 0 ↔ ‖x + y‖ ^ 2 = ‖x‖ ^ 2 + ‖y‖ ^ 2 := by
  sorry
