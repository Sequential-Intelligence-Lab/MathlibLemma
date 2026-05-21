import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.cauchyPowerSeries_zero
    (c : ℂ) (R : ℝ≥0) :
    Complex.cauchyPowerSeries (fun _ : ℂ => (0 : E)) c R = 0 :=
by
  sorry
