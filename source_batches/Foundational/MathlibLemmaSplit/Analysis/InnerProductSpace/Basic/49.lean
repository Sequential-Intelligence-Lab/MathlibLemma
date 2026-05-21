import Mathlib

lemma inner_eq_iff_norm_sq_eq {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] {x y : E} :
    ⟪x, y⟫_𝕜 = ⟪x, x⟫_𝕜 ↔
      ‖y - x‖ ^ 2 = 0 := by
  sorry
