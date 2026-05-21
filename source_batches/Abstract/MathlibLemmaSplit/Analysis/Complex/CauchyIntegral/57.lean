import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.cauchyPowerSeries_const
    (c : ℂ) (R : ℝ≥0) (y : E) :
    Complex.cauchyPowerSeries (fun _ : ℂ => y) c R 0 = (2 * Real.pi * Complex.I : ℂ)⁻¹ • y :=
by
  sorry

/-! #### Higher derivatives and Cauchy-type bounds -/
