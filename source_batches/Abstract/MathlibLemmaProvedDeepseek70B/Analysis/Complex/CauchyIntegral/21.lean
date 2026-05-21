import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Complex.mem_sphere_iff {c z : ℂ} {r : ℝ} :
    z ∈ Metric.sphere c r ↔ ‖z - c‖ = r := by
  -- Use the definition of the sphere in a metric space
  simp [Metric.mem_sphere]
  -- Simplify the expression using the properties of the norm
  <;> simp [dist_eq_norm]
  -- Simplify the logical implications
  <;> tauto