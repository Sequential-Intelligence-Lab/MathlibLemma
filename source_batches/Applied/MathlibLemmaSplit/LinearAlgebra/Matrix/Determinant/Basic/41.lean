import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 42. Determinant of unitary matrix over ℂ has modulus 1
lemma Matrix.abs_det_unitary
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℂ)
    (h : Aᴴ ⬝ A = 1) :
    Complex.abs A.det = 1 := by
  sorry
