import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 90. Determinant of Hadamard product for commuting positive semidefinite matrices
lemma Matrix.det_hadamard_le
    {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n ℝ)
    (hA : A.IsHermitian ∧ A.IsPositiveSemidefinite)
    (hB : B.IsHermitian ∧ B.IsPositiveSemidefinite) :
    (A ⊙ B).det ≥ A.det * B.det := by
  sorry
