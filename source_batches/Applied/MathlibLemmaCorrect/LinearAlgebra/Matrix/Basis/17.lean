import Mathlib

lemma Basis.toMatrix_transpose_eq_toMatrix_dual
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  (e.toMatrix e)ᵀ =
    (e.dualBasis.toMatrix e.dualBasis) := by
  sorry
