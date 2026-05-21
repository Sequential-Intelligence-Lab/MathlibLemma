import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_intCast [DecidableEq n] [Zero α] [One α] [AddGroupWithOne α] (k : ℤ) :
    Matrix.diagonal (fun _ : n => (k : α)) =
      fun i j : n => if i = j then (k : α) else 0 := by
  have h_main : Matrix.diagonal (fun _ : n => (k : α)) = fun i j : n => if i = j then (k : α) else 0 := by
    ext i j
    by_cases h : i = j
    · -- Case: i = j
      simp [h, Matrix.diagonal]
      <;>
      aesop
    · -- Case: i ≠ j
      simp [h, Matrix.diagonal]
      <;>
      aesop
  
  exact h_main
