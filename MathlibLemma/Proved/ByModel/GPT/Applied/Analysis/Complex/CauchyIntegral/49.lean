import Mathlib

/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

open MeasureTheory

namespace Complex

/-! #### Rectangle / annulus / circle integral related lemmas -/

variable [MeasureSpace ℂ]

lemma integrableOn_annulus_of_integrableOn_ball_diff
    {f : ℂ → E} {c : ℂ} {R r : ℝ}
    (hr : 0 < r) (hR : r ≤ R)
    (hf₁ : IntegrableOn f (Metric.ball c R))
    (hf₂ : IntegrableOn f (Metric.ball c r)) :
    IntegrableOn f (Metric.ball c R \ Metric.closedBall c r) :=
by
  -- The annulus is a subset of the outer ball.
  have hsubset :
      Metric.ball c R \ Metric.closedBall c r ⊆ Metric.ball c R :=
  by
    intro x hx
    exact hx.1
  -- Use monotonicity of `IntegrableOn` with respect to the set.
  exact IntegrableOn.mono_set hf₁ hsubset

end Complex