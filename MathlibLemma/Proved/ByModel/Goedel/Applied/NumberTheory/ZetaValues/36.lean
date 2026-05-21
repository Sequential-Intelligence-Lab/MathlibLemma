import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma bernoulliFun_zero_eq_one :
    bernoulliFun 0 = fun _ : ℝ => 1 := by
  have h_main : bernoulliFun 0 = fun _ : ℝ => 1 := by
    funext x
    simp [bernoulliFun]
    <;> rfl
  
  exact h_main