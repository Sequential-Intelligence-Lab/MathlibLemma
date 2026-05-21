import Mathlib

lemma inner_add_left_iff {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y z w : E} :
    ⟪x + y, z⟫_𝕜 = ⟪x + w, z⟫_𝕜 ↔ ⟪y, z⟫_𝕜 = ⟪w, z⟫_𝕜 := by
  sorry
