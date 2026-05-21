import Mathlib

lemma Basis.toMatrixEquiv_comp_toMatrixEquiv_symm
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  e.toMatrixEquiv.toLinearMap.comp
    e.toMatrixEquiv.symm.toLinearMap =
    LinearMap.id := by
  sorry
