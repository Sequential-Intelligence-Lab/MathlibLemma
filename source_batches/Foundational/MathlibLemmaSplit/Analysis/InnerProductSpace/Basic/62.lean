import Mathlib

lemma norm_sq_eq_real_inner_self {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] (x : E) :
    ‖x‖ ^ 2 = ⟪x, x⟫_ℝ := by
  sorry
