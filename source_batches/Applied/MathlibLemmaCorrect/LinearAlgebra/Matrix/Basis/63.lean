import Mathlib

lemma Basis.toMatrix_isUnitSMul_det
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) (w : ι → R)
  (hw : ∀ i, IsUnit (w i)) :
  Matrix.det (e.toMatrix (e.isUnitSMul hw)) =
    ∏ i, (w i) := by
  sorry
