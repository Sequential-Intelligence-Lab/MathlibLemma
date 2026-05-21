import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Matrix

lemma Matrix.rank_symm_eq_rank
    {R ι} [Field R] [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι R)
    (h : A.transpose = A) :
    A.rank = A.transpose.rank := by 
  apply Matrix.rank_transpose