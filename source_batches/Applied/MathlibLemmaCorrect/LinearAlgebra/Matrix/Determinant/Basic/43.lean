import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 44. Determinant of an alternating map matrix representation is square of Pfaffian
lemma Matrix.det_skewSymmetric_eq_pfaffian_sq
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (hA : Aᵀ = -A)
    (hcard : Even (Fintype.card n)) :
    A.det = (Matrix.pfaffian A) ^ 2 := by
  sorry
