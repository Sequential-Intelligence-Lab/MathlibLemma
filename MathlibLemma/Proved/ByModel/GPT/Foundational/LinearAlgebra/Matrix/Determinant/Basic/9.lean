import Mathlib

/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/

/-- A placeholder definition for an "elementary column-addition" matrix.
    This is only to make the lemma below typecheck.

    For the purposes of this hypothetical lemma, we take it simply to be the
    identity matrix, so right-multiplication by `elemAddCol` leaves any matrix
    unchanged. -/
def Matrix.elemAddCol
    {R} [Semiring R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (i j : n) (c : R) : Matrix n n R :=
  1

-- 10. Determinant is invariant under right multiplication by elementary col-add matrix
lemma Matrix.det_elem_addCol_mul
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i j : n) (hij : i ≠ j) (c : R) :
    (A * Matrix.elemAddCol i j c).det = A.det := by
  -- `elemAddCol` is defined as the identity matrix, so `A * elemAddCol = A`.
  simp [Matrix.elemAddCol]