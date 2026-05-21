import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.analyticAt_of_restrictScalars
    {f : ℂ → E} {z : ℂ}
    (hf : AnalyticAt ℝ f z)
    (hCR : ∀ᶠ w in 𝓝 z, Complex.conj (deriv f w) = 0) :
    AnalyticAt ℂ f z :=
by
  sorry
