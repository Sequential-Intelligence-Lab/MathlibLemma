import Mathlib

lemma inner_mul_self_le_inner_self_mul_inner_self {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : E) :
    ‖⟪x, y⟫_𝕜‖ ^ 2 ≤ (re ⟪x, x⟫_𝕜) * (re ⟪y, y⟫_𝕜) := by
  sorry
