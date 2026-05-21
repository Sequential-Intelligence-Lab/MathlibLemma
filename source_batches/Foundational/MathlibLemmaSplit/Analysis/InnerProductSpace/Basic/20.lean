import Mathlib

lemma inner_map_isometry {𝕜 E F : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [SeminormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (f : E →ₗᵢ[𝕜] F) (x y : E) :
    ⟪f x, f y⟫_𝕜 = ⟪x, y⟫_𝕜 := by
  sorry
