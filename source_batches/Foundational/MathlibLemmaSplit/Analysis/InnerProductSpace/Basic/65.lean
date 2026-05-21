import Mathlib

lemma inner_mul_inner_self_eq_zero_iff {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} :
    ⟪x, y⟫_𝕜 * ⟪y, x⟫_𝕜 = 0 ↔ ⟪x, y⟫_𝕜 = 0 := by
  sorry
