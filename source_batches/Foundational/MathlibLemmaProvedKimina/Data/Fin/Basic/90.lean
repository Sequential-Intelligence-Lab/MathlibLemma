import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Fin.one_add_succ {n : ℕ} (i : Fin n) :
    (1 : ℕ) + i.succ = ((1 : ℕ) + i).succ := by
  simp [Fin.succ, add_comm, add_left_comm, add_assoc]