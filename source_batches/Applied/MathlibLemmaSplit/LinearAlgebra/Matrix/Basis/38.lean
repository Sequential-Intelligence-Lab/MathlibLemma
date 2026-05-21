import Mathlib

lemma Basis.toMatrixEquiv_symm_comp_toMatrixEquiv
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  e.toMatrixEquiv.symm.toLinearMap.comp
    e.toMatrixEquiv.toLinearMap =
    LinearMap.id := by
  sorry
