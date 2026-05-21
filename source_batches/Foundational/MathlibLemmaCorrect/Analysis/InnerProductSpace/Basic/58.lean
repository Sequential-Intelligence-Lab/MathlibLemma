import Mathlib

lemma inner_le_norm_mul_norm_of_nonneg_real {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y : E} (h : 0 ≤ ⟪x, y⟫_ℝ) :
    ⟪x, y⟫_ℝ ≤ ‖x‖ * ‖y‖ := by
  sorry
