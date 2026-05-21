import Mathlib

lemma Basis.toMatrixEquiv_apply_piBasisFun
  {ι : Type*} {R : Type*} [CommSemiring R] :
  (Pi.basisFun R ι).toMatrixEquiv (fun i ↦ (Pi.basisFun R ι) i) = 1 := by
  sorry
