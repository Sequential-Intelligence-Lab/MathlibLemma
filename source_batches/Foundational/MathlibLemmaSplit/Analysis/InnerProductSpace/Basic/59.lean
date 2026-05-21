import Mathlib

lemma inner_le_norm_mul_norm_of_nonneg {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} (h : 0 ≤ re ⟪x, y⟫_𝕜) :
    re ⟪x, y⟫_𝕜 ≤ ‖x‖ * ‖y‖ := by
  sorry
