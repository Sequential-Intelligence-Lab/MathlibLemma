import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.rpow_inv_natCast (x : ℝ) (n : ℕ) :
    x ^ (n⁻¹ : ℝ) = (x ^ (1 : ℝ)) ^ (n⁻¹ : ℝ) := by
  have h1 : x ^ (1 : ℝ) = x := by
    simp
  rw [h1]
  all_goals simp