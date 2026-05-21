import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 36. Determinant as product of eigenvalues for diagonalizable matrix over algClosed field
lemma Matrix.det_eq_prod_eigenvalues_of_isDiagonalizable
    {K} [Field K] [IsAlgClosed K]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n K)
    (h : A.IsDiagonalizable) :
    A.det = ∏ λ : K, λ ^ (FiniteDimensional.finrank K (A.eigenspace λ)) := by
  sorry
