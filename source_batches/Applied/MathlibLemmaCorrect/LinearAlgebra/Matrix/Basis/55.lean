import Mathlib

lemma Basis.toMatrixEquiv_symm_comp_equivFun
  {ι : Type*} {R M : Type*} [Field R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  (e.equivFun.toLinearMap.comp e.toMatrixEquiv.symm.toLinearMap) =
    LinearMap.id := by
  sorry
