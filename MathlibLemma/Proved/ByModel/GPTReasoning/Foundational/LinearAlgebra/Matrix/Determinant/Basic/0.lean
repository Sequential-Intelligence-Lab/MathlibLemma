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
  -- Use the general determinant-of-blockDiagonal lemma
  have h :=
    (Matrix.det_blockDiagonal (fun b : Fin 2 =>
      match b with
      | 0 => A
      | 1 => B))
  -- h : (Matrix.blockDiagonal (fun b : Fin 2 => ...) ).det
  --     = ∏ b : Fin 2, (match b with | 0 => A | 1 => B).det
  -- Rewrite the goal using this equality.
  -- We want the RHS to be A.det * B.det
  -- So we just have to compute the finite product over Fin 2.
  have hprod :
      ∏ b : Fin 2,
        (match b with
         | 0 => A
         | 1 => B).det
      = A.det * B.det := by
    -- Evaluate the product over Fin 2 explicitly.
    -- First, simplify the function pointwise.
    have hfun :
        (fun b : Fin 2 =>
          (match b with
           | 0 => A
           | 1 => B).det)
        =
        (fun b : Fin 2 =>
          match b with
          | 0 => A.det
          | 1 => B.det) := by
      funext b
      fin_cases b <;> simp
    -- Now compute the product using Fin.prod_univ_two
    -- For Fin 2, ∏ i, f i = f 0 * f 1
    -- After rewriting with hfun, this becomes A.det * B.det.
    simpa [hfun, Fin.prod_univ_two] 
  -- Now combine the two equalities.
  simpa [hprod] using h