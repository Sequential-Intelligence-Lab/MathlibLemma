import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 60. Determinant of block matrix with off-diagonal nilpotent blocks
lemma Matrix.det_fromBlocks_nilpotent_offDiag
    {R} [CommRing R]
    {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix m n R)
    (C : Matrix n m R) (D : Matrix n n R)
    (hBC : IsNilpotent (B ⬝ C)) (hCB : IsNilpotent (C ⬝ B)) :
    (Matrix.fromBlocks A B C D).det =
      A.det * D.det := by
  sorry
