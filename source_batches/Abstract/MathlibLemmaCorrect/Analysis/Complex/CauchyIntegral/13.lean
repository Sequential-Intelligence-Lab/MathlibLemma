import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_translate
    (f : ℂ → E) (c : ℂ) (R : ℝ) (a : ℂ) :
    ∮ z in Complex.circle c R, f (z + a)
      =
      ∮ z in Complex.circle (c + a) R, f z :=
by
  sorry
