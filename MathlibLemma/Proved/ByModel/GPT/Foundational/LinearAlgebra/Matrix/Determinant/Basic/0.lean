import Mathlib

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
  classical
  -- Use the general determinant formula for blockDiagonal and then
  -- simplify the product over `Fin 2` to a product of two terms.
  simpa [Fin.prod_univ_two] using
    (Matrix.det_blockDiagonal
      (fun b : Fin 2 =>
        match b with
        | 0 => A
        | 1 => B))