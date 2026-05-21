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
  -- From membership in the closed ball, get inequality with radius r
  have hz' : ‖z - c‖ ≤ r := by
    have : dist z c ≤ r := (Metric.mem_closedBall).1 hz
    simpa [dist_eq_norm_sub] using this
  -- Use transitivity with r ≤ R
  have : ‖z - c‖ ≤ R := le_trans hz' hR
  -- This is exactly the membership in the target set
  exact this