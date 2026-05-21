import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 75. Determinant is multiplicative on block diagonal matrices with varying sizes
lemma Matrix.det_blockDiagonal_pi
    {R} [CommRing R]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (n : ι → Type*) [∀ i, Fintype (n i)] [∀ i, DecidableEq (n i)]
    (A : ∀ i, Matrix (n i) (n i) R) :
    (Matrix.blockDiagonal fun i => A i).det = ∏ i, (A i).det := by
  sorry
