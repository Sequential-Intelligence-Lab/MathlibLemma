import Mathlib

lemma Basis.toMatrix_unitsSMul_inv
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [DecidableEq ι] [Fintype ι]
  (e : Basis ι R M) (w : ι → Rˣ) :
  Matrix.inv (e.toMatrix (e.unitsSMul w)) =
    Matrix.diagonal (fun i ↦ ((w i)⁻¹ : R)) := by
  sorry
