import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_const_sub_inv
    (c w : ℂ) (R : ℝ) :
    ∮ z in Complex.circle c R, (z - w)⁻¹ = ∮ z in Complex.circle 0 R, (z - (w - c))⁻¹ :=
by
  sorry
