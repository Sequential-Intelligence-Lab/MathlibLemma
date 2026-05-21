import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.cauchyPowerSeries_comp_linear
    (f : ℂ → E) (c : ℂ) (R : ℝ≥0) (L : E →L[ℂ] F) :
    Complex.cauchyPowerSeries (fun z => L (f z)) c R
      =
      L ∘ₗ[ℂ] Complex.cauchyPowerSeries f c R :=
by
  sorry
