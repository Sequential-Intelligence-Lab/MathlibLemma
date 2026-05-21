import Mathlib

lemma real_inner_le_norm_sq_left {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] (x y : E) :
    |⟪x, y⟫_ℝ| ≤ ‖x‖ ^ 2 := by
  sorry
