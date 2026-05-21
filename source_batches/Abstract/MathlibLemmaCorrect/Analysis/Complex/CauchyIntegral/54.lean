import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.cauchyPowerSeries_smul
    (f : ℂ → E) (c : ℂ) (R : ℝ≥0) (a : ℂ) :
    Complex.cauchyPowerSeries (fun z => a • f z) c R
      =
      a • Complex.cauchyPowerSeries f c R :=
by
  sorry
