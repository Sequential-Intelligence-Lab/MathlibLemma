import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_eq_of_eq_on_sphere
    {f g : ℂ → E} {c : ℂ} {R : ℝ}
    (hR : 0 ≤ R)
    (hfg : EqOn f g (Metric.sphere c R)) :
    (∮ z in Complex.circle c R, f z) = ∮ z in Complex.circle c R, g z :=
by
  sorry
