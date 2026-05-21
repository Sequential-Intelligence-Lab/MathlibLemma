import Mathlib

lemma inner_zero_right_iff {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E] {x : E} :
    (∀ y, ⟪y, x⟫_𝕜 = 0) ↔ x = 0 := by
  sorry
