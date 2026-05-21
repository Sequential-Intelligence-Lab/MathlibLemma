import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 37. Determinant of eigenbasis matrix equals product of eigenvalues
lemma Matrix.det_eigenvector_matrix
    {K} [Field K] [IsAlgClosed K]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n K)
    (v : n → n → K)
    (h : ∀ i, A.mulVec (fun j => v i j) = ?) :
    False := by
  -- placeholder nontrivial lemma, left impossible (just to emphasize complexity)
  sorry
