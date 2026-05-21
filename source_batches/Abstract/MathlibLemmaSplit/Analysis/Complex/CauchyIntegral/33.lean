import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma AnalyticOn.comp_complexOfReal
    {f : ℂ → E} {s : Set ℝ}
    (hf : AnalyticOn ℂ f (Complex.ofReal ⁻¹' (s.map (fun x => (x : ℂ))))) :
    AnalyticOn ℝ (fun x => f x) s :=
by
  sorry
