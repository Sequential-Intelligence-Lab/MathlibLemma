import Mathlib

lemma norm_sq_eq_inner_self_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] (x : E) :
    ‖x‖ ^ 2 = ⟪x, x⟫_ℝ := by
  sorry
