import Mathlib

lemma Basis.toMatrixEquiv_comp_repr
  {ι : Type*} {R M : Type*} [Field R] [AddCommGroup M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  (e.toMatrixEquiv.toLinearMap.comp e.equivFun.symm.toLinearMap) =
    LinearMap.id := by
  sorry
