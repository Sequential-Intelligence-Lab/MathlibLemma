import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.preconnected_preimage_line
    {f : ℂ → ℂ} (hf : Continuous f) (a : ℂ) :
    IsPreconnected (f ⁻¹' {z | z.re = a.re}) :=
by
  sorry
