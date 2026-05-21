import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 28. Determinant is multiplicative with respect to ring equivalence reindexing
lemma Matrix.det_reindexAlgEquiv
    {R S} [CommRing R] [CommRing S]
    (e : R ≃+* S)
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    Matrix.det (Matrix.map A e) = e A.det := by
  sorry
