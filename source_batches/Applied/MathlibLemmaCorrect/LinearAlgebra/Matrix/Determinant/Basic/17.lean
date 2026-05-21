import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 18. Determinant of block matrix with invertible bottom-right block, dual Schur formula
lemma Matrix.det_fromBlocks_schur_complement₂
    {R} [Field R]
    {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix m n R) (C : Matrix n m R) (D : Matrix n n R)
    (hD : IsUnit D.det) :
    (Matrix.fromBlocks A B C D).det =
      D.det * (A - B ⬝ D⁻¹ ⬝ C).det := by
  sorry
