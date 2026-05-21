import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Complex.mem_closedBall_iff {c z : ℂ} {r : ℝ} :
    z ∈ Metric.closedBall c r ↔ ‖z - c‖ ≤ r :=
by
  have h1 : z ∈ Metric.closedBall c r ↔ dist z c ≤ r := by
    rw [Metric.mem_closedBall]
    <;>
    simp [Real.dist_eq]
    <;>
    norm_num
  
  have h2 : dist z c = ‖z - c‖ := by
    rw [Complex.dist_eq]
    <;>
    simp [norm_sub_rev]
    <;>
    ring_nf
    <;>
    simp_all [Complex.norm_eq_abs]
    <;>
    norm_num
  
  have h3 : z ∈ Metric.closedBall c r ↔ ‖z - c‖ ≤ r := by
    rw [h1]
    rw [h2]
    <;>
    simp_all [Real.dist_eq]
    <;>
    norm_num
  
  exact h3