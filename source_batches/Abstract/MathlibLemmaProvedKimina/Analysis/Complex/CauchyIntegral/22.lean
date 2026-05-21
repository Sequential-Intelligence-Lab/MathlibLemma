import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
theorem Complex.closedBall_subset_Annulus {c : ℂ} {r R : ℝ}
    (hr : 0 ≤ r) (hR : r ≤ R) :
    Metric.closedBall c r ⊆ {z : ℂ | ‖z - c‖ ≤ R} := by
  intro z h
  have h1 : ‖z - c‖ ≤ r := by
    have h2 : dist z c ≤ r := by
      simpa using h
    have h3 : dist z c = ‖z - c‖ := by
      simp [dist_eq_norm]
    linarith
  have h4 : r ≤ R := hR
  have h5 : ‖z - c‖ ≤ R := by linarith
  simpa using h5