import Mathlib

lemma inner_smul_left_injective {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x : E} (hx : x ≠ 0) :
    Function.Injective fun r : 𝕜 => ⟪r • x, x⟫_𝕜 := by
  sorry
