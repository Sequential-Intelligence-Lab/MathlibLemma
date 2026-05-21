import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.integrableOn_circle_of_continuousAt
    {f : ℂ → E} {c : ℂ} {R : ℝ}
    (hR : 0 ≤ R)
    (hf : ContinuousOn f (Metric.sphere c R)) :
    ∀ᶠ θ in Measure.ae, Integrable fun t => f (Complex.circleMap c R t) :=
by
  sorry
