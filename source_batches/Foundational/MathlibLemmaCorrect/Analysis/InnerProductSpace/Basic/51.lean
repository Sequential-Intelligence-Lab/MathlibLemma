import Mathlib

lemma inner_neg_left_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] (x y : E) :
    ⟪-x, y⟫_ℝ = -⟪x, y⟫_ℝ := by
  sorry
