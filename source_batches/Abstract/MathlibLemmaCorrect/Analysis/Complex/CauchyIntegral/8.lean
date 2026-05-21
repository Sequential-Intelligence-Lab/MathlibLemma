import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_inv_pow_sub_center
    (c : ℂ) (R : ℝ) (n : ℕ) (hR : 0 < R) :
    ∮ z in Complex.circle c R, (z - c) ^ (-(n + 2 : ℤ)) = 0 :=
by
  sorry
