import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_one_div_sub_center_pow_succ
    (c : ℂ) (R : ℝ) (n : ℕ) (hR : 0 < R) :
    ∮ z in Complex.circle c R, (1 / (z - c) ^ (n + 2)) = 0 :=
by
  sorry
