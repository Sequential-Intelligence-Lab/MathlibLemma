import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma AnalyticOn.comp_im
    {f : ℝ → E} {s : Set ℝ}
    (hf : AnalyticOn ℝ f s) :
    AnalyticOn ℂ (fun z : ℂ => f z.im) {z : ℂ | z.im ∈ s} :=
by
  sorry
