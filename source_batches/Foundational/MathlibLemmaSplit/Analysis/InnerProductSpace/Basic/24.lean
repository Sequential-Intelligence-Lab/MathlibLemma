import Mathlib

lemma inner_nonpos_of_norm_add_le {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} (h : ‖x + y‖ ≤ max ‖x‖ ‖y‖) :
    re ⟪x, y⟫_𝕜 ≤ 0 := by
  sorry
