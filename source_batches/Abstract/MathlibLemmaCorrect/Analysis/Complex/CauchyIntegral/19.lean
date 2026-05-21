import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.mem_ball_iff {c z : ℂ} {r : ℝ} :
    z ∈ Metric.ball c r ↔ Complex.abs (z - c) < r :=
by
  sorry
