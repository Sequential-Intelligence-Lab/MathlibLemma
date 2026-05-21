import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 81. Determinant of Hermitian positive definite complex matrix positive real
lemma Matrix.det_pos_of_posDef_complex
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℂ)
    (hA : A.IsHermitian ∧ A.IsPositiveDefinite) :
    0 < Real.part A.det := by
  sorry
