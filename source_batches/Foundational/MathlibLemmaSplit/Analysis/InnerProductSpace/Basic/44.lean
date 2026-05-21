import Mathlib

lemma inner_add_left_cancel {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y z : E} :
    ⟪x + y, z⟫_𝕜 = ⟪x + z, z⟫_𝕜 → ⟪y, z⟫_𝕜 = ⟪z, z⟫_𝕜 := by
  sorry
