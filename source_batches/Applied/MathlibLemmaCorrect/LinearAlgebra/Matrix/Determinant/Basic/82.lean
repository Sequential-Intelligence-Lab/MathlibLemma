import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 83. Determinant of projection matrix equals 0 or 1
lemma Matrix.det_projection_idempotent
    {R} [CommRing R] [IsDomain R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (P : Matrix n n R)
    (hP : P ⬝ P = P) :
    P.det = 0 ∨ P.det = 1 := by
  sorry
