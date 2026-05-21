import Mathlib

lemma Basis.toMatrix_basis_change_det_mul
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι] [DecidableEq ι]
  (b₁ b₂ b₃ : Basis ι R M) :
  Matrix.det (b₁.toMatrix b₂) * Matrix.det (b₂.toMatrix b₃) =
    Matrix.det (b₁.toMatrix b₃) := by
  sorry
