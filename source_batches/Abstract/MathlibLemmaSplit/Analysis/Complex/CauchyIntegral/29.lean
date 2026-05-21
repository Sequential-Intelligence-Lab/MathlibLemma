import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.analyticOn_iff_real_analytic_and_cr
    {f : ℂ → ℂ} {s : Set ℂ} (hs : IsOpen s) :
    AnalyticOn ℂ f s
      ↔ AnalyticOn ℝ f s ∧
          (∀ z ∈ s, Complex.conj (deriv f z) = 0) :=
by
  sorry
