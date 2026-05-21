import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.iteratedDeriv_eq_integral_sphere'
    {f : ℂ → E} {c : ℂ} {R : ℝ} (n : ℕ)
    (h0 : 0 < R)
    (hf : ContinuousOn f (Metric.closedBall c R))
    (hhol : AnalyticOn ℂ f (Metric.ball c R)) :
    Complex.iteratedDeriv n f c
      =
      ((n.factorial)⁻¹ : ℂ) •
        (1 / (2 * Real.pi * Complex.I)) •
          ∮ z in Complex.circle c R, (1 / (z - c)^(n+1)) • f z :=
by
  sorry

/-! #### Uniqueness / identity theorems style lemmas -/
