import Mathlib

lemma Basis.toMatrixEquiv_isometry_finite
  {ι : Type*} {R : Type*} [IsROrC R]
  {M : Type*} [NormedAddCommGroup M] [NormedSpace R M]
  [FiniteDimensional R M] (e : Basis ι R M) :
  ∥LinearMap.toContinuousLinearMap e.toMatrixEquiv.toLinearMap∥ ≠ 0 := by
  sorry
