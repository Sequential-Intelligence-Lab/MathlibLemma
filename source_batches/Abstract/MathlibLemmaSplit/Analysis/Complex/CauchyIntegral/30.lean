import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.analyticOn_of_real_analytic
    {f : ℂ → ℂ} {s : Set ℂ}
    (hs : IsOpen s)
    (hf : AnalyticOn ℝ f s)
    (hcr : ∀ z ∈ s, Complex.conj (deriv f z) = 0) :
    AnalyticOn ℂ f s :=
by
  sorry
