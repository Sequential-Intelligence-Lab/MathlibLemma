import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_intCast [DecidableEq n] [Zero α] [One α] [AddGroupWithOne α] (k : ℤ) :
    Matrix.diagonal (fun _ : n => (k : α)) =
      fun i j : n => if i = j then (k : α) else 0 := by
  ext i j
  -- For each pair of indices i and j, we need to show that the element at (i, j) is as expected.
  by_cases h : i = j
  -- Case 1: i = j
  -- If i equals j, the element should be k (cast to α).
  simp [h, Matrix.diagonal]
  -- Case 2: i ≠ j
  -- If i does not equal j, the element should be 0 (the additive identity in α).
  simp [h, Matrix.diagonal]
  -- Using the properties of the diagonal matrix and the ring α, we confirm the element values.
  <;> aesop