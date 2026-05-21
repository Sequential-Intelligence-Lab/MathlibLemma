import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.norm_const_of_holomorphic_and_mod_const_on_circle
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ}
    (h0 : 0 < R)
    (hf : AnalyticOn ℂ f (Metric.closedBall c R))
    (hmod : ∀ z ∈ Metric.sphere c R, Complex.abs (f z) = Complex.abs (f c)) :
    ∀ z ∈ Metric.closedBall c R, f z = f c ∨ f z = -f c :=
by
  sorry

/-! #### Misc complex / topology interactions -/
