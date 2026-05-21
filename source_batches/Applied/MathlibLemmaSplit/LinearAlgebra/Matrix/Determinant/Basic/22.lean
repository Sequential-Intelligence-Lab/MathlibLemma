import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 23. Determinant of similarity classes equal
lemma Matrix.Det.eq_of_isSimilar
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    {A B : Matrix n n R} (h : A.IsSimilar B) :
    A.det = B.det := by
  sorry
