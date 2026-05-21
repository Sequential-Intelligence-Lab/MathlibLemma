import Mathlib

lemma Basis.toMatrix_det_unitsSMul_isUnit
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [DecidableEq ι] [Fintype ι]
  (e : Basis ι R M) (w : ι → Rˣ) :
  IsUnit (Matrix.det (e.toMatrix (e.unitsSMul w))) := by
  sorry
