import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.closedBall_realSubring_subset {c : ℝ} {r : ℝ} :
    (Subtype.val ⁻¹' (Metric.closedBall (c : ℂ) r) : Set ℝ) ⊆ Metric.closedBall c r :=
by
  sorry

/-! #### Misc complex / real-analytic relationships -/
