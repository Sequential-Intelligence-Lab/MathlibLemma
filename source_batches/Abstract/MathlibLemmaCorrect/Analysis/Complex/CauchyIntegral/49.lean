import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.integrableOn_annulus_of_integrableOn_ball_diff
    {f : ℂ → E} {c : ℂ} {R r : ℝ}
    (hr : 0 < r) (hR : r ≤ R)
    (hf₁ : IntegrableOn f (Metric.ball c R))
    (hf₂ : IntegrableOn f (Metric.ball c r)) :
    IntegrableOn f (Metric.ball c R \ Metric.closedBall c r) :=
by
  sorry
