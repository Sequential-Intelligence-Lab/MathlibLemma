import Mathlib

lemma Complex.mem_ball_iff {c z : ℂ} {r : ℝ} :
    z ∈ Metric.ball c r ↔ ‖z - c‖ < r :=
by
  unfold Metric.ball
  -- Now the goal is: z ∈ {z | dist z c < r} ↔ ‖z - c‖ < r
  -- which simplifies via dist_eq_norm.
  simpa [dist_eq_norm]
