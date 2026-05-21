import Mathlib

lemma inner_add_right_cancel {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y z : E} :
    ⟪x, y + z⟫_𝕜 = ⟪x, y + x⟫_𝕜 → ⟪x, z⟫_𝕜 = ⟪x, x⟫_𝕜 := by
  sorry
