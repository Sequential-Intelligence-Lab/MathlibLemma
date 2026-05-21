import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma vecMulVec_scalar
    {α m} [Semiring α] [Fintype m] [DecidableEq m]
    (a : α) (w v : m → α) :
    Matrix.vecMulVec (fun i => a * w i) v =
      Matrix.diagonal (fun _ : m => a) * Matrix.vecMulVec w v := by
  have h_main : ∀ (i j : m), (Matrix.vecMulVec (fun i => a * w i) v) i j = (Matrix.diagonal (fun _ : m => a) * Matrix.vecMulVec w v) i j := by
    intro i j
    simp [Matrix.mul_apply, Matrix.diagonal_apply, Matrix.vecMulVec]
    <;>
    (try simp_all [Finset.sum_ite_eq, Finset.mem_univ, ite_true, mul_assoc, mul_comm, mul_left_comm]) <;>
    (try ring_nf) <;>
    (try aesop) <;>
    (try simp_all [mul_assoc, mul_comm, mul_left_comm]) <;>
    (try ring_nf) <;>
    (try aesop)
    <;>
    (try
      {
        calc
          (a * w i) * v j = a * (w i * v j) := by ring
          _ = a * (w i * v j) := by rfl
          _ = a * (w i * v j) := by rfl
      })
    <;>
    (try
      {
        cases Classical.em (i = j) <;> simp_all [if_pos, if_neg, mul_assoc, mul_comm, mul_left_comm]
        <;> ring_nf at * <;> simp_all [mul_assoc, mul_comm, mul_left_comm]
        <;> try { aesop }
      })
  
  have h_final : Matrix.vecMulVec (fun i => a * w i) v = Matrix.diagonal (fun _ : m => a) * Matrix.vecMulVec w v := by
    ext i j
    apply h_main
  
  apply h_final