import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_norm_le_mul_norm
    (f : ℂ → E) (c : ℂ) (R : ℝ) :
    ‖∮ z in Complex.circle c R, f z‖ ≤ (2 * Real.pi * |R|) * (⨆ z ∈ Metric.sphere c R, ‖f z‖) :=
by
  sorry
