import Mathlib

lemma Matrix.toLin_toMatrixEquiv
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Matrix.toLin e e (LinearMap.toMatrix e e e.toMatrixEquiv.toLinearMap) =
    e.toMatrixEquiv.toLinearMap := by
  sorry
