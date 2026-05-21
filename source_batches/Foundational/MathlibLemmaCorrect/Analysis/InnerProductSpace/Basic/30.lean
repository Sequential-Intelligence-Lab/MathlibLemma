import Mathlib

lemma inner_self_eq_zero_of_isometry_map_eq_zero {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedAddCommGroup F]
    [InnerProductSpace 𝕜 E] [InnerProductSpace 𝕜 F]
    (f : E →ₗᵢ[𝕜] F) {x : E} (hx : f x = 0) :
    ⟪x, x⟫_𝕜 = 0 := by
  sorry
