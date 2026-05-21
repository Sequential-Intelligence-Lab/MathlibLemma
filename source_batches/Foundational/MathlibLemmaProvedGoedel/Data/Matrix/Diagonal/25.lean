import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_one_mul
  {α : Type _} {n : Type _} [DecidableEq n] [Fintype n] [Semiring α]
  (d : n → α) :
  (1 : Matrix n n α) * Matrix.diagonal d = Matrix.diagonal d := by
  have h_main : (1 : Matrix n n α) * Matrix.diagonal d = Matrix.diagonal d := by
    apply Matrix.ext
    intro i j
    simp [Matrix.mul_apply, Matrix.one_apply, Matrix.diagonal_apply, Finset.sum_ite_eq']
    <;>
    (try aesop) <;>
    (try simp_all [Finset.mem_univ]) <;>
    (try ring) <;>
    (try aesop)
    <;>
    simp_all [Finset.sum_ite_eq', Finset.mem_univ]
    <;>
    aesop
  
  exact h_main