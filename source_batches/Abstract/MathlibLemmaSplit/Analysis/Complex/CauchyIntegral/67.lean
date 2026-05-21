import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.connected_preimage_ball {f : ℂ → ℂ} (hf : Continuous f) {r : ℝ} :
    IsConnected (f ⁻¹' Metric.ball (0 : ℂ) r) :=
by
  sorry
