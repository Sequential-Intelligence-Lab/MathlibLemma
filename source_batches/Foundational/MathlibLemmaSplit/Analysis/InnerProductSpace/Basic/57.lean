import Mathlib

lemma real_inner_le_norm_sq_right {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] (x y : E) :
    |⟪x, y⟫_ℝ| ≤ ‖y‖ ^ 2 := by
  sorry
