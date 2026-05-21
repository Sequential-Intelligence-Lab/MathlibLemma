import Mathlib

lemma inner_zero_left_iff {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E] {x : E} :
    (∀ y, ⟪x, y⟫_𝕜 = 0) ↔ x = 0 := by
  sorry
