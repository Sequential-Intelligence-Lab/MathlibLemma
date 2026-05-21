import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma AnalyticOn.comp_real_to_complex
    {f : ℝ → E} {s : Set ℝ}
    (hf : AnalyticOn ℝ f s) :
    AnalyticOn ℂ (fun z : ℂ => f z.re) {z : ℂ | z.re ∈ s} :=
by
  sorry
