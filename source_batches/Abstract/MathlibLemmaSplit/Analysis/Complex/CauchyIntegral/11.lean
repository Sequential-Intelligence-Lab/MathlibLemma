import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_deriv_eq_zero
    {f : ℂ → E} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hf : ∀ z ∈ Metric.ball c R, HasDerivAt f 0 z) :
    ∮ z in Complex.circle c R, deriv f z = 0 :=
by
  sorry
