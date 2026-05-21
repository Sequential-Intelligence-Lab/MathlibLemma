import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 34. Determinant of identity plus nilpotent is 1
lemma Matrix.det_one_add_nilpotent
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (N : Matrix n n R)
    (hN : IsNilpotent N) :
    (1 + N).det = 1 := by
  sorry
