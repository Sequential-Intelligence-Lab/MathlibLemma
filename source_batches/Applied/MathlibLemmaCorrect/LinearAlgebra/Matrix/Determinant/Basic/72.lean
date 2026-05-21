import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 73. Determinant of orthogonal change-of-basis matrix is ±1 (finite-dimensional ℝ-vector space)
lemma Basis.det_changeBasis_orthonormal_basis
    (V : Type*) [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    (b₁ b₂ : OrthonormalBasis (Fin (FiniteDimensional.finrank ℝ V)) ℝ V) :
    (LinearMap.toMatrix b₁.toBasis b₂.toBasis
      (LinearIsometry.toLinearMap (b₂.toBasis.repr ≪≫ₗ b₁.toBasis.repr.symm))).det = 1 ∨
    (LinearMap.toMatrix b₁.toBasis b₂.toBasis
      (LinearIsometry.toLinearMap (b₂.toBasis.repr ≪≫ₗ b₁.toBasis.repr.symm))).det = -1 := by
  sorry
