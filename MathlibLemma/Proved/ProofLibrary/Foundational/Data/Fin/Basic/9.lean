import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Fin.le_last_of_succ_le {n : ℕ} {i : Fin (n + 1)}
    (h : i.succ ≤ Fin.last (n + 1)) :
    i ≤ Fin.last n := by
  simp_all [Fin.le_iff_val_le_val, Fin.lt_iff_val_lt_val, Fin.val_succ, Fin.val_last]
  all_goals omega
