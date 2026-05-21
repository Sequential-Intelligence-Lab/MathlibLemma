import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 52. Determinant of reindexed permutation matrix
lemma Matrix.det_permMatrix_conj
    {R} [CommRing R] {n m : Type*} [Fintype n] [DecidableEq n] [Fintype m] [DecidableEq m]
    (e : n ≃ m) (σ : Equiv.Perm n) :
    (Matrix.reindex e e (Matrix.permMatrix σ)).det =
      (Matrix.permMatrix (Equiv.Perm.conj e σ)).det := by
  sorry
