import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_updateRow_self [DecidableEq n] (A : Matrix n n α) (i : n) (r : n → α) :
    Matrix.diag (A.updateRow i r) i = r i := by
  have h_main : Matrix.diag (A.updateRow i r) i = r i := by
    simp [Matrix.diag, Matrix.updateRow, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.head_cons,
      Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.head_cons]
    <;>
    (try cases n <;> simp_all [Fin.ext_iff, Fin.val_zero, Fin.val_succ]) <;>
    (try aesop) <;>
    (try simp_all [Fin.ext_iff, Fin.val_zero, Fin.val_succ]) <;>
    (try aesop)
    <;>
    simp_all [Fin.ext_iff, Fin.val_zero, Fin.val_succ]
    <;>
    aesop
  
  apply h_main
