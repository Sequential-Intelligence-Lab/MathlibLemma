import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.analyticOn_of_restrictScalars
    {f : ℂ → E} {s : Set ℂ}
    (hf : AnalyticOn ℝ f s)
    (hCR : ∀ z ∈ s, Complex.conj (deriv f z) = 0) :
    AnalyticOn ℂ f s :=
by
  sorry

/-! #### Cardinality / countability lemmas around exceptional sets -/
