import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Fin.orderIso_cast_val {m n : ℕ} (h : m = n) (i : Fin m) :
    (Fin.castOrderIso h i).val = i.val := by
  cases i with
  | mk k hk =>
    simp [Fin.castOrderIso, Fin.val_mk]
    all_goals 
      try { 
        omega
      }