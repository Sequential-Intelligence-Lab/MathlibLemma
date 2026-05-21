import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem dotProduct_smul_left' [Fintype m] [Semiring α]
    (a : α) (v w : m → α) :
    (fun i => a • v i) ⬝ᵥ w = a • (v ⬝ᵥ w) := by
  simp [dotProduct, Finset.mul_sum, mul_assoc]
  all_goals
    try { ring }