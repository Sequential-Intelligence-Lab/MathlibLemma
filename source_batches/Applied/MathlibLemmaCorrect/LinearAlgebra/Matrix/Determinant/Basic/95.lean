import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 96. Determinant of complex conjugate matrix is conjugate of determinant
lemma Matrix.det_conj
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℂ) :
    (Matrix.map A Complex.conj).det = Complex.conj A.det := by
  sorry
