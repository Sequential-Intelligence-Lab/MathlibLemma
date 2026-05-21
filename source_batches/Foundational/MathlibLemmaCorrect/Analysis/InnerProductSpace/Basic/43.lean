import Mathlib

lemma norm_sq_eq_inner_self_complex {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℂ E] (x : E) :
    (‖x‖ : ℂ) ^ 2 = ⟪x, x⟫_ℂ := by
  sorry
