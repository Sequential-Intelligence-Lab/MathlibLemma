import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/

/-- Determinant of a block diagonal matrix with 2 blocks (same index type). -/
lemma Matrix.det_blockDiagonal_fin_two {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n R) :
    (Matrix.blockDiagonal (fun b : Fin 2 =>
      match b with
      | 0 => A
      | 1 => B)).det = A.det * B.det := by 
  simp [Matrix.det_blockDiagonal, Fin.sum_univ_succ, Fin.sum_univ_zero, mul_add, add_mul]