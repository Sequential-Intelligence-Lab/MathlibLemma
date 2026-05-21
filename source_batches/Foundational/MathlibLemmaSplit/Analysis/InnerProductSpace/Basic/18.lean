import Mathlib

lemma inner_eq_left_iff_forall_inner_sub_eq_zero {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x y : E} :
    x = y ↔ ∀ z, ⟪x - y, z⟫_𝕜 = 0 := by
  sorry
