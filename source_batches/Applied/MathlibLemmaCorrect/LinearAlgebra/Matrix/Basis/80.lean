import Mathlib

lemma Basis.toMatrix_zero_det_iff_not_isBasis
  {ι : Type*} {R M : Type*} [Field R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) (v : ι → M) :
  Matrix.det (e.toMatrix v) = 0 ↔
    ¬ IsBasis R v := by
  sorry
