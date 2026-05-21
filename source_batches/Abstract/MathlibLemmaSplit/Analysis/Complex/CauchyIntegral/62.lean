import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma AnalyticOn.eq_of_eqOn_ball
    {f g : ℂ → E} {c : ℂ} {R : ℝ}
    (hf : AnalyticOn ℂ f (Metric.ball c R))
    (hg : AnalyticOn ℂ g (Metric.ball c R))
    (hR : 0 < R)
    (hfg : ∀ᵐ z ∈ Metric.ball c R, f z = g z) :
    EqOn f g (Metric.ball c R) :=
by
  sorry
