import Mathlib

lemma inner_smul_smul_left {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : E) (a b : 𝕜) :
    ⟪a • x, b • y⟫_𝕜 = a† * b * ⟪x, y⟫_𝕜 := by
  sorry
