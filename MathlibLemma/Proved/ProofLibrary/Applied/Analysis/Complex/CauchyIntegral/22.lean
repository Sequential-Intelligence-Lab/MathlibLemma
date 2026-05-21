import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.closedBall_subset_Annulus {c : ℂ} {r R : ℝ}
    (hr : 0 ≤ r) (hR : r ≤ R) :
    Metric.closedBall c r ⊆ {z : ℂ | ‖z - c‖ ≤ R} :=
by
  intro z hz
  -- Turn membership into an inequality on the norm
  change ‖z - c‖ ≤ R
  -- From membership in the closed ball, we get `‖z - c‖ ≤ r`
  have hz' : ‖z - c‖ ≤ r := by
    simpa [Metric.closedBall, dist_eq_norm] using hz
  -- Use transitivity with `hR : r ≤ R`
  exact le_trans hz' hR
