import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.cast_val {n m : ℕ} (h : n = m) (i : Fin n) :
    (Fin.cast h i).val = i.val := by
  have h_main : (Fin.cast h i).val = i.val := by
    simp [Fin.cast, Fin.val_mk]
    <;>
    (try simp_all) <;>
    (try omega) <;>
    (try ring_nf at *) <;>
    (try simp_all [Fin.ext_iff]) <;>
    (try omega)
    <;>
    (try aesop)
  
  exact h_main
