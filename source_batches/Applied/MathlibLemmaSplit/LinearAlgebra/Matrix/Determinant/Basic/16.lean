import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 17. Determinant of block matrix with invertible top-left block, Schur complement formula
lemma Matrix.det_fromBlocks_schur_complement
    {R} [Field R]
    {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix m n R) (C : Matrix n m R) (D : Matrix n n R)
    (hA : IsUnit A.det) :
    (Matrix.fromBlocks A B C D).det =
      A.det * (D - C ⬝ A⁻¹ ⬝ B).det := by
  sorry
