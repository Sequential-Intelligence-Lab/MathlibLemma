import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_blockDiagonal'
    {ι n : Type _} {α : Type _}
    [Zero α] [DecidableEq ι] [DecidableEq n]
    [Fintype ι] [Fintype n]
    (M : ι → Matrix n n α) (i : n × ι) :
    Matrix.diag (Matrix.blockDiagonal M) i = (M i.2) i.1 i.1 := by
  have h_main : Matrix.diag (Matrix.blockDiagonal M) i = (M i.2) i.1 i.1 := by
    simp [Matrix.diag, Matrix.blockDiagonal, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    <;>
    (try cases i <;> simp_all [Prod.ext_iff])
    <;>
    (try aesop)
    <;>
    (try simp_all [Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.head_cons, Finset.sum_range_succ, Finset.sum_range_zero])
    <;>
    (try ring_nf)
    <;>
    (try norm_num)
    <;>
    (try aesop)
  
  exact h_main