import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_blockDiagonal_fin_two {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n R) :
    (Matrix.blockDiagonal (fun b : Fin 2 =>
      match b with
      | 0 => A
      | 1 => B)).det = A.det * B.det := by
  have h_main : (Matrix.blockDiagonal (fun b : Fin 2 => match b with | 0 => A | 1 => B)).det = A.det * B.det := by
    -- Step 1: Use the general formula for the determinant of a block diagonal matrix
    rw [Matrix.det_blockDiagonal]
    -- Step 2: Simplify the product over Fin 2 to A.det * B.det
    <;> simp [Fin.prod_univ_succ]
    <;>
    (try decide)
    <;>
    (try simp_all [Matrix.blockDiagonal, Fin.sum_univ_succ, Fin.val_zero, Fin.val_one])
    <;>
    (try aesop)
    <;>
    (try ring_nf)
    <;>
    (try simp_all [Fin.forall_fin_two])
  exact h_main