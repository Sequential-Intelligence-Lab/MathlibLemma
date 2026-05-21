import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Fin.add_comm' {n : ℕ} (i j : Fin n) :
    i + j = j + i := by
  simp [Fin.ext_iff, Fin.val_add, add_comm]