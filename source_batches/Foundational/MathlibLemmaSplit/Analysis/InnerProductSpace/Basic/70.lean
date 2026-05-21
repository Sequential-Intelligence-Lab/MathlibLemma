import Mathlib

lemma norm_inner_eq_sqrt_real_inner_self_complex {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℂ E]
    (x y : E) :
    ‖⟪x, y⟫_ℂ‖ = √((re ⟪x, y⟫_ℂ) ^ 2 + (im ⟪x, y⟫_ℂ) ^ 2) := by
  sorry
