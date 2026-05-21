import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem diagonal_mul_one
    {α : Type _} {n : Type _} [Semiring α] [DecidableEq n] [Fintype n]
    (d : n → α) :
    Matrix.diagonal d * (1 : Matrix n n α) = Matrix.diagonal d := by
  ext i j
  simp [Matrix.mul_apply, Matrix.diagonal_apply, if_pos, if_neg]
  all_goals try { 
    split_ifs <;> try { 
      simp_all
    } <;> try { 
      aesop
    }
  }