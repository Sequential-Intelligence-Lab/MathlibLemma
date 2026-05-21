import Mathlib

lemma real_inner_smul_smul_left {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) (a b : ℝ) :
    ⟪a • x, b • y⟫_ℝ = a * b * ⟪x, y⟫_ℝ := by
  sorry
