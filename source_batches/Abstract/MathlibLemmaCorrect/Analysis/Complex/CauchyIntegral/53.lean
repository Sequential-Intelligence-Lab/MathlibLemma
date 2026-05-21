import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.cauchyPowerSeries_add
    (f g : ℂ → E) (c : ℂ) (R : ℝ≥0) :
    Complex.cauchyPowerSeries (fun z => f z + g z) c R
      =
      Complex.cauchyPowerSeries f c R + Complex.cauchyPowerSeries g c R :=
by
  sorry
