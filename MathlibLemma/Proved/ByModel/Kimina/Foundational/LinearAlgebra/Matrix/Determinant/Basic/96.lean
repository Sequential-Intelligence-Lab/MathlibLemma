import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_rotation2D (θ : ℝ) :
    Matrix.det ( !![Real.cos θ, -Real.sin θ; Real.sin θ, Real.cos θ] : Matrix (Fin 2) (Fin 2) ℝ ) = 1 := by
  simp [Matrix.det_fin_two]
  all_goals
    ring_nf
    <;> simp [Real.cos_sq_add_sin_sq]
    all_goals ring