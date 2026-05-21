import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 62. Determinant of real symmetric nonnegative definite is nonnegative
lemma Matrix.det_nonneg_of_posSemidef
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ)
    (hA : A.IsHermitian ∧ A.IsPositiveSemidefinite) :
    0 ≤ A.det := by
  sorry
