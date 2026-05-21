import Mathlib

lemma inner_sub_self_left {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : E) :
    ⟪x - y, x⟫_𝕜 = ⟪x, x⟫_𝕜 - ⟪y, x⟫_𝕜 := by
  sorry
