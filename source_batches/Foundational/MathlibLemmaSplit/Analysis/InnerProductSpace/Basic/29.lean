import Mathlib

lemma real_inner_mul_inner_self_eq_norm_mul_norm_iff {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] {x y : E} :
    |⟪x, y⟫_ℝ| = ‖x‖ * ‖y‖ ↔
      (x = 0 ∨ ∃ r : ℝ, r ≠ 0 ∧ y = r • x) := by
  sorry
