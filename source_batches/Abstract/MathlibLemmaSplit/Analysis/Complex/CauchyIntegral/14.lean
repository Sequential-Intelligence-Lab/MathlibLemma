import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_rotate
    (f : ℂ → E) (c : ℂ) (R : ℝ) (θ : ℝ) :
    ∮ z in Complex.circle c R, f (Complex.exp (θ * Complex.I) * (z - c) + c)
      =
      ∮ z in Complex.circle c R, f z :=
by
  sorry
