import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 27. Determinant of Kronecker product equals power of determinants
lemma Matrix.det_kronecker
    {R} [CommRing R]
    {m n : Type*} [Fintype m] [DecidableEq m]
    {p q : Type*} [Fintype p] [DecidableEq p]
    (A : Matrix m m R) (B : Matrix p p R) :
    (Matrix.kronecker A B).det =
      (A.det) ^ Fintype.card p * (B.det) ^ Fintype.card m := by
  sorry
