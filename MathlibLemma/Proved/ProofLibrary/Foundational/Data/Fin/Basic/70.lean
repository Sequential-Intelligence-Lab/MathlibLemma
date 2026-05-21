import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.orderIso_cast_val {m n : ℕ} (h : m = n) (i : Fin m) :
    (Fin.castOrderIso h i).val = i.val := by
  have h_main : (Fin.castOrderIso h i).val = i.val := by
    simp [Fin.castOrderIso, Fin.val_mk]
    <;>
    (try cases i <;> simp_all [Fin.ext_iff]) <;>
    (try omega)
    <;>
    (try aesop)
  
  exact h_main
