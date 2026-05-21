import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.ae_eq_of_integral_circle_eq_zero
    {f : ℂ → ℂ}
    (hf : LocallyIntegrable f)
    (h : ∀ c R, 0 < R → (∮ z in Complex.circle c R, f z) = 0) :
    f =ᵐ[Measure.volume] 0 :=
by
  sorry
