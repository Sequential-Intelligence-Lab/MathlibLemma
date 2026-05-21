import Mathlib

lemma Basis.toMatrixEquiv_isLinear
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  e.toMatrixEquiv.toLinearMap.toMatrix e e =
    1 := by
  sorry
