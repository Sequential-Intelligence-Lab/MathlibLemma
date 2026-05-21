import Mathlib

lemma norm_inner_le_norm_sq_right {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] (x y : E) :
    ‖⟪x, y⟫_𝕜‖ ≤ ‖y‖ ^ 2 := by
  sorry
