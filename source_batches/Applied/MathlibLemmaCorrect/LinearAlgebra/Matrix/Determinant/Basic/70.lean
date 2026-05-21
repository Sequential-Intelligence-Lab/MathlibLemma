import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 71. Determinant of permutation of tensor product basis is ±1
lemma Matrix.det_permutation_tmul_basis
    {R} [CommRing R]
    {m n : Type*} [Fintype m] [DecidableEq m]
    [Fintype n] [DecidableEq n]
    (σ : Equiv.Perm (m × n)) :
    ((Matrix.permMatrix σ : Matrix (m × n) (m × n) R).det) ^ 2 = 1 := by
  sorry
