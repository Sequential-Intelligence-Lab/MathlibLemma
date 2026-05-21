import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.cauchyPowerSeries_radius_eq
    (f : ℂ → E) (c : ℂ) (R : ℝ≥0) (S : ℝ≥0) :
    Complex.cauchyPowerSeries f c R =
      Complex.cauchyPowerSeries f c S :=
by
  sorry
