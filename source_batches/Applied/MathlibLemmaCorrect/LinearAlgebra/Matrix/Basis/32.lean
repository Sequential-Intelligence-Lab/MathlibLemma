import Mathlib

lemma Basis.toMatrixUnitsSMul_det
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [DecidableEq ι] [Fintype ι]
  (e : Basis ι R M) (w : ι → Rˣ) :
  Matrix.det (e.toMatrix (e.unitsSMul w)) =
    ∏ i, (w i : R) := by
  sorry
