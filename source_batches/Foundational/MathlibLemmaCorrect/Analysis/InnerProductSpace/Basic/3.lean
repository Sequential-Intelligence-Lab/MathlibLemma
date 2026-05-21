import Mathlib

lemma inner_smul_right_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) (r : ℝ) :
    ⟪x, r • y⟫_ℝ = r * ⟪x, y⟫_ℝ := by
  sorry
