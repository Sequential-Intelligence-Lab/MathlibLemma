import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Complex.mem_ball_iff {c z : ℂ} {r : ℝ} :
    z ∈ Metric.ball c r ↔ ‖z - c‖ < r :=
by
  have h_main : z ∈ Metric.ball c r ↔ ‖z - c‖ < r := by
    simp only [Metric.mem_ball, Complex.dist_eq]
    <;>
    simp_all [Complex.norm_eq_abs]
    <;>
    aesop
  
  exact h_main