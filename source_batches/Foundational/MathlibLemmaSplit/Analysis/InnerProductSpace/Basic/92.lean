import Mathlib

lemma inner_sub_eq_add_inner_sub_inner {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y z : E) :
    ⟪x - y, z⟫_𝕜 =
      ⟪x, z⟫_𝕜 - ⟪y, z⟫_𝕜 := by
  sorry
