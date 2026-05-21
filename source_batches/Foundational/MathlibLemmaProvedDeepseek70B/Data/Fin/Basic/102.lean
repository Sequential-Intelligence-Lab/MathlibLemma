import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.cast_val {n m : ℕ} (h : n = m) (i : Fin n) :
    (Fin.cast h i).val = i.val := by
  cases h
  simp_all
  <;> congr