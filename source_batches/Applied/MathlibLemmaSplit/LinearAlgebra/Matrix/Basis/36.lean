import Mathlib

lemma Basis.toMatrix_involutive_dual_dual
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  (e.dualBasis.dualBasis).toMatrix e =
    (e.toMatrix e)ᵀ := by
  sorry
