import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 92. Determinant of complex matrix changes by unit under integer basis change
lemma Matrix.det_change_int_basis
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℤ)
    (B : Matrix n n ℤ) (hB : B ∈ Matrix.GL n ℤ) :
    ((Matrix.map (B ⬝ A) (algebraMap ℤ ℂ)).det) =
      ((Matrix.map A (algebraMap ℤ ℂ)).det) * (Matrix.map B (algebraMap ℤ ℂ)).det := by
  sorry
