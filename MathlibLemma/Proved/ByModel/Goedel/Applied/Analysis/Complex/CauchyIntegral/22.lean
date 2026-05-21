import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Complex.closedBall_subset_Annulus {c : ℂ} {r R : ℝ}
    (hr : 0 ≤ r) (hR : r ≤ R) :
    Metric.closedBall c r ⊆ {z : ℂ | ‖z - c‖ ≤ R} :=
by
  have h_main : ∀ (z : ℂ), z ∈ Metric.closedBall c r → z ∈ {z : ℂ | ‖z - c‖ ≤ R} := by
    intro z hz
    have h₁ : ‖z - c‖ ≤ r := by
      simpa [Metric.closedBall, Complex.dist_eq] using hz
    have h₂ : ‖z - c‖ ≤ R := by
      linarith
    exact h₂
  
  intro z hz
  have h₃ : z ∈ {z : ℂ | ‖z - c‖ ≤ R} := h_main z hz
  exact h₃