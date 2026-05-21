import Mathlib

lemma inner_smul_left_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) (r : ℝ) :
    ⟪r • x, y⟫_ℝ = r * ⟪x, y⟫_ℝ := by
  sorry
