import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.integrableOn_closedBall_of_integrableOn_annulus
    {f : ℂ → E} {c : ℂ} {R r : ℝ}
    (hr : 0 < r) (hR : r ≤ R)
    (hf : IntegrableOn f (Metric.closedBall c R \ Metric.ball c r)) :
    IntegrableOn f (Metric.closedBall c R) :=
by
  sorry
