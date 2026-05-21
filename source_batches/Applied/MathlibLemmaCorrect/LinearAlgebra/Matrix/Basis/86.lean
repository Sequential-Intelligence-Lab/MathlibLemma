import Mathlib

lemma Basis.toMatrixEquiv_repr_comp
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  LinearMap.toMatrix e e
    (e.toMatrixEquiv.toLinearMap.comp e.equivFun.symm.toLinearMap) =
    1 := by
  sorry
