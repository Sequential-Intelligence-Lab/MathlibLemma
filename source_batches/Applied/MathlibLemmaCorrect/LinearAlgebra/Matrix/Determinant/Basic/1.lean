import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 2. Determinant of a permutation matrix is the sign
lemma Matrix.det_permutationMatrix {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (σ : Equiv.Perm n) :
    (Matrix.permMatrix σ).det = (σ.sign : R) := by
  sorry
