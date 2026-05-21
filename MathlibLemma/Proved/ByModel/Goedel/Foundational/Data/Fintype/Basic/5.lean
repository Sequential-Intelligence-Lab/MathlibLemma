import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

def Fin.fintype_le (n m : ℕ) (h : n ≤ m) : Fintype (Fin n → Fin m) := by
  classical
  have h_main : Fintype (Fin n → Fin m) := by
    infer_instance
  exact h_main