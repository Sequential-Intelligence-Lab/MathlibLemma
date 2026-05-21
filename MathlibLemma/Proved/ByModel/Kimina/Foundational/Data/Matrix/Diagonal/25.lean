import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Matrix

lemma diagonal_one_mul
  {α : Type _} {n : Type _} [DecidableEq n] [Fintype n] [Semiring α]
  (d : n → α) :
  (1 : Matrix n n α) * Matrix.diagonal d = Matrix.diagonal d := by
  ext i j
  simp [Matrix.mul_apply, Matrix.one_apply, Matrix.diagonal_apply]
  all_goals
  try { 
    split_ifs <;> try simp_all [Finset.sum_eq_add_sum_diff_singleton, Finset.sum_eq_zero]
    <;> try { aesop }
  }