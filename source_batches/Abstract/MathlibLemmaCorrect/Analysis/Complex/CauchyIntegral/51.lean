import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.integrable_circle_smul
    {f : ℂ → E} {c : ℂ} {R : ℝ}
    (hf : Integrable (fun t : ℝ => f (Complex.circleMap c R t))) (a : ℂ) :
    Integrable (fun t : ℝ => a • f (Complex.circleMap c R t)) :=
by
  sorry

/-! #### Power series / Cauchy representation lemmas -/
